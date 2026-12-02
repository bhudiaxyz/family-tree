-- Drops every saga table (db/schema.sql), and all their data, so the database can be rebuilt from scratch:
-- run this, then db/schema.sql, db/seed.sql and db/supabase-anon.sql.
-- Portable SQL (PostgreSQL / SQLite). Tables go children first, so no foreign key blocks a drop and no CASCADE is
-- needed; their indexes, grants, row-level security and policies go with them, hence re-running supabase-anon.sql.
-- IRREVERSIBLE: there is no undo. On Supabase, check the project before running it.

BEGIN;
DROP TABLE IF EXISTS family_member;
DROP TABLE IF EXISTS family;
DROP TABLE IF EXISTS person;
DROP TABLE IF EXISTS house;
DROP TABLE IF EXISTS saga_note;
DROP TABLE IF EXISTS saga;
COMMIT;
