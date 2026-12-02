// Source: loads saga data from wherever it is served and turns it into a Tree.
//
// What it does: two sources behind one interface (listSagas, sagaTitle, loadSaga). With VITE_SUPABASE_URL and
// VITE_SUPABASE_ANON_KEY set at build time, reads the six saga tables (db/schema.sql) from Supabase's REST API
// (PostgREST, /rest/v1/<table>) with plain fetch and assembles each saga's SagaRecord; otherwise fetches sagas.json
// and per-saga files from `base` (the static JSON in public/data/, or VITE_DATA_URL), accepting either a SagaFile or a
// SagaRecord. Either way toTree() turns the record into the renderer's Tree.
// Usage: ui/sagas.ts calls listSagas, sagaTitle and loadSaga; ui/files.ts calls toRecord and toTree for dropped files;
// scripts/source.test.mts runs supabaseSource() against the seed in SQLite.
// Notes: the static site can talk to Supabase because the anon key is public by design and db/supabase-anon.sql makes
// it read-only (row-level security, SELECT only). Every table is read ORDER BY position (a database promises no order
// otherwise, and the layout, legend and search depend on the file's), and paged past PostgREST's row limit (1000 by
// default). If Supabase is configured but fails, the error is shown (ui/sagas.ts), not hidden by falling back to the
// static files, so the deployed site never silently mixes sources. The two file shapes are told apart by `members`.
// listSagas() logs the source it read from to the console (console.info), for checking a deployment in DevTools.

import {
    type Category,
    expandSaga,
    readManifest,
    type SagaFile,
    type SagaIndexEntry,
    type SagaManifest,
    type SagaRecord,
    sagaPath,
    type Tree,
} from "./schema.ts";

// Where saga data lives. Defaults to the static JSON in public/data/.
// Point VITE_DATA_URL at an object store bucket or an API in front of a database; it must serve
// `${base}/sagas.json` and `${base}/<category>/<id>.json` (see sagaPath) in the shapes from schema.ts.
const base = (import.meta.env?.VITE_DATA_URL ?? `${import.meta.env?.BASE_URL ?? "/"}data`).replace(/\/$/, "");
const PAGE = 1000; // rows per REST request: PostgREST's default max-rows (Supabase's API settings)

async function getJson<T>(path: string): Promise<T> {
    const res = await fetch(`${base}/${path}`);
    if (!res.ok) throw new Error(`Failed to load ${path}: ${res.status} ${res.statusText}`);
    return res.json() as Promise<T>;
}

/** Where the sagas come from: the menu's list, each saga's title, and a whole saga as the renderer's Tree. */
export type SagaSource = {
    /** The sagas, in menu order: id and category. */
    listSagas(): Promise<SagaIndexEntry[]>;
    /** A saga's title, for the menu. */
    sagaTitle(entry: SagaIndexEntry): Promise<string>;
    /** A whole saga. Takes the manifest entry, because the static files' path includes the category. */
    loadSaga(entry: SagaIndexEntry): Promise<Tree>;
};

/** The static files: `${base}/sagas.json` and `${base}/<category>/<id>.json`. */
const staticSource: SagaSource = {
    listSagas: async () => readManifest(await getJson<SagaManifest>("sagas.json")),
    // From the saga's own file (the manifest has only ids). The browser caches it, so opening the saga later is free.
    sagaTitle: async (entry) => (await getJson<{ title: string }>(sagaPath(entry))).title,
    loadSaga: async (entry) => toTree(toRecord(await getJson<SagaFile | SagaRecord>(sagaPath(entry)))),
};

/**
 * Supabase's REST API (PostgREST) over the tables in db/schema.sql: `url` is the project URL
 * (https://<ref>.supabase.co), `key` the anon (or publishable) key. `fetchFn` and `page` (rows per request) are for tests.
 */
