-- Relational schema for saga data. Mirrors src/data/schema.ts (SagaRecord) table for table.
-- Portable SQL (PostgreSQL / SQLite). The app can read these tables straight from Supabase's REST API
-- (src/data/source.ts; anon read access in db/supabase-anon.sql), or from any API serving /sagas.json and
-- /<category>/<id>.json (VITE_DATA_URL). Every table has a `position`: rows come back in file order only with
-- ORDER BY position (a database promises no order otherwise), and that order matters: the menu, the legend, the
-- search's tie order, brothers and sisters' order, and the layout's starting order all follow it.

CREATE TABLE saga (
    id       TEXT PRIMARY KEY,
    -- Kind of family; also the data sub-folder (<category>/<id>.json). Keep in step with CATEGORIES in
    -- src/data/schema.ts when adding a category.
    category TEXT NOT NULL CHECK (category IN ('fiction', 'history', 'mythology', 'religion')),
    position INTEGER NOT NULL UNIQUE,  -- drop-down order (sagas.json order); lowest loads first
    title    TEXT NOT NULL,
    work    TEXT NOT NULL,
    medium  TEXT NOT NULL,
    author  TEXT NOT NULL,
    canon   TEXT NOT NULL,
    genre   TEXT NOT NULL,
    covers  TEXT NOT NULL
);

CREATE TABLE saga_note (
    saga_id  TEXT NOT NULL REFERENCES saga(id) ON DELETE CASCADE,
    position INTEGER NOT NULL,
    note     TEXT NOT NULL,
    PRIMARY KEY (saga_id, position)
);

CREATE TABLE house (
    saga_id TEXT NOT NULL REFERENCES saga(id) ON DELETE CASCADE,
    name     TEXT NOT NULL,
    color    TEXT NOT NULL,
    position INTEGER NOT NULL,  -- legend order (the file's `houses` order)
    PRIMARY KEY (saga_id, name),
    UNIQUE (saga_id, position)
);

-- Person ids are unique within a saga (the same character can appear in several sagas).
CREATE TABLE person (
    saga_id TEXT NOT NULL,
    id      TEXT NOT NULL,
    name    TEXT NOT NULL,
    house   TEXT NOT NULL,
    sex     TEXT NOT NULL CHECK (sex IN ('m', 'f')),
    -- YYYY-MM-DD, 00 for an unknown month or day ("1430-00-00" is about 1430); NULL when not recorded.
    born    TEXT CHECK (born IS NULL OR length(born) = 10),
    position INTEGER NOT NULL,  -- the file's order: main figures first (search ties and the layout follow it)
    PRIMARY KEY (saga_id, id),
    UNIQUE (saga_id, position),
    FOREIGN KEY (saga_id) REFERENCES saga(id) ON DELETE CASCADE,
    FOREIGN KEY (saga_id, house) REFERENCES house(saga_id, name)
);

CREATE TABLE family (
    saga_id  TEXT NOT NULL REFERENCES saga(id) ON DELETE CASCADE,
    id       TEXT NOT NULL,
    adoptive BOOLEAN NOT NULL DEFAULT FALSE,
    position INTEGER NOT NULL,  -- the file's order (ids are <saga>-f<position + 1>)
    PRIMARY KEY (saga_id, id),
    UNIQUE (saga_id, position)
);

CREATE TABLE family_member (
    saga_id   TEXT NOT NULL,
    family_id TEXT NOT NULL,
    person_id TEXT NOT NULL,
    role      TEXT NOT NULL CHECK (role IN ('parent', 'child')),
    position  INTEGER NOT NULL,  -- order within the saga: each family's parents, then its children, in file order
    PRIMARY KEY (saga_id, family_id, person_id, role),
    UNIQUE (saga_id, position),
    FOREIGN KEY (saga_id, family_id) REFERENCES family(saga_id, id) ON DELETE CASCADE,
    FOREIGN KEY (saga_id, person_id) REFERENCES person(saga_id, id) ON DELETE CASCADE
);

-- Indexes. Each primary key and UNIQUE (saga_id, position) is already an index, which covers every query the app
-- makes (one saga's rows, ORDER BY position) and the foreign keys whose columns lead an index. The rest:
--   foreign keys: a database doesn't index the referencing columns for you, so without these, deleting a person or a
--   house (every re-seed deletes and re-inserts each saga, cascading) scans the whole child table;
--   search: looking a person up by name within a saga, e.g. through the REST API (?name=ilike.*potter*).
CREATE INDEX IF NOT EXISTS person_house ON person (saga_id, house);
CREATE INDEX IF NOT EXISTS family_member_person ON family_member (saga_id, person_id);
CREATE INDEX IF NOT EXISTS person_name ON person (saga_id, name);
