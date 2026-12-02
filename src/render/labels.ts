// Labels: text sprites for names and relationships, and the round house badges, plus the fonts they use.
//
// What it does: builds SpriteText labels (nameLabel, relationLabel) and a cached CanvasTexture sprite per house
// (houseBadge); disposeLabel and resetBadges free their GPU resources. fontsReady resolves when the fonts have loaded.
// Usage: graph/ modules build labels; ui/sagas.ts awaits fontsReady before the first tree and calls resetBadges().
// Notes: DISPLAY_FONT and BODY_FONT must match the Google Fonts families in index.html and --fd / --fb in style.css.
// SpriteText rasterises once, so no label may be built before fontsReady (it gives up after 3 s and the fallback
// fonts are used). Badge textures are cached per house and colour; call resetBadges() after a palette change or GPU
// context loss, since ink and outline colours come from the palette. Colours come from palettes.ts.

import * as THREE from "three";
import SpriteText from "three-spritetext";
import { palette } from "./palettes.ts";

// Must match the Google Fonts families loaded in index.html and --fd / --fb in style.css.
const DISPLAY_FONT = '"Roboto Condensed", "Arial Narrow", Arial, sans-serif';

const BODY_FONT = 'Roboto, "Helvetica Neue", Arial, sans-serif';

/** World units per line of a name label (a name is two lines; camera.ts frames by it). */
export const NAME_LINE = 4;

/**
 * Resolves once the web fonts are ready, or after 3 s if the font CDN is slow or blocked (labels then use the
 * fallback fonts). SpriteText rasterises to a canvas once, so no label may be built before this resolves.
 */
export const fontsReady: Promise<unknown> = Promise.race([
    Promise.all(["700 16px 'Roboto Condensed'", "500 16px Roboto"].map((f) => document.fonts.load(f))),
    new Promise((r) => setTimeout(r, 3000)),
]);

/**
 * Small round house badge: a disc in the house colour with the house's initial, drawn as a camera-facing sprite.
 * One texture per house (cached), shared by everyone in it. Original artwork: no real-world or franchise sigils.
 */
const badgeTextures = new Map<string, THREE.CanvasTexture>();

/**
 * Person name, shown above their sphere: the last word (usually the surname) on a second line, both lines centred.
 * Half as wide as one line, so neighbours in a row collide far less and every name can stay readable.
 */
export function nameLabel(text: string): SpriteText {
    const s = new SpriteText(text.replace(/\s+(\S+)$/, "\n$1"), NAME_LINE, palette().labels.name);
    s.fontFace = DISPLAY_FONT;
    s.fontWeight = "700";
    return s;
}

/** Relationship label (mother, son, sisters…) on a translucent dark backing. */
export function relationLabel(text: string, color: string): SpriteText {
    const s = new SpriteText(text, 2, color);
    s.fontFace = BODY_FONT;
    s.fontWeight = "500";
    s.backgroundColor = palette().labels.backing;
    s.padding = 0.6;
    return s;
}

export function houseBadge(house: string, color: string): THREE.Sprite {
    const key = `${house}|${color}`;
    let tex = badgeTextures.get(key);
    if (!tex) {
        const c = document.createElement("canvas");
        c.width = c.height = 64;
        const g = c.getContext("2d")!;
        g.beginPath();
        g.arc(32, 32, 29, 0, Math.PI * 2);
        g.fillStyle = color;
        g.fill();
        g.lineWidth = 3;
        g.strokeStyle = palette().badge.outline;
        g.stroke();
        // Ink colour that reads on the disc: dark on light houses, light on dark ones.
        const [r, gg, b] = new THREE.Color(color).toArray();
        g.fillStyle =
            0.299 * r + 0.587 * gg + 0.114 * b > 0.55 ? palette().badge.inkOnLight : palette().badge.inkOnDark;
        g.font = `700 34px ${DISPLAY_FONT}`;
        g.textAlign = "center";
        g.textBaseline = "middle";
        g.fillText(([...house.replace(/^(House|the)\s+/i, "")][0] ?? "?").toUpperCase(), 32, 34);
        tex = new THREE.CanvasTexture(c);
        tex.colorSpace = THREE.SRGBColorSpace;
        badgeTextures.set(key, tex);
    }
    const s = new THREE.Sprite(new THREE.SpriteMaterial({ map: tex, transparent: true, depthWrite: false }));
    s.scale.setScalar(3.2);
    s.userData.badge = true;
    return s;
}

/** Drop cached badge textures (e.g. after a GPU context loss, when they must be recreated). */
export function resetBadges(): void {
    for (const t of badgeTextures.values()) t.dispose();
    badgeTextures.clear();
}

/** Free a label's canvas texture and material (SpriteText creates one of each per label). */
export function disposeLabel(s: SpriteText): void {
    s.material.map?.dispose();
    s.material.dispose();
}