export function supabaseSource(url: string, key: string, fetchFn: typeof fetch = fetch, page = PAGE): SagaSource {
    const rest = `${url.replace(/\/$/, "")}/rest/v1`;
    // GET one table's rows, all pages. The key goes in `apikey` only: Supabase then uses the anon role, and newer
    // publishable keys (sb_publishable_…) aren't JWTs, so an `Authorization: Bearer` header with one is refused.
    async function rows<T>(table: string, query: string): Promise<T[]> {
        const out: T[] = [];
        for (let offset = 0; ; offset += page) {
            const res = await fetchFn(`${rest}/${table}?${query}&limit=${page}&offset=${offset}`, {
                headers: { apikey: key, Accept: "application/json" },
            });
            if (!res.ok) {
                const detail = await res.text().catch(() => "");
                throw new Error(`Supabase: loading ${table} failed: ${res.status} ${res.statusText} ${detail}`.trim());
            }
            const got = (await res.json()) as T[];
            out.push(...got);
            if (got.length < page) return out;
        }
    }
    const of = (id: string) => `saga_id=eq.${encodeURIComponent(id)}`;
    // All titles in one request, shared by every sagaTitle() call (the menu asks for each saga's).
    let titles: Promise<Map<string, string>> | null = null;
    return {
        listSagas: async () => {
            const sagas = await rows<{ id: string; category: Category }>("saga", "select=id,category&order=position");
            return readManifest(Object.fromEntries(sagas.map((s) => [s.id, s.category])));
        },
        sagaTitle: async (entry) => {
            titles ??= rows<{ id: string; title: string }>("saga", "select=id,title").then(
                (r) => new Map(r.map((s) => [s.id, s.title]))
            );
            return (await titles).get(entry.id) ?? entry.id;
        },
        loadSaga: async ({ id }) => {
            type SagaRow = SagaRecord["source"] & { id: string; title: string };
            type PersonRow = Omit<SagaRecord["people"][number], "born"> & { born: string | null };
            type MemberRow = { family_id: string; person_id: string; role: "parent" | "child" };
            const [sagas, notes, houses, people, families, members] = await Promise.all([
                rows<SagaRow>(
                    "saga",
                    `select=id,title,work,medium,author,canon,genre,covers&id=eq.${encodeURIComponent(id)}`
                ),
                rows<{ note: string }>("saga_note", `select=note&${of(id)}&order=position`),
                rows<SagaRecord["houses"][number]>("house", `select=name,color&${of(id)}&order=position`),
                rows<PersonRow>("person", `select=id,name,house,sex,born&${of(id)}&order=position`),
                rows<SagaRecord["families"][number]>("family", `select=id,adoptive&${of(id)}&order=position`),
                rows<MemberRow>("family_member", `select=family_id,person_id,role&${of(id)}&order=position`),
            ]);
            const saga = sagas[0];
            if (!saga) throw new Error(`Supabase: no saga "${id}"`);
            const { work, medium, author, canon, genre, covers } = saga;
            return toTree({
                id,
                title: saga.title,
                source: { work, medium, author, canon, genre, covers },
                notes: notes.map((n) => n.note),
                houses,
                // born is NULL where not recorded; the record leaves the field out then, as the files do.
                people: people.map(({ born, ...p }) => (born === null ? p : { ...p, born })),
                families,
                members: members.map((m) => ({ family: m.family_id, person: m.person_id, role: m.role })),
            });
        },
    };
}

// Supabase when both are set at build time (the deployed site), the static files otherwise (local dev, tests, forks).
const supabaseUrl = import.meta.env?.VITE_SUPABASE_URL as string | undefined;
const supabaseKey = import.meta.env?.VITE_SUPABASE_ANON_KEY as string | undefined;
const source: SagaSource = supabaseUrl && supabaseKey ? supabaseSource(supabaseUrl, supabaseKey) : staticSource;

/** The sagas, in menu order: id and category. */
export async function listSagas(): Promise<SagaIndexEntry[]> {
    const list = await source.listSagas();
    // For DevTools: which source the deployed site actually reads (the URL is already public in the bundle).
    console.info(
        `Family Tree: ${list.length} sagas from ${source === staticSource ? `static files (${base})` : `Supabase (${supabaseUrl})`}`
    );
    return list;
}
/** A saga's title, for the menu (the list has only ids). */
export const sagaTitle = (entry: SagaIndexEntry) => source.sagaTitle(entry);
/** Load a whole saga. Takes the manifest entry, because the static files' path includes the category. */
export const loadSaga = (entry: SagaIndexEntry) => source.loadSaga(entry);

/**
 * Either shape a backend may serve: the hand-written file (families inline, expanded here) or an already normalised
 * record (e.g. an API over the database, which has member rows). Told apart by whether `members` is present.
 */
export const toRecord = (data: SagaFile | SagaRecord): SagaRecord => ("members" in data ? data : expandSaga(data));

export function toTree(s: SagaRecord): Tree {
    const families = new Map(
        s.families.map((f) => [f.id, { parents: [] as string[], children: [] as string[], adoptive: f.adoptive }])
    );
    for (const m of s.members) {
        const f = families.get(m.family);
        if (!f) throw new Error(`${s.id}: member row references unknown family "${m.family}"`);
        (m.role === "parent" ? f.parents : f.children).push(m.person);
    }
    return {
        title: s.title,
        author: s.source.author,
        people: Object.fromEntries(s.people.map(({ id, ...p }) => [id, p])),
        families: [...families.values()],
        houseColors: Object.fromEntries(s.houses.map((h) => [h.name, h.color])),
    };
}
