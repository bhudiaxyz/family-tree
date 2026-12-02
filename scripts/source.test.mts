// Test for the Supabase source (src/data/source.ts supabaseSource): every saga loads from the REST API exactly as
// from its JSON file.
//
// What it does: loads db/schema.sql and db/seed.sql into an in-memory SQLite database and stands in for Supabase's
//   REST API (PostgREST) with a fetch that answers the source's GET /rest/v1/<table>?select=…&col=eq.…&order=…&limit=…
//   &offset=… requests from it. Then checks the menu list and titles, that every saga's Tree equals the one built from
//   its JSON file (people, siblings and houses in the same order), that rows are paged, that only the apikey header
//   is sent, and that a failed request is reported rather than hidden.
// Data: real sagas and the checked-in db/ files.
// Run alone: node --experimental-strip-types --no-warnings scripts/source.test.mts
// Notes: the stand-in understands only the query shapes the source sends; a new kind of query fails loudly here.

import assert from "node:assert/strict";
import fs from "node:fs";
import { DatabaseSync } from "node:sqlite";
import { expandSaga } from "../src/data/schema.ts";
import { supabaseSource, toTree } from "../src/data/source.ts";
import { readIndex, readSagaFile } from "./data.mts";

const URL_ = "https://example.supabase.co";
const KEY = "test-anon-key";
const file = (p: string) => fs.readFileSync(new URL(`../${p}`, import.meta.url), "utf8");

const db = new DatabaseSync(":memory:");
db.exec("PRAGMA foreign_keys = ON;");
db.exec(file("db/schema.sql"));
db.exec(file("db/seed.sql"));

const TABLES = new Set(["saga", "saga_note", "house", "person", "family", "family_member"]);
const BOOLEAN = new Set(["adoptive"]); // SQLite stores TRUE as 1; PostgREST returns JSON booleans
let requests = 0;
let failTable: string | null = null;

// GET /rest/v1/<table>?select=a,b&col=eq.value&order=col&limit=n&offset=n, answered from SQLite.
const fakeFetch = (async (input: string | URL | Request, init?: RequestInit) => {
    requests++;
    const url = new URL(String(input));
    const headers = new Headers(init?.headers);
    assert.equal(headers.get("apikey"), KEY, "the anon key is sent as apikey");
    assert.equal(headers.get("authorization"), null, "no Authorization header (publishable keys aren't JWTs)");
    const [, rest, v1, table] = url.pathname.split("/");
    assert.equal(`${rest}/${v1}`, "rest/v1", url.pathname);
    assert.ok(TABLES.has(table), `unknown table ${table}`);
    if (table === failTable)
        return new Response('{"message":"permission denied"}', { status: 401, statusText: "Unauthorized" });
    const cols = (url.searchParams.get("select") ?? "*").split(",");
    for (const c of cols) assert.match(c, /^[a-z_]+$/, `select column ${c}`);
    const where: string[] = [];
    const args: (string | number)[] = [];
    for (const [k, v] of url.searchParams) {
        if (["select", "order", "limit", "offset"].includes(k)) continue;
        assert.match(k, /^[a-z_]+$/, `filter column ${k}`);
        assert.ok(v.startsWith("eq."), `only eq filters: ${k}=${v}`);
        where.push(`${k} = ?`);
        args.push(v.slice(3));
    }
    const order = url.searchParams.get("order");
    if (order) assert.match(order, /^[a-z_]+$/, `order ${order}`);
    const sql =
        `SELECT ${cols.join(", ")} FROM ${table}` +
        (where.length ? ` WHERE ${where.join(" AND ")}` : "") +
        (order ? ` ORDER BY ${order}` : "") +
        " LIMIT ? OFFSET ?";
    const rows = db
        .prepare(sql)
        .all(...args, Number(url.searchParams.get("limit")), Number(url.searchParams.get("offset") ?? 0))
        .map((r) => Object.fromEntries(Object.entries(r).map(([k, v]) => [k, BOOLEAN.has(k) ? v === 1 : v])));
    return new Response(JSON.stringify(rows), { status: 200, headers: { "Content-Type": "application/json" } });
}) as typeof fetch;

// A small page, so paging is exercised (no saga reaches PostgREST's real 1000-row limit in one table).
const source = supabaseSource(`${URL_}/`, KEY, fakeFetch, 50);
const index = readIndex();
assert.deepEqual(await source.listSagas(), index, "menu list (order and categories) as sagas.json");
for (const entry of index) {
    const json = readSagaFile(entry);
    assert.equal(await source.sagaTitle(entry), json.title, `${entry.id}: title`);
    const before = requests;
    const tree = await source.loadSaga(entry);
    assert.deepEqual(tree, toTree(expandSaga(json)), `${entry.id}: loaded from Supabase differs from ${entry.id}.json`);
    // Six tables, one request each, plus one per extra page of 50.
    const rows = json.people.length + json.families.length * 2 + json.notes.length + Object.keys(json.houses).length;
    assert.ok(requests - before >= 6, `${entry.id}: one request per table at least`);
    if (rows > 300) assert.ok(requests - before > 6, `${entry.id}: large tables are paged`);
}
console.log(`ok  Supabase source: ${index.length} sagas load as their JSON files (menu, titles, order, paging)`);

failTable = "person";
await assert.rejects(source.loadSaga(index[0]), /Supabase: loading person failed: 401/, "a failed request is reported");
failTable = null;
await assert.rejects(source.loadSaga({ id: "no-such-saga", category: "fiction" }), /no saga "no-such-saga"/);
console.log("ok  Supabase source: failures are reported (an HTTP error, a missing saga)");
