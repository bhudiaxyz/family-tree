-- Supabase: read-only access to the saga tables for the public (anon) key, which the static site ships with.
--
-- Run once in the Supabase SQL editor after db/schema.sql (and db/seed.sql, or any time: it doesn't touch rows).
-- Re-runnable. PostgreSQL only (Supabase's roles; SQLite has none).
-- What it allows: SELECT on the six saga tables, for anon and signed-in users alike, through Supabase's REST API
-- (/rest/v1/<table>), which is all the app does (src/data/source.ts). Nothing else: no INSERT, UPDATE or DELETE for
-- either role, enforced twice: the table privileges are revoked, and row-level security is on with only a SELECT
-- policy, so even a future GRANT doesn't open writes. Load or change data with the service role (the SQL editor, or
-- the service_role key, which must never be put in the site or the repository).
-- The anon key is meant to be public (it's in the built JavaScript): this file is what keeps it read-only.

BEGIN;

GRANT USAGE ON SCHEMA public TO anon, authenticated;

-- Supabase grants anon and authenticated everything on new tables by default; take writes back.
REVOKE INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON saga, saga_note, house, person, family, family_member
    FROM anon, authenticated;
GRANT SELECT ON saga, saga_note, house, person, family, family_member TO anon, authenticated;

ALTER TABLE saga          ENABLE ROW LEVEL SECURITY;
ALTER TABLE saga_note     ENABLE ROW LEVEL SECURITY;
ALTER TABLE house         ENABLE ROW LEVEL SECURITY;
ALTER TABLE person        ENABLE ROW LEVEL SECURITY;
ALTER TABLE family        ENABLE ROW LEVEL SECURITY;
ALTER TABLE family_member ENABLE ROW LEVEL SECURITY;

-- One read-everything policy per table (sagas are public data). DROP first, so the file can be re-run.
DROP POLICY IF EXISTS "public read" ON saga;
DROP POLICY IF EXISTS "public read" ON saga_note;
DROP POLICY IF EXISTS "public read" ON house;
DROP POLICY IF EXISTS "public read" ON person;
DROP POLICY IF EXISTS "public read" ON family;
DROP POLICY IF EXISTS "public read" ON family_member;
CREATE POLICY "public read" ON saga          FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "public read" ON saga_note     FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "public read" ON house         FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "public read" ON person        FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "public read" ON family        FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "public read" ON family_member FOR SELECT TO anon, authenticated USING (true);

COMMIT;
