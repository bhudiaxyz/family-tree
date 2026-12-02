-- =================================================================================================
-- Family Tree: database seed
-- Generated from public/data/*.json by scripts/seed-sql.mts. Do not edit: run `npm run db:seed`.
-- Contents: 17 sagas, 1716 people, 908 families, 2666 family-member rows.
-- =================================================================================================
--
-- Load after db/schema.sql:
--   PostgreSQL: psql -d family_tree -f db/schema.sql -f db/seed.sql
--   SQLite:     sqlite3 family_tree.db "PRAGMA foreign_keys = ON;" ".read db/schema.sql" ".read db/seed.sql"
--
-- Each saga is one section: it is deleted first (cascading to all its rows), then re-inserted in dependency
-- order (saga, notes, houses, people, families with their members), so the file can be re-run safely.
--
-- Sagas, in drop-down order:
--    1. Game of Thrones          fiction   got
--    2. Fire & Blood             fiction   fireblood
--    3. The Lord of the Rings    fiction   lotr
--    4. The Silmarillion         fiction   silmarillion
--    5. Dune                     fiction   dune
--    6. Harry Potter             fiction   potter
--    7. Star Wars                fiction   starwars
--    8. The Wheel of Time        fiction   wot
--    9. The Stormlight Archive   fiction   stormlight
--   10. The Witcher              fiction   witcher
--   11. English Royal Family (Tudors) history   english-royal
--   12. Greek Gods               mythology greek-gods
--   13. Norse Gods               mythology norse-gods
--   14. Roman Gods               mythology roman-gods
--   15. The Bible                religion  bible
--   16. Babylonian Gods          mythology babylonian-gods
--   17. Nehru–Gandhi Family      history   nehru-gandhi

BEGIN;


-- =================================================================================================
-- SAGA 1 of 17: GAME OF THRONES   [id: got, category: fiction]
-- Author:  David Benioff & D. B. Weiss; novels by George R. R. Martin
-- Medium:  Television series (HBO, 2011–2019), based on A Song of Ice and Fire
-- Canon:   TV show (where it differs from the books, the show is followed)
-- Covers:  Stark, Tully, Arryn, Targaryen, Lannister and Baratheon, from Robert's Rebellion to
-- the show's present.
-- Rows:    9 houses, 42 people, 15 families, 57 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'got';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('got', 'fiction', 0, 'Game of Thrones', 'Game of Thrones', 'Television series (HBO, 2011–2019), based on A Song of Ice and Fire', 'David Benioff & D. B. Weiss; novels by George R. R. Martin', 'TV show (where it differs from the books, the show is followed)', 'Fantasy', 'Stark, Tully, Arryn, Targaryen, Lannister and Baratheon, from Robert''s Rebellion to the show''s present.');

-- ── Houses (9) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('got', 'Stark', '#9aa9b8', 0),
    ('got', 'Tully', '#3f6fd1', 1),
    ('got', 'Arryn', '#7fc4ff', 2),
    ('got', 'Targaryen', '#c0262d', 3),
    ('got', 'Martell', '#e88a2b', 4),
    ('got', 'Dothraki', '#a5793f', 5),
    ('got', 'Lannister', '#e0b23a', 6),
    ('got', 'Baratheon', '#f2d64b', 7),
    ('got', 'Florent', '#9c6ad6', 8);

-- ── People (42, grouped by house) ──────────────────────────────────────────────────────────────
-- Stark (11)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('got', 'rickard', 'Rickard Stark', 'Stark', 'm', NULL, 0),
    ('got', 'lyarra', 'Lyarra Stark', 'Stark', 'f', NULL, 1),
    ('got', 'eddard', 'Eddard Stark', 'Stark', 'm', NULL, 2),
    ('got', 'lyanna', 'Lyanna Stark', 'Stark', 'f', NULL, 3),
    ('got', 'benjen', 'Benjen Stark', 'Stark', 'm', NULL, 4),
    ('got', 'robb', 'Robb Stark', 'Stark', 'm', NULL, 5),
    ('got', 'sansa', 'Sansa Stark', 'Stark', 'f', NULL, 6),
    ('got', 'arya', 'Arya Stark', 'Stark', 'f', NULL, 7),
    ('got', 'bran', 'Bran Stark', 'Stark', 'm', NULL, 8),
    ('got', 'rickon', 'Rickon Stark', 'Stark', 'm', NULL, 9),
    ('got', 'jon', 'Jon Snow', 'Stark', 'm', NULL, 10);
-- Tully (4)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('got', 'hoster', 'Hoster Tully', 'Tully', 'm', NULL, 11),
    ('got', 'catelyn', 'Catelyn Tully', 'Tully', 'f', NULL, 12),
    ('got', 'lysa', 'Lysa Tully', 'Tully', 'f', NULL, 13),
    ('got', 'edmure', 'Edmure Tully', 'Tully', 'm', NULL, 14);
-- Arryn (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('got', 'jonArryn', 'Jon Arryn', 'Arryn', 'm', NULL, 15),
    ('got', 'robin', 'Robin Arryn', 'Arryn', 'm', NULL, 16);
-- Targaryen (7)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('got', 'aerys', 'Aerys II Targaryen', 'Targaryen', 'm', NULL, 17),
    ('got', 'rhaella', 'Rhaella Targaryen', 'Targaryen', 'f', NULL, 18),
    ('got', 'rhaegar', 'Rhaegar Targaryen', 'Targaryen', 'm', NULL, 19),
    ('got', 'viserys', 'Viserys Targaryen', 'Targaryen', 'm', NULL, 20),
    ('got', 'daenerys', 'Daenerys Targaryen', 'Targaryen', 'f', NULL, 21),
    ('got', 'rhaenys', 'Rhaenys Targaryen', 'Targaryen', 'f', NULL, 23),
    ('got', 'aegon', 'Aegon Targaryen', 'Targaryen', 'm', NULL, 24);
-- Martell (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('got', 'elia', 'Elia Martell', 'Martell', 'f', NULL, 22);
-- Dothraki (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('got', 'drogo', 'Khal Drogo', 'Dothraki', 'm', NULL, 25);
-- Lannister (8)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('got', 'tywin', 'Tywin Lannister', 'Lannister', 'm', NULL, 26),
    ('got', 'joanna', 'Joanna Lannister', 'Lannister', 'f', NULL, 27),
    ('got', 'cersei', 'Cersei Lannister', 'Lannister', 'f', NULL, 28),
    ('got', 'jaime', 'Jaime Lannister', 'Lannister', 'm', NULL, 29),
    ('got', 'tyrion', 'Tyrion Lannister', 'Lannister', 'm', NULL, 30),
    ('got', 'joffrey', 'Joffrey Baratheon', 'Lannister', 'm', NULL, 39),
    ('got', 'myrcella', 'Myrcella Baratheon', 'Lannister', 'f', NULL, 40),
    ('got', 'tommen', 'Tommen Baratheon', 'Lannister', 'm', NULL, 41);
-- Baratheon (7)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('got', 'steffon', 'Steffon Baratheon', 'Baratheon', 'm', NULL, 31),
    ('got', 'cassana', 'Cassana Baratheon', 'Baratheon', 'f', NULL, 32),
    ('got', 'robert', 'Robert Baratheon', 'Baratheon', 'm', NULL, 33),
    ('got', 'stannis', 'Stannis Baratheon', 'Baratheon', 'm', NULL, 34),
    ('got', 'renly', 'Renly Baratheon', 'Baratheon', 'm', NULL, 35),
    ('got', 'shireen', 'Shireen Baratheon', 'Baratheon', 'f', NULL, 37),
    ('got', 'gendry', 'Gendry', 'Baratheon', 'm', NULL, 38);
-- Florent (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('got', 'selyse', 'Selyse Florent', 'Florent', 'f', NULL, 36);

-- ── Families (15, each followed by its members) ────────────────────────────────────────────────
-- got-f1: Rickard Stark + Lyarra Stark → Eddard Stark, Lyanna Stark, Benjen Stark
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f1', 'rickard', 'parent', 0),
    ('got', 'got-f1', 'lyarra', 'parent', 1),
    ('got', 'got-f1', 'eddard', 'child', 2),
    ('got', 'got-f1', 'lyanna', 'child', 3),
    ('got', 'got-f1', 'benjen', 'child', 4);
-- got-f2: Eddard Stark + Catelyn Tully → Robb Stark, Sansa Stark, Arya Stark, Bran Stark, Rickon Stark
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f2', 'eddard', 'parent', 5),
    ('got', 'got-f2', 'catelyn', 'parent', 6),
    ('got', 'got-f2', 'robb', 'child', 7),
    ('got', 'got-f2', 'sansa', 'child', 8),
    ('got', 'got-f2', 'arya', 'child', 9),
    ('got', 'got-f2', 'bran', 'child', 10),
    ('got', 'got-f2', 'rickon', 'child', 11);
-- got-f3: Rhaegar Targaryen + Lyanna Stark → Jon Snow
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f3', 'rhaegar', 'parent', 12),
    ('got', 'got-f3', 'lyanna', 'parent', 13),
    ('got', 'got-f3', 'jon', 'child', 14);
-- got-f4: Hoster Tully → Catelyn Tully, Lysa Tully, Edmure Tully
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f4', 'hoster', 'parent', 15),
    ('got', 'got-f4', 'catelyn', 'child', 16),
    ('got', 'got-f4', 'lysa', 'child', 17),
    ('got', 'got-f4', 'edmure', 'child', 18);
-- got-f5: Jon Arryn + Lysa Tully → Robin Arryn
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f5', 'jonArryn', 'parent', 19),
    ('got', 'got-f5', 'lysa', 'parent', 20),
    ('got', 'got-f5', 'robin', 'child', 21);
-- got-f6: Aerys II Targaryen + Rhaella Targaryen → Rhaegar Targaryen, Viserys Targaryen, Daenerys Targaryen
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f6', 'aerys', 'parent', 22),
    ('got', 'got-f6', 'rhaella', 'parent', 23),
    ('got', 'got-f6', 'rhaegar', 'child', 24),
    ('got', 'got-f6', 'viserys', 'child', 25),
    ('got', 'got-f6', 'daenerys', 'child', 26);
-- got-f7: Rhaegar Targaryen + Elia Martell → Rhaenys Targaryen, Aegon Targaryen
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f7', 'rhaegar', 'parent', 27),
    ('got', 'got-f7', 'elia', 'parent', 28),
    ('got', 'got-f7', 'rhaenys', 'child', 29),
    ('got', 'got-f7', 'aegon', 'child', 30);
-- got-f8: Khal Drogo + Daenerys Targaryen (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f8', 'drogo', 'parent', 31),
    ('got', 'got-f8', 'daenerys', 'parent', 32);
-- got-f9: Tywin Lannister + Joanna Lannister → Cersei Lannister, Jaime Lannister, Tyrion Lannister
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f9', 'tywin', 'parent', 33),
    ('got', 'got-f9', 'joanna', 'parent', 34),
    ('got', 'got-f9', 'cersei', 'child', 35),
    ('got', 'got-f9', 'jaime', 'child', 36),
    ('got', 'got-f9', 'tyrion', 'child', 37);
-- got-f10: Steffon Baratheon + Cassana Baratheon → Robert Baratheon, Stannis Baratheon, Renly Baratheon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f10', 'steffon', 'parent', 38),
    ('got', 'got-f10', 'cassana', 'parent', 39),
    ('got', 'got-f10', 'robert', 'child', 40),
    ('got', 'got-f10', 'stannis', 'child', 41),
    ('got', 'got-f10', 'renly', 'child', 42);
-- got-f11: Robert Baratheon + Cersei Lannister (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f11', 'robert', 'parent', 43),
    ('got', 'got-f11', 'cersei', 'parent', 44);
-- got-f12: Jaime Lannister + Cersei Lannister → Joffrey Baratheon, Myrcella Baratheon, Tommen Baratheon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f12', 'jaime', 'parent', 45),
    ('got', 'got-f12', 'cersei', 'parent', 46),
    ('got', 'got-f12', 'joffrey', 'child', 47),
    ('got', 'got-f12', 'myrcella', 'child', 48),
    ('got', 'got-f12', 'tommen', 'child', 49);
-- got-f13: Robert Baratheon → Gendry
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f13', FALSE, 12);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f13', 'robert', 'parent', 50),
    ('got', 'got-f13', 'gendry', 'child', 51);
-- got-f14: Stannis Baratheon + Selyse Florent → Shireen Baratheon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f14', FALSE, 13);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f14', 'stannis', 'parent', 52),
    ('got', 'got-f14', 'selyse', 'parent', 53),
    ('got', 'got-f14', 'shireen', 'child', 54);
-- got-f15: Tyrion Lannister + Sansa Stark (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('got', 'got-f15', FALSE, 14);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('got', 'got-f15', 'tyrion', 'parent', 55),
    ('got', 'got-f15', 'sansa', 'parent', 56);


-- =================================================================================================
-- SAGA 2 of 17: FIRE & BLOOD   [id: fireblood, category: fiction]
-- Author:  George R. R. Martin
-- Medium:  Novel (2018), a fictional history; adapted as HBO's House of the Dragon (2022–)
-- Canon:   Book (where it differs from the show, the book is followed)
-- Covers:  House Targaryen from Aegon the Conqueror to the Dance of the Dragons and its
-- aftermath: seven generations, with heavy intermarriage.
-- Rows:    5 houses, 40 people, 18 families, 66 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'fireblood';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('fireblood', 'fiction', 1, 'Fire & Blood', 'Fire & Blood', 'Novel (2018), a fictional history; adapted as HBO''s House of the Dragon (2022–)', 'George R. R. Martin', 'Book (where it differs from the show, the book is followed)', 'Fantasy', 'House Targaryen from Aegon the Conqueror to the Dance of the Dragons and its aftermath: seven generations, with heavy intermarriage.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('fireblood', 0, 'Rhaenyra''s three eldest are officially Laenor''s; the books strongly imply Harwin Strong. Shown as Laenor''s.'),
    ('fireblood', 1, 'only the main royal line; Jaehaerys I had 13 children, add the rest if wanted.');

-- ── Houses (5) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('fireblood', 'Targaryen', '#c0262d', 0),
    ('fireblood', 'Velaryon', '#3c8fa8', 1),
    ('fireblood', 'Baratheon', '#f2d64b', 2),
    ('fireblood', 'Arryn', '#7fc4ff', 3),
    ('fireblood', 'Hightower', '#3f9a4b', 4);

-- ── People (40, grouped by house) ──────────────────────────────────────────────────────────────
-- Targaryen (28)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('fireblood', 'aegonI', 'Aegon I the Conqueror', 'Targaryen', 'm', NULL, 0),
    ('fireblood', 'visenya', 'Visenya', 'Targaryen', 'f', NULL, 1),
    ('fireblood', 'rhaenysQ', 'Rhaenys (queen)', 'Targaryen', 'f', NULL, 2),
    ('fireblood', 'aenys', 'Aenys I', 'Targaryen', 'm', NULL, 3),
    ('fireblood', 'maegor', 'Maegor the Cruel', 'Targaryen', 'm', NULL, 4),
    ('fireblood', 'aegonU', 'Aegon the Uncrowned', 'Targaryen', 'm', NULL, 6),
    ('fireblood', 'rhaenaA', 'Rhaena', 'Targaryen', 'f', NULL, 7),
    ('fireblood', 'viserysA', 'Viserys (son of Aenys)', 'Targaryen', 'm', NULL, 8),
    ('fireblood', 'jaehaerys', 'Jaehaerys I', 'Targaryen', 'm', NULL, 9),
    ('fireblood', 'alysanne', 'Alysanne', 'Targaryen', 'f', NULL, 10),
    ('fireblood', 'aemon', 'Aemon (Prince of Dragonstone)', 'Targaryen', 'm', NULL, 11),
    ('fireblood', 'baelon', 'Baelon the Brave', 'Targaryen', 'm', NULL, 12),
    ('fireblood', 'alyssaT', 'Alyssa Targaryen', 'Targaryen', 'f', NULL, 13),
    ('fireblood', 'rhaenys', 'Rhaenys (Queen Who Never Was)', 'Targaryen', 'f', NULL, 15),
    ('fireblood', 'viserysI', 'Viserys I', 'Targaryen', 'm', NULL, 19),
    ('fireblood', 'daemon', 'Daemon Targaryen', 'Targaryen', 'm', NULL, 20),
    ('fireblood', 'rhaenyra', 'Rhaenyra Targaryen', 'Targaryen', 'f', NULL, 24),
    ('fireblood', 'aegonII', 'Aegon II', 'Targaryen', 'm', NULL, 25),
    ('fireblood', 'helaena', 'Helaena', 'Targaryen', 'f', NULL, 26),
    ('fireblood', 'aemond', 'Aemond One-Eye', 'Targaryen', 'm', NULL, 27),
    ('fireblood', 'daeron', 'Daeron the Daring', 'Targaryen', 'm', NULL, 28),
    ('fireblood', 'baela', 'Baela Targaryen', 'Targaryen', 'f', NULL, 32),
    ('fireblood', 'rhaenaD', 'Rhaena Targaryen', 'Targaryen', 'f', NULL, 33),
    ('fireblood', 'aegonIII', 'Aegon III', 'Targaryen', 'm', NULL, 34),
    ('fireblood', 'viserysII', 'Viserys II', 'Targaryen', 'm', NULL, 35),
    ('fireblood', 'jaehaerysH', 'Jaehaerys (son of Aegon II)', 'Targaryen', 'm', NULL, 36),
    ('fireblood', 'jaehaera', 'Jaehaera', 'Targaryen', 'f', NULL, 37),
    ('fireblood', 'maelor', 'Maelor', 'Targaryen', 'm', NULL, 38);
-- Velaryon (8)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('fireblood', 'alyssa', 'Alyssa Velaryon', 'Velaryon', 'f', NULL, 5),
    ('fireblood', 'corlys', 'Corlys Velaryon', 'Velaryon', 'm', NULL, 16),
    ('fireblood', 'laena', 'Laena Velaryon', 'Velaryon', 'f', NULL, 17),
    ('fireblood', 'laenor', 'Laenor Velaryon', 'Velaryon', 'm', NULL, 18),
    ('fireblood', 'jacaerys', 'Jacaerys Velaryon', 'Velaryon', 'm', NULL, 29),
    ('fireblood', 'lucerys', 'Lucerys Velaryon', 'Velaryon', 'm', NULL, 30),
    ('fireblood', 'joffreyV', 'Joffrey Velaryon', 'Velaryon', 'm', NULL, 31),
    ('fireblood', 'daenaera', 'Daenaera Velaryon', 'Velaryon', 'f', NULL, 39);
-- Baratheon (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('fireblood', 'jocelyn', 'Jocelyn Baratheon', 'Baratheon', 'f', NULL, 14);
-- Arryn (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('fireblood', 'aemma', 'Aemma Arryn', 'Arryn', 'f', NULL, 21);
-- Hightower (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('fireblood', 'alicent', 'Alicent Hightower', 'Hightower', 'f', NULL, 22),
    ('fireblood', 'otto', 'Otto Hightower', 'Hightower', 'm', NULL, 23);

-- ── Families (18, each followed by its members) ────────────────────────────────────────────────
-- fireblood-f1: Aegon I the Conqueror + Rhaenys (queen) → Aenys I
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f1', 'aegonI', 'parent', 0),
    ('fireblood', 'fireblood-f1', 'rhaenysQ', 'parent', 1),
    ('fireblood', 'fireblood-f1', 'aenys', 'child', 2);
-- fireblood-f2: Aegon I the Conqueror + Visenya → Maegor the Cruel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f2', 'aegonI', 'parent', 3),
    ('fireblood', 'fireblood-f2', 'visenya', 'parent', 4),
    ('fireblood', 'fireblood-f2', 'maegor', 'child', 5);
-- fireblood-f3: Aenys I + Alyssa Velaryon → Aegon the Uncrowned, Rhaena, Viserys (son of Aenys), Jaehaerys I, Alysanne
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f3', 'aenys', 'parent', 6),
    ('fireblood', 'fireblood-f3', 'alyssa', 'parent', 7),
    ('fireblood', 'fireblood-f3', 'aegonU', 'child', 8),
    ('fireblood', 'fireblood-f3', 'rhaenaA', 'child', 9),
    ('fireblood', 'fireblood-f3', 'viserysA', 'child', 10),
    ('fireblood', 'fireblood-f3', 'jaehaerys', 'child', 11),
    ('fireblood', 'fireblood-f3', 'alysanne', 'child', 12);
-- fireblood-f4: Aegon the Uncrowned + Rhaena (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f4', 'aegonU', 'parent', 13),
    ('fireblood', 'fireblood-f4', 'rhaenaA', 'parent', 14);
-- fireblood-f5: Maegor the Cruel + Rhaena (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f5', 'maegor', 'parent', 15),
    ('fireblood', 'fireblood-f5', 'rhaenaA', 'parent', 16);
-- fireblood-f6: Jaehaerys I + Alysanne → Aemon (Prince of Dragonstone), Baelon the Brave, Alyssa Targaryen
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f6', 'jaehaerys', 'parent', 17),
    ('fireblood', 'fireblood-f6', 'alysanne', 'parent', 18),
    ('fireblood', 'fireblood-f6', 'aemon', 'child', 19),
    ('fireblood', 'fireblood-f6', 'baelon', 'child', 20),
    ('fireblood', 'fireblood-f6', 'alyssaT', 'child', 21);
-- fireblood-f7: Aemon (Prince of Dragonstone) + Jocelyn Baratheon → Rhaenys (Queen Who Never Was)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f7', 'aemon', 'parent', 22),
    ('fireblood', 'fireblood-f7', 'jocelyn', 'parent', 23),
    ('fireblood', 'fireblood-f7', 'rhaenys', 'child', 24);
-- fireblood-f8: Baelon the Brave + Alyssa Targaryen → Viserys I, Daemon Targaryen
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f8', 'baelon', 'parent', 25),
    ('fireblood', 'fireblood-f8', 'alyssaT', 'parent', 26),
    ('fireblood', 'fireblood-f8', 'viserysI', 'child', 27),
    ('fireblood', 'fireblood-f8', 'daemon', 'child', 28);
-- fireblood-f9: Corlys Velaryon + Rhaenys (Queen Who Never Was) → Laena Velaryon, Laenor Velaryon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f9', 'corlys', 'parent', 29),
    ('fireblood', 'fireblood-f9', 'rhaenys', 'parent', 30),
    ('fireblood', 'fireblood-f9', 'laena', 'child', 31),
    ('fireblood', 'fireblood-f9', 'laenor', 'child', 32);
-- fireblood-f10: Viserys I + Aemma Arryn → Rhaenyra Targaryen
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f10', 'viserysI', 'parent', 33),
    ('fireblood', 'fireblood-f10', 'aemma', 'parent', 34),
    ('fireblood', 'fireblood-f10', 'rhaenyra', 'child', 35);
-- fireblood-f11: Otto Hightower → Alicent Hightower
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f11', 'otto', 'parent', 36),
    ('fireblood', 'fireblood-f11', 'alicent', 'child', 37);
-- fireblood-f12: Viserys I + Alicent Hightower → Aegon II, Helaena, Aemond One-Eye, Daeron the Daring
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f12', 'viserysI', 'parent', 38),
    ('fireblood', 'fireblood-f12', 'alicent', 'parent', 39),
    ('fireblood', 'fireblood-f12', 'aegonII', 'child', 40),
    ('fireblood', 'fireblood-f12', 'helaena', 'child', 41),
    ('fireblood', 'fireblood-f12', 'aemond', 'child', 42),
    ('fireblood', 'fireblood-f12', 'daeron', 'child', 43);
-- fireblood-f13: Laenor Velaryon + Rhaenyra Targaryen → Jacaerys Velaryon, Lucerys Velaryon, Joffrey Velaryon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f13', FALSE, 12);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f13', 'laenor', 'parent', 44),
    ('fireblood', 'fireblood-f13', 'rhaenyra', 'parent', 45),
    ('fireblood', 'fireblood-f13', 'jacaerys', 'child', 46),
    ('fireblood', 'fireblood-f13', 'lucerys', 'child', 47),
    ('fireblood', 'fireblood-f13', 'joffreyV', 'child', 48);
-- fireblood-f14: Daemon Targaryen + Laena Velaryon → Baela Targaryen, Rhaena Targaryen
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f14', FALSE, 13);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f14', 'daemon', 'parent', 49),
    ('fireblood', 'fireblood-f14', 'laena', 'parent', 50),
    ('fireblood', 'fireblood-f14', 'baela', 'child', 51),
    ('fireblood', 'fireblood-f14', 'rhaenaD', 'child', 52);
-- fireblood-f15: Daemon Targaryen + Rhaenyra Targaryen → Aegon III, Viserys II
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f15', FALSE, 14);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f15', 'daemon', 'parent', 53),
    ('fireblood', 'fireblood-f15', 'rhaenyra', 'parent', 54),
    ('fireblood', 'fireblood-f15', 'aegonIII', 'child', 55),
    ('fireblood', 'fireblood-f15', 'viserysII', 'child', 56);
-- fireblood-f16: Aegon II + Helaena → Jaehaerys (son of Aegon II), Jaehaera, Maelor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f16', FALSE, 15);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f16', 'aegonII', 'parent', 57),
    ('fireblood', 'fireblood-f16', 'helaena', 'parent', 58),
    ('fireblood', 'fireblood-f16', 'jaehaerysH', 'child', 59),
    ('fireblood', 'fireblood-f16', 'jaehaera', 'child', 60),
    ('fireblood', 'fireblood-f16', 'maelor', 'child', 61);
-- fireblood-f17: Aegon III + Jaehaera (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f17', FALSE, 16);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f17', 'aegonIII', 'parent', 62),
    ('fireblood', 'fireblood-f17', 'jaehaera', 'parent', 63);
-- fireblood-f18: Aegon III + Daenaera Velaryon (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('fireblood', 'fireblood-f18', FALSE, 17);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('fireblood', 'fireblood-f18', 'aegonIII', 'parent', 64),
    ('fireblood', 'fireblood-f18', 'daenaera', 'parent', 65);


-- =================================================================================================
-- SAGA 3 of 17: THE LORD OF THE RINGS   [id: lotr, category: fiction]
-- Author:  J. R. R. Tolkien
-- Medium:  Novel (1954–1955), with its appendices; The Silmarillion for the earliest generations
-- Canon:   Books, chiefly Appendix A ("Annals of the Kings and Rulers")
-- Covers:  The half-elven line and House of Elrond, the heirs of Isildur down to Aragorn, and
-- the royal houses of Rohan and Gondor.
-- Rows:    8 houses, 32 people, 13 families, 43 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'lotr';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('lotr', 'fiction', 2, 'The Lord of the Rings', 'The Lord of the Rings', 'Novel (1954–1955), with its appendices; The Silmarillion for the earliest generations', 'J. R. R. Tolkien', 'Books, chiefly Appendix A ("Annals of the Kings and Rulers")', 'High fantasy', 'The half-elven line and House of Elrond, the heirs of Isildur down to Aragorn, and the royal houses of Rohan and Gondor.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('lotr', 0, 'Valandil→Arathorn skips ~37 generations of Chieftains; add them if the full line matters.');

-- ── Houses (8) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('lotr', 'Half-elven', '#b9d7f0', 0),
    ('lotr', 'Lothlórien', '#e6cf6a', 1),
    ('lotr', 'Númenor', '#3b6fb6', 2),
    ('lotr', 'Elendil', '#e8e8ee', 3),
    ('lotr', 'Dúnedain', '#5b7a5a', 4),
    ('lotr', 'Rohan', '#3f9a4b', 5),
    ('lotr', 'Gondor', '#c8ccd8', 6),
    ('lotr', 'Dol Amroth', '#4aa8c8', 7);

-- ── People (32, grouped by house) ──────────────────────────────────────────────────────────────
-- Half-elven (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('lotr', 'earendil', 'Eärendil', 'Half-elven', 'm', NULL, 0),
    ('lotr', 'elwing', 'Elwing', 'Half-elven', 'f', NULL, 1),
    ('lotr', 'elrond', 'Elrond', 'Half-elven', 'm', NULL, 2),
    ('lotr', 'elladan', 'Elladan', 'Half-elven', 'm', NULL, 7),
    ('lotr', 'elrohir', 'Elrohir', 'Half-elven', 'm', NULL, 8),
    ('lotr', 'arwen', 'Arwen Undómiel', 'Half-elven', 'f', NULL, 9);
-- Lothlórien (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('lotr', 'celeborn', 'Celeborn', 'Lothlórien', 'm', NULL, 4),
    ('lotr', 'galadriel', 'Galadriel', 'Lothlórien', 'f', NULL, 5),
    ('lotr', 'celebrian', 'Celebrían', 'Lothlórien', 'f', NULL, 6);
-- Númenor (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('lotr', 'elros', 'Elros Tar-Minyatur', 'Númenor', 'm', NULL, 3);
-- Elendil (5)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('lotr', 'elendil', 'Elendil', 'Elendil', 'm', NULL, 10),
    ('lotr', 'isildur', 'Isildur', 'Elendil', 'm', NULL, 11),
    ('lotr', 'anarion', 'Anárion', 'Elendil', 'm', NULL, 12),
    ('lotr', 'elendur', 'Elendur', 'Elendil', 'm', NULL, 13),
    ('lotr', 'valandil', 'Valandil', 'Elendil', 'm', NULL, 14);
-- Dúnedain (4)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('lotr', 'arathorn', 'Arathorn II', 'Dúnedain', 'm', NULL, 15),
    ('lotr', 'gilraen', 'Gilraen', 'Dúnedain', 'f', NULL, 16),
    ('lotr', 'aragorn', 'Aragorn II Elessar', 'Dúnedain', 'm', NULL, 17),
    ('lotr', 'eldarion', 'Eldarion', 'Dúnedain', 'm', NULL, 18);
-- Rohan (7)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('lotr', 'thengel', 'Thengel', 'Rohan', 'm', NULL, 19),
    ('lotr', 'theoden', 'Théoden', 'Rohan', 'm', NULL, 21),
    ('lotr', 'theodwyn', 'Théodwyn', 'Rohan', 'f', NULL, 22),
    ('lotr', 'eomund', 'Éomund', 'Rohan', 'm', NULL, 23),
    ('lotr', 'theodred', 'Théodred', 'Rohan', 'm', NULL, 24),
    ('lotr', 'eomer', 'Éomer', 'Rohan', 'm', NULL, 25),
    ('lotr', 'eowyn', 'Éowyn', 'Rohan', 'f', NULL, 26);
-- Gondor (5)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('lotr', 'morwen', 'Morwen of Lossarnach', 'Gondor', 'f', NULL, 20),
    ('lotr', 'denethor', 'Denethor II', 'Gondor', 'm', NULL, 27),
    ('lotr', 'boromir', 'Boromir', 'Gondor', 'm', NULL, 29),
    ('lotr', 'faramir', 'Faramir', 'Gondor', 'm', NULL, 30),
    ('lotr', 'elboron', 'Elboron', 'Gondor', 'm', NULL, 31);
-- Dol Amroth (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('lotr', 'finduilas', 'Finduilas', 'Dol Amroth', 'f', NULL, 28);

-- ── Families (13, each followed by its members) ────────────────────────────────────────────────
-- lotr-f1: Eärendil + Elwing → Elrond, Elros Tar-Minyatur
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f1', 'earendil', 'parent', 0),
    ('lotr', 'lotr-f1', 'elwing', 'parent', 1),
    ('lotr', 'lotr-f1', 'elrond', 'child', 2),
    ('lotr', 'lotr-f1', 'elros', 'child', 3);
-- lotr-f2: Celeborn + Galadriel → Celebrían
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f2', 'celeborn', 'parent', 4),
    ('lotr', 'lotr-f2', 'galadriel', 'parent', 5),
    ('lotr', 'lotr-f2', 'celebrian', 'child', 6);
-- lotr-f3: Elrond + Celebrían → Elladan, Elrohir, Arwen Undómiel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f3', 'elrond', 'parent', 7),
    ('lotr', 'lotr-f3', 'celebrian', 'parent', 8),
    ('lotr', 'lotr-f3', 'elladan', 'child', 9),
    ('lotr', 'lotr-f3', 'elrohir', 'child', 10),
    ('lotr', 'lotr-f3', 'arwen', 'child', 11);
-- lotr-f4: Elendil → Isildur, Anárion
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f4', 'elendil', 'parent', 12),
    ('lotr', 'lotr-f4', 'isildur', 'child', 13),
    ('lotr', 'lotr-f4', 'anarion', 'child', 14);
-- lotr-f5: Isildur → Elendur, Valandil
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f5', 'isildur', 'parent', 15),
    ('lotr', 'lotr-f5', 'elendur', 'child', 16),
    ('lotr', 'lotr-f5', 'valandil', 'child', 17);
-- lotr-f6: Valandil → Arathorn II
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f6', 'valandil', 'parent', 18),
    ('lotr', 'lotr-f6', 'arathorn', 'child', 19);
-- lotr-f7: Arathorn II + Gilraen → Aragorn II Elessar
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f7', 'arathorn', 'parent', 20),
    ('lotr', 'lotr-f7', 'gilraen', 'parent', 21),
    ('lotr', 'lotr-f7', 'aragorn', 'child', 22);
-- lotr-f8: Aragorn II Elessar + Arwen Undómiel → Eldarion
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f8', 'aragorn', 'parent', 23),
    ('lotr', 'lotr-f8', 'arwen', 'parent', 24),
    ('lotr', 'lotr-f8', 'eldarion', 'child', 25);
-- lotr-f9: Thengel + Morwen of Lossarnach → Théoden, Théodwyn
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f9', 'thengel', 'parent', 26),
    ('lotr', 'lotr-f9', 'morwen', 'parent', 27),
    ('lotr', 'lotr-f9', 'theoden', 'child', 28),
    ('lotr', 'lotr-f9', 'theodwyn', 'child', 29);
-- lotr-f10: Théoden → Théodred
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f10', 'theoden', 'parent', 30),
    ('lotr', 'lotr-f10', 'theodred', 'child', 31);
-- lotr-f11: Éomund + Théodwyn → Éomer, Éowyn
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f11', 'eomund', 'parent', 32),
    ('lotr', 'lotr-f11', 'theodwyn', 'parent', 33),
    ('lotr', 'lotr-f11', 'eomer', 'child', 34),
    ('lotr', 'lotr-f11', 'eowyn', 'child', 35);
-- lotr-f12: Denethor II + Finduilas → Boromir, Faramir
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f12', 'denethor', 'parent', 36),
    ('lotr', 'lotr-f12', 'finduilas', 'parent', 37),
    ('lotr', 'lotr-f12', 'boromir', 'child', 38),
    ('lotr', 'lotr-f12', 'faramir', 'child', 39);
-- lotr-f13: Faramir + Éowyn → Elboron
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('lotr', 'lotr-f13', FALSE, 12);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('lotr', 'lotr-f13', 'faramir', 'parent', 40),
    ('lotr', 'lotr-f13', 'eowyn', 'parent', 41),
    ('lotr', 'lotr-f13', 'elboron', 'child', 42);


-- =================================================================================================
-- SAGA 4 of 17: THE SILMARILLION   [id: silmarillion, category: fiction]
-- Author:  J. R. R. Tolkien, edited by Christopher Tolkien
-- Medium:  Mythopoeic history of Middle-earth (1977, published posthumously)
-- Canon:   The published Silmarillion (not Tolkien's later, conflicting notes)
-- Covers:  House of Finwë (Fëanor, Fingolfin, Finarfin), and the lines of Lúthien and Tuor down
-- to Elrond and Elros: eight generations.
-- Rows:    10 houses, 41 people, 15 families, 56 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'silmarillion';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('silmarillion', 'fiction', 3, 'The Silmarillion', 'The Silmarillion', 'Mythopoeic history of Middle-earth (1977, published posthumously)', 'J. R. R. Tolkien, edited by Christopher Tolkien', 'The published Silmarillion (not Tolkien''s later, conflicting notes)', 'High fantasy', 'House of Finwë (Fëanor, Fingolfin, Finarfin), and the lines of Lúthien and Tuor down to Elrond and Elros: eight generations.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('silmarillion', 0, 'Orodreth follows the published Silmarillion (son of Finarfin), not Tolkien''s later notes.');

-- ── Houses (10) ────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('silmarillion', 'Finwë', '#e8e0c8', 0),
    ('silmarillion', 'Fëanor', '#d9531e', 1),
    ('silmarillion', 'Fingolfin', '#3b6fb6', 2),
    ('silmarillion', 'Finarfin', '#e6cf6a', 3),
    ('silmarillion', 'Vanyar', '#f5f0d0', 4),
    ('silmarillion', 'Teleri', '#7fc4d8', 5),
    ('silmarillion', 'Sindar', '#8fb0c8', 6),
    ('silmarillion', 'Maiar', '#c8a8e8', 7),
    ('silmarillion', 'Edain', '#7a8a5a', 8),
    ('silmarillion', 'Half-elven', '#b9d7f0', 9);

-- ── People (41, grouped by house) ──────────────────────────────────────────────────────────────
-- Finwë (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('silmarillion', 'finwe', 'Finwë', 'Finwë', 'm', NULL, 0),
    ('silmarillion', 'miriel', 'Míriel', 'Finwë', 'f', NULL, 1);
-- Fëanor (10)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('silmarillion', 'feanor', 'Fëanor', 'Fëanor', 'm', NULL, 3),
    ('silmarillion', 'nerdanel', 'Nerdanel', 'Fëanor', 'f', NULL, 4),
    ('silmarillion', 'maedhros', 'Maedhros', 'Fëanor', 'm', NULL, 8),
    ('silmarillion', 'maglor', 'Maglor', 'Fëanor', 'm', NULL, 9),
    ('silmarillion', 'celegorm', 'Celegorm', 'Fëanor', 'm', NULL, 10),
    ('silmarillion', 'caranthir', 'Caranthir', 'Fëanor', 'm', NULL, 11),
    ('silmarillion', 'curufin', 'Curufin', 'Fëanor', 'm', NULL, 12),
    ('silmarillion', 'amrod', 'Amrod', 'Fëanor', 'm', NULL, 13),
    ('silmarillion', 'amras', 'Amras', 'Fëanor', 'm', NULL, 14),
    ('silmarillion', 'celebrimbor', 'Celebrimbor', 'Fëanor', 'm', NULL, 15);
-- Fingolfin (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('silmarillion', 'fingolfin', 'Fingolfin', 'Fingolfin', 'm', NULL, 5),
    ('silmarillion', 'fingon', 'Fingon', 'Fingolfin', 'm', NULL, 16),
    ('silmarillion', 'turgon', 'Turgon', 'Fingolfin', 'm', NULL, 17),
    ('silmarillion', 'aredhel', 'Aredhel', 'Fingolfin', 'f', NULL, 19),
    ('silmarillion', 'maeglin', 'Maeglin', 'Fingolfin', 'm', NULL, 21),
    ('silmarillion', 'idril', 'Idril', 'Fingolfin', 'f', NULL, 22);
-- Finarfin (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('silmarillion', 'finarfin', 'Finarfin', 'Finarfin', 'm', NULL, 6),
    ('silmarillion', 'finrod', 'Finrod Felagund', 'Finarfin', 'm', NULL, 24),
    ('silmarillion', 'orodreth', 'Orodreth', 'Finarfin', 'm', NULL, 25),
    ('silmarillion', 'angrod', 'Angrod', 'Finarfin', 'm', NULL, 26),
    ('silmarillion', 'aegnor', 'Aegnor', 'Finarfin', 'm', NULL, 27),
    ('silmarillion', 'galadriel', 'Galadriel', 'Finarfin', 'f', NULL, 28);
-- Vanyar (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('silmarillion', 'indis', 'Indis', 'Vanyar', 'f', NULL, 2),
    ('silmarillion', 'elenwe', 'Elenwë', 'Vanyar', 'f', NULL, 18);
-- Teleri (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('silmarillion', 'earwen', 'Eärwen', 'Teleri', 'f', NULL, 7);
-- Sindar (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('silmarillion', 'eol', 'Eöl', 'Sindar', 'm', NULL, 20),
    ('silmarillion', 'celeborn', 'Celeborn', 'Sindar', 'm', NULL, 29),
    ('silmarillion', 'celebrian', 'Celebrían', 'Sindar', 'f', NULL, 30),
    ('silmarillion', 'thingol', 'Elu Thingol', 'Sindar', 'm', NULL, 31),
    ('silmarillion', 'luthien', 'Lúthien', 'Sindar', 'f', NULL, 33),
    ('silmarillion', 'nimloth', 'Nimloth', 'Sindar', 'f', NULL, 36);
-- Maiar (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('silmarillion', 'melian', 'Melian', 'Maiar', 'f', NULL, 32);
-- Edain (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('silmarillion', 'tuor', 'Tuor', 'Edain', 'm', NULL, 23),
    ('silmarillion', 'beren', 'Beren', 'Edain', 'm', NULL, 34),
    ('silmarillion', 'elros', 'Elros', 'Edain', 'm', NULL, 40);
-- Half-elven (4)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('silmarillion', 'dior', 'Dior', 'Half-elven', 'm', NULL, 35),
    ('silmarillion', 'elwing', 'Elwing', 'Half-elven', 'f', NULL, 37),
    ('silmarillion', 'earendil', 'Eärendil', 'Half-elven', 'm', NULL, 38),
    ('silmarillion', 'elrond', 'Elrond', 'Half-elven', 'm', NULL, 39);

-- ── Families (15, each followed by its members) ────────────────────────────────────────────────
-- silmarillion-f1: Finwë + Míriel → Fëanor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f1', 'finwe', 'parent', 0),
    ('silmarillion', 'silmarillion-f1', 'miriel', 'parent', 1),
    ('silmarillion', 'silmarillion-f1', 'feanor', 'child', 2);
-- silmarillion-f2: Finwë + Indis → Fingolfin, Finarfin
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f2', 'finwe', 'parent', 3),
    ('silmarillion', 'silmarillion-f2', 'indis', 'parent', 4),
    ('silmarillion', 'silmarillion-f2', 'fingolfin', 'child', 5),
    ('silmarillion', 'silmarillion-f2', 'finarfin', 'child', 6);
-- silmarillion-f3: Fëanor + Nerdanel → Maedhros, Maglor, Celegorm, Caranthir, Curufin, Amrod, Amras
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f3', 'feanor', 'parent', 7),
    ('silmarillion', 'silmarillion-f3', 'nerdanel', 'parent', 8),
    ('silmarillion', 'silmarillion-f3', 'maedhros', 'child', 9),
    ('silmarillion', 'silmarillion-f3', 'maglor', 'child', 10),
    ('silmarillion', 'silmarillion-f3', 'celegorm', 'child', 11),
    ('silmarillion', 'silmarillion-f3', 'caranthir', 'child', 12),
    ('silmarillion', 'silmarillion-f3', 'curufin', 'child', 13),
    ('silmarillion', 'silmarillion-f3', 'amrod', 'child', 14),
    ('silmarillion', 'silmarillion-f3', 'amras', 'child', 15);
-- silmarillion-f4: Curufin → Celebrimbor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f4', 'curufin', 'parent', 16),
    ('silmarillion', 'silmarillion-f4', 'celebrimbor', 'child', 17);
-- silmarillion-f5: Fingolfin → Fingon, Turgon, Aredhel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f5', 'fingolfin', 'parent', 18),
    ('silmarillion', 'silmarillion-f5', 'fingon', 'child', 19),
    ('silmarillion', 'silmarillion-f5', 'turgon', 'child', 20),
    ('silmarillion', 'silmarillion-f5', 'aredhel', 'child', 21);
-- silmarillion-f6: Turgon + Elenwë → Idril
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f6', 'turgon', 'parent', 22),
    ('silmarillion', 'silmarillion-f6', 'elenwe', 'parent', 23),
    ('silmarillion', 'silmarillion-f6', 'idril', 'child', 24);
-- silmarillion-f7: Eöl + Aredhel → Maeglin
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f7', 'eol', 'parent', 25),
    ('silmarillion', 'silmarillion-f7', 'aredhel', 'parent', 26),
    ('silmarillion', 'silmarillion-f7', 'maeglin', 'child', 27);
-- silmarillion-f8: Finarfin + Eärwen → Finrod Felagund, Orodreth, Angrod, Aegnor, Galadriel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f8', 'finarfin', 'parent', 28),
    ('silmarillion', 'silmarillion-f8', 'earwen', 'parent', 29),
    ('silmarillion', 'silmarillion-f8', 'finrod', 'child', 30),
    ('silmarillion', 'silmarillion-f8', 'orodreth', 'child', 31),
    ('silmarillion', 'silmarillion-f8', 'angrod', 'child', 32),
    ('silmarillion', 'silmarillion-f8', 'aegnor', 'child', 33),
    ('silmarillion', 'silmarillion-f8', 'galadriel', 'child', 34);
-- silmarillion-f9: Celeborn + Galadriel → Celebrían
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f9', 'celeborn', 'parent', 35),
    ('silmarillion', 'silmarillion-f9', 'galadriel', 'parent', 36),
    ('silmarillion', 'silmarillion-f9', 'celebrian', 'child', 37);
-- silmarillion-f10: Elu Thingol + Melian → Lúthien
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f10', 'thingol', 'parent', 38),
    ('silmarillion', 'silmarillion-f10', 'melian', 'parent', 39),
    ('silmarillion', 'silmarillion-f10', 'luthien', 'child', 40);
-- silmarillion-f11: Beren + Lúthien → Dior
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f11', 'beren', 'parent', 41),
    ('silmarillion', 'silmarillion-f11', 'luthien', 'parent', 42),
    ('silmarillion', 'silmarillion-f11', 'dior', 'child', 43);
-- silmarillion-f12: Dior + Nimloth → Elwing
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f12', 'dior', 'parent', 44),
    ('silmarillion', 'silmarillion-f12', 'nimloth', 'parent', 45),
    ('silmarillion', 'silmarillion-f12', 'elwing', 'child', 46);
-- silmarillion-f13: Tuor + Idril → Eärendil
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f13', FALSE, 12);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f13', 'tuor', 'parent', 47),
    ('silmarillion', 'silmarillion-f13', 'idril', 'parent', 48),
    ('silmarillion', 'silmarillion-f13', 'earendil', 'child', 49);
-- silmarillion-f14: Eärendil + Elwing → Elrond, Elros
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f14', FALSE, 13);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f14', 'earendil', 'parent', 50),
    ('silmarillion', 'silmarillion-f14', 'elwing', 'parent', 51),
    ('silmarillion', 'silmarillion-f14', 'elrond', 'child', 52),
    ('silmarillion', 'silmarillion-f14', 'elros', 'child', 53);
-- silmarillion-f15: Elrond + Celebrían (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('silmarillion', 'silmarillion-f15', FALSE, 14);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('silmarillion', 'silmarillion-f15', 'elrond', 'parent', 54),
    ('silmarillion', 'silmarillion-f15', 'celebrian', 'parent', 55);


-- =================================================================================================
-- SAGA 5 of 17: DUNE   [id: dune, category: fiction]
-- Author:  Frank Herbert; Dmitri, Abulurd and Anirul from the prequels by Brian Herbert & Kevin
-- J. Anderson
-- Medium:  Novel series (1965–1985); Dune, Dune Messiah, Children of Dune
-- Canon:   Novels
-- Covers:  Houses Atreides, Harkonnen and Corrino, the Fremen, and the Bene Gesserit, through
-- Leto II and Ghanima.
-- Rows:    5 houses, 23 people, 12 families, 35 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'dune';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('dune', 'fiction', 4, 'Dune', 'Dune', 'Novel series (1965–1985); Dune, Dune Messiah, Children of Dune', 'Frank Herbert; Dmitri, Abulurd and Anirul from the prequels by Brian Herbert & Kevin J. Anderson', 'Novels', 'Science fiction', 'Houses Atreides, Harkonnen and Corrino, the Fremen, and the Bene Gesserit, through Leto II and Ghanima.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('dune', 0, 'Jessica is the Baron''s daughter by Mohiam (revealed in the novels), so Paul is Harkonnen by blood.'),
    ('dune', 1, 'Anirul (Shaddam IV''s wife, mother of Irulan and Wensicia) is named in the prequels, not Frank Herbert''s novels.');

-- ── Houses (5) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('dune', 'Atreides', '#2e8b57', 0),
    ('dune', 'Harkonnen', '#8a1c1c', 1),
    ('dune', 'Corrino', '#d4a72c', 2),
    ('dune', 'Bene Gesserit', '#6b4c9a', 3),
    ('dune', 'Fremen', '#c98b4a', 4);

-- ── People (23, grouped by house) ──────────────────────────────────────────────────────────────
-- Atreides (8)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('dune', 'paulus', 'Paulus Atreides', 'Atreides', 'm', NULL, 0),
    ('dune', 'leto', 'Duke Leto Atreides', 'Atreides', 'm', NULL, 1),
    ('dune', 'paul', 'Paul Atreides (Muad''Dib)', 'Atreides', 'm', NULL, 3),
    ('dune', 'alia', 'Alia Atreides', 'Atreides', 'f', NULL, 4),
    ('dune', 'letoFirst', 'Leto (first son)', 'Atreides', 'm', NULL, 8),
    ('dune', 'leto2', 'Leto II', 'Atreides', 'm', NULL, 9),
    ('dune', 'ghanima', 'Ghanima', 'Atreides', 'f', NULL, 10),
    ('dune', 'duncan', 'Duncan Idaho (ghola)', 'Atreides', 'm', NULL, 11);
-- Harkonnen (5)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('dune', 'dmitri', 'Dmitri Harkonnen', 'Harkonnen', 'm', NULL, 12),
    ('dune', 'vladimir', 'Baron Vladimir Harkonnen', 'Harkonnen', 'm', NULL, 13),
    ('dune', 'abulurd', 'Abulurd Rabban', 'Harkonnen', 'm', NULL, 14),
    ('dune', 'rabban', 'Glossu Rabban', 'Harkonnen', 'm', NULL, 15),
    ('dune', 'feyd', 'Feyd-Rautha', 'Harkonnen', 'm', NULL, 16);
-- Corrino (4)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('dune', 'shaddam', 'Shaddam IV', 'Corrino', 'm', NULL, 18),
    ('dune', 'irulan', 'Princess Irulan', 'Corrino', 'f', NULL, 20),
    ('dune', 'wensicia', 'Wensicia', 'Corrino', 'f', NULL, 21),
    ('dune', 'farad', 'Farad''n Corrino', 'Corrino', 'm', NULL, 22);
-- Bene Gesserit (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('dune', 'jessica', 'Lady Jessica', 'Bene Gesserit', 'f', NULL, 2),
    ('dune', 'gaius', 'Gaius Helen Mohiam', 'Bene Gesserit', 'f', NULL, 17),
    ('dune', 'anirul', 'Anirul', 'Bene Gesserit', 'f', NULL, 19);
-- Fremen (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('dune', 'chani', 'Chani', 'Fremen', 'f', NULL, 5),
    ('dune', 'liet', 'Liet-Kynes', 'Fremen', 'm', NULL, 6),
    ('dune', 'faroula', 'Faroula', 'Fremen', 'f', NULL, 7);

-- ── Families (12, each followed by its members) ────────────────────────────────────────────────
-- dune-f1: Paulus Atreides → Duke Leto Atreides
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f1', 'paulus', 'parent', 0),
    ('dune', 'dune-f1', 'leto', 'child', 1);
-- dune-f2: Dmitri Harkonnen → Baron Vladimir Harkonnen, Abulurd Rabban
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f2', 'dmitri', 'parent', 2),
    ('dune', 'dune-f2', 'vladimir', 'child', 3),
    ('dune', 'dune-f2', 'abulurd', 'child', 4);
-- dune-f3: Baron Vladimir Harkonnen + Gaius Helen Mohiam → Lady Jessica
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f3', 'vladimir', 'parent', 5),
    ('dune', 'dune-f3', 'gaius', 'parent', 6),
    ('dune', 'dune-f3', 'jessica', 'child', 7);
-- dune-f4: Abulurd Rabban → Glossu Rabban, Feyd-Rautha
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f4', 'abulurd', 'parent', 8),
    ('dune', 'dune-f4', 'rabban', 'child', 9),
    ('dune', 'dune-f4', 'feyd', 'child', 10);
-- dune-f5: Duke Leto Atreides + Lady Jessica → Paul Atreides (Muad'Dib), Alia Atreides
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f5', 'leto', 'parent', 11),
    ('dune', 'dune-f5', 'jessica', 'parent', 12),
    ('dune', 'dune-f5', 'paul', 'child', 13),
    ('dune', 'dune-f5', 'alia', 'child', 14);
-- dune-f6: Liet-Kynes + Faroula → Chani
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f6', 'liet', 'parent', 15),
    ('dune', 'dune-f6', 'faroula', 'parent', 16),
    ('dune', 'dune-f6', 'chani', 'child', 17);
-- dune-f7: Paul Atreides (Muad'Dib) + Chani → Leto (first son), Leto II, Ghanima
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f7', 'paul', 'parent', 18),
    ('dune', 'dune-f7', 'chani', 'parent', 19),
    ('dune', 'dune-f7', 'letoFirst', 'child', 20),
    ('dune', 'dune-f7', 'leto2', 'child', 21),
    ('dune', 'dune-f7', 'ghanima', 'child', 22);
-- dune-f8: Shaddam IV + Anirul → Princess Irulan, Wensicia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f8', 'shaddam', 'parent', 23),
    ('dune', 'dune-f8', 'anirul', 'parent', 24),
    ('dune', 'dune-f8', 'irulan', 'child', 25),
    ('dune', 'dune-f8', 'wensicia', 'child', 26);
-- dune-f9: Paul Atreides (Muad'Dib) + Princess Irulan (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f9', 'paul', 'parent', 27),
    ('dune', 'dune-f9', 'irulan', 'parent', 28);
-- dune-f10: Wensicia → Farad'n Corrino
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f10', 'wensicia', 'parent', 29),
    ('dune', 'dune-f10', 'farad', 'child', 30);
-- dune-f11: Duncan Idaho (ghola) + Alia Atreides (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f11', 'duncan', 'parent', 31),
    ('dune', 'dune-f11', 'alia', 'parent', 32);
-- dune-f12: Farad'n Corrino + Ghanima (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('dune', 'dune-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('dune', 'dune-f12', 'farad', 'parent', 33),
    ('dune', 'dune-f12', 'ghanima', 'parent', 34);


-- =================================================================================================
-- SAGA 6 of 17: HARRY POTTER   [id: potter, category: fiction]
-- Author:  J. K. Rowling
-- Medium:  Novel series (1997–2007)
-- Canon:   Novels, including the epilogue of Deathly Hallows, plus Rowling's published family
-- details (e.g. Fleamont Potter)
-- Covers:  Potter, Evans/Dursley, Weasley, Black/Tonks/Lupin and Malfoy families, through the
-- epilogue children.
-- Rows:    13 houses, 42 people, 13 families, 51 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'potter';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('potter', 'fiction', 5, 'Harry Potter', 'Harry Potter', 'Novel series (1997–2007)', 'J. K. Rowling', 'Novels, including the epilogue of Deathly Hallows, plus Rowling''s published family details (e.g. Fleamont Potter)', 'Fantasy', 'Potter, Evans/Dursley, Weasley, Black/Tonks/Lupin and Malfoy families, through the epilogue children.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('potter', 0, 'Birth dates (born) are from the Harry Potter Wiki (harrypotter.fandom.com, in English, French, German and Portuguese), Wikipedia and the Harry Potter Lexicon, mostly citing Pottermore; 00 marks an unknown month or day. Some are estimates or bounds there: Dudley''s day, Andromeda and Ted Tonks between 1951 and 1955, Fleur c. 1976–77, Victoire 2000–2002, Druella c. 1926–27, Astoria c. 1982, and Fleamont (on or before 1909), Petunia and Vernon (in or before 1959) recorded at the latest year given. The next generation''s years are worked out from when they start at Hogwarts (the 2017 epilogue, Cursed Child). Euphemia and James Sirius are left undated: no confirmed date was found.');

-- ── Houses (13) ────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('potter', 'Potter', '#b8342f', 0),
    ('potter', 'Evans', '#e58fa8', 1),
    ('potter', 'Dursley', '#9c8f7a', 2),
    ('potter', 'Weasley', '#e07a2e', 3),
    ('potter', 'Prewett', '#d9a441', 4),
    ('potter', 'Delacour', '#a8c8ef', 5),
    ('potter', 'Granger', '#8b5a2b', 6),
    ('potter', 'Black', '#4b4f6b', 7),
    ('potter', 'Tonks', '#d24fa8', 8),
    ('potter', 'Lupin', '#7a8a6a', 9),
    ('potter', 'Malfoy', '#3f9a74', 10),
    ('potter', 'Greengrass', '#a3c96a', 11),
    ('potter', 'Rosier', '#8a8f6a', 12);

-- ── People (42, grouped by house) ──────────────────────────────────────────────────────────────
-- Potter (7)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'fleamont', 'Fleamont Potter', 'Potter', 'm', '1909-00-00', 0),
    ('potter', 'euphemia', 'Euphemia Potter', 'Potter', 'f', NULL, 1),
    ('potter', 'james', 'James Potter', 'Potter', 'm', '1960-03-27', 2),
    ('potter', 'harry', 'Harry Potter', 'Potter', 'm', '1980-07-31', 7),
    ('potter', 'jamesS', 'James Sirius Potter', 'Potter', 'm', NULL, 8),
    ('potter', 'albus', 'Albus Severus Potter', 'Potter', 'm', '2006-00-00', 9),
    ('potter', 'lilyL', 'Lily Luna Potter', 'Potter', 'f', '2008-00-00', 10);
-- Evans (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'lily', 'Lily Evans', 'Evans', 'f', '1960-01-30', 3),
    ('potter', 'petunia', 'Petunia Dursley', 'Evans', 'f', '1959-00-00', 4);
-- Dursley (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'vernon', 'Vernon Dursley', 'Dursley', 'm', '1959-00-00', 5),
    ('potter', 'dudley', 'Dudley Dursley', 'Dursley', 'm', '1980-06-23', 6);
-- Weasley (11)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'arthur', 'Arthur Weasley', 'Weasley', 'm', '1950-02-06', 11),
    ('potter', 'bill', 'Bill Weasley', 'Weasley', 'm', '1970-11-29', 13),
    ('potter', 'charlie', 'Charlie Weasley', 'Weasley', 'm', '1972-12-12', 14),
    ('potter', 'percy', 'Percy Weasley', 'Weasley', 'm', '1976-08-22', 15),
    ('potter', 'fred', 'Fred Weasley', 'Weasley', 'm', '1978-04-01', 16),
    ('potter', 'george', 'George Weasley', 'Weasley', 'm', '1978-04-01', 17),
    ('potter', 'ron', 'Ron Weasley', 'Weasley', 'm', '1980-03-01', 18),
    ('potter', 'ginny', 'Ginny Weasley', 'Weasley', 'f', '1981-08-11', 19),
    ('potter', 'victoire', 'Victoire Weasley', 'Weasley', 'f', '2000-05-02', 21),
    ('potter', 'rose', 'Rose Weasley', 'Weasley', 'f', '2006-00-00', 23),
    ('potter', 'hugo', 'Hugo Weasley', 'Weasley', 'm', '2008-00-00', 24);
-- Prewett (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'molly', 'Molly Weasley', 'Prewett', 'f', '1949-10-30', 12);
-- Delacour (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'fleur', 'Fleur Delacour', 'Delacour', 'f', '1977-00-00', 20);
-- Granger (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'hermione', 'Hermione Granger', 'Granger', 'f', '1979-09-19', 22);
-- Black (8)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'cygnus', 'Cygnus Black', 'Black', 'm', '1929-00-00', 25),
    ('potter', 'bellatrix', 'Bellatrix Lestrange', 'Black', 'f', '1951-00-00', 27),
    ('potter', 'andromeda', 'Andromeda Tonks', 'Black', 'f', '1953-00-00', 28),
    ('potter', 'narcissa', 'Narcissa Malfoy', 'Black', 'f', '1955-00-00', 29),
    ('potter', 'orion', 'Orion Black', 'Black', 'm', '1929-00-00', 34),
    ('potter', 'walburga', 'Walburga Black', 'Black', 'f', '1925-00-00', 35),
    ('potter', 'sirius', 'Sirius Black', 'Black', 'm', '1959-11-03', 36),
    ('potter', 'regulus', 'Regulus Black', 'Black', 'm', '1961-00-00', 37);
-- Tonks (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'ted', 'Ted Tonks', 'Tonks', 'm', '1953-00-00', 30),
    ('potter', 'tonks', 'Nymphadora Tonks', 'Tonks', 'f', '1973-00-00', 31);
-- Lupin (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'remus', 'Remus Lupin', 'Lupin', 'm', '1960-03-10', 32),
    ('potter', 'teddy', 'Teddy Lupin', 'Lupin', 'm', '1998-04-00', 33);
-- Malfoy (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'lucius', 'Lucius Malfoy', 'Malfoy', 'm', '1954-00-00', 38),
    ('potter', 'draco', 'Draco Malfoy', 'Malfoy', 'm', '1980-06-05', 39),
    ('potter', 'scorpius', 'Scorpius Malfoy', 'Malfoy', 'm', '2006-00-00', 41);
-- Greengrass (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'astoria', 'Astoria Greengrass', 'Greengrass', 'f', '1982-00-00', 40);
-- Rosier (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('potter', 'druella', 'Druella Rosier', 'Rosier', 'f', '1926-00-00', 26);

-- ── Families (13, each followed by its members) ────────────────────────────────────────────────
-- potter-f1: Fleamont Potter + Euphemia Potter → James Potter
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f1', 'fleamont', 'parent', 0),
    ('potter', 'potter-f1', 'euphemia', 'parent', 1),
    ('potter', 'potter-f1', 'james', 'child', 2);
-- potter-f2: James Potter + Lily Evans → Harry Potter
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f2', 'james', 'parent', 3),
    ('potter', 'potter-f2', 'lily', 'parent', 4),
    ('potter', 'potter-f2', 'harry', 'child', 5);
-- potter-f3: Vernon Dursley + Petunia Dursley → Dudley Dursley
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f3', 'vernon', 'parent', 6),
    ('potter', 'potter-f3', 'petunia', 'parent', 7),
    ('potter', 'potter-f3', 'dudley', 'child', 8);
-- potter-f4: Harry Potter + Ginny Weasley → James Sirius Potter, Albus Severus Potter, Lily Luna Potter
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f4', 'harry', 'parent', 9),
    ('potter', 'potter-f4', 'ginny', 'parent', 10),
    ('potter', 'potter-f4', 'jamesS', 'child', 11),
    ('potter', 'potter-f4', 'albus', 'child', 12),
    ('potter', 'potter-f4', 'lilyL', 'child', 13);
-- potter-f5: Arthur Weasley + Molly Weasley → Bill Weasley, Charlie Weasley, Percy Weasley, Fred Weasley, George Weasley, Ron Weasley, Ginny Weasley
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f5', 'arthur', 'parent', 14),
    ('potter', 'potter-f5', 'molly', 'parent', 15),
    ('potter', 'potter-f5', 'bill', 'child', 16),
    ('potter', 'potter-f5', 'charlie', 'child', 17),
    ('potter', 'potter-f5', 'percy', 'child', 18),
    ('potter', 'potter-f5', 'fred', 'child', 19),
    ('potter', 'potter-f5', 'george', 'child', 20),
    ('potter', 'potter-f5', 'ron', 'child', 21),
    ('potter', 'potter-f5', 'ginny', 'child', 22);
-- potter-f6: Bill Weasley + Fleur Delacour → Victoire Weasley
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f6', 'bill', 'parent', 23),
    ('potter', 'potter-f6', 'fleur', 'parent', 24),
    ('potter', 'potter-f6', 'victoire', 'child', 25);
-- potter-f7: Ron Weasley + Hermione Granger → Rose Weasley, Hugo Weasley
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f7', 'ron', 'parent', 26),
    ('potter', 'potter-f7', 'hermione', 'parent', 27),
    ('potter', 'potter-f7', 'rose', 'child', 28),
    ('potter', 'potter-f7', 'hugo', 'child', 29);
-- potter-f8: Cygnus Black + Druella Rosier → Bellatrix Lestrange, Andromeda Tonks, Narcissa Malfoy
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f8', 'cygnus', 'parent', 30),
    ('potter', 'potter-f8', 'druella', 'parent', 31),
    ('potter', 'potter-f8', 'bellatrix', 'child', 32),
    ('potter', 'potter-f8', 'andromeda', 'child', 33),
    ('potter', 'potter-f8', 'narcissa', 'child', 34);
-- potter-f9: Orion Black + Walburga Black → Sirius Black, Regulus Black
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f9', 'orion', 'parent', 35),
    ('potter', 'potter-f9', 'walburga', 'parent', 36),
    ('potter', 'potter-f9', 'sirius', 'child', 37),
    ('potter', 'potter-f9', 'regulus', 'child', 38);
-- potter-f10: Ted Tonks + Andromeda Tonks → Nymphadora Tonks
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f10', 'ted', 'parent', 39),
    ('potter', 'potter-f10', 'andromeda', 'parent', 40),
    ('potter', 'potter-f10', 'tonks', 'child', 41);
-- potter-f11: Remus Lupin + Nymphadora Tonks → Teddy Lupin
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f11', 'remus', 'parent', 42),
    ('potter', 'potter-f11', 'tonks', 'parent', 43),
    ('potter', 'potter-f11', 'teddy', 'child', 44);
-- potter-f12: Lucius Malfoy + Narcissa Malfoy → Draco Malfoy
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f12', 'lucius', 'parent', 45),
    ('potter', 'potter-f12', 'narcissa', 'parent', 46),
    ('potter', 'potter-f12', 'draco', 'child', 47);
-- potter-f13: Draco Malfoy + Astoria Greengrass → Scorpius Malfoy
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('potter', 'potter-f13', FALSE, 12);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('potter', 'potter-f13', 'draco', 'parent', 48),
    ('potter', 'potter-f13', 'astoria', 'parent', 49),
    ('potter', 'potter-f13', 'scorpius', 'child', 50);


-- =================================================================================================
-- SAGA 7 of 17: STAR WARS   [id: starwars, category: fiction]
-- Author:  Created by George Lucas; sequel trilogy by J. J. Abrams and Rian Johnson
-- Medium:  Film series, the Skywalker saga (1977–2019), Episodes I–IX
-- Canon:   Films (current Disney canon)
-- Covers:  Skywalker, Lars, Naberrie, Organa and Solo, and the Palpatine line down to Rey.
-- Rows:    8 houses, 19 people, 10 families, 28 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'starwars';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('starwars', 'fiction', 6, 'Star Wars', 'Star Wars', 'Film series, the Skywalker saga (1977–2019), Episodes I–IX', 'Created by George Lucas; sequel trilogy by J. J. Abrams and Rian Johnson', 'Films (current Disney canon)', 'Science fiction (space opera)', 'Skywalker, Lars, Naberrie, Organa and Solo, and the Palpatine line down to Rey.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('starwars', 0, 'Dathan is a strand-cast clone of Palpatine, shown here as his son; add a "clone" kind if that matters.');

-- ── Houses (8) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('starwars', 'Skywalker', '#4f9be8', 0),
    ('starwars', 'Lars', '#c9a46a', 1),
    ('starwars', 'Naberrie', '#d77fb0', 2),
    ('starwars', 'Organa', '#e8e8ee', 3),
    ('starwars', 'Solo', '#8a6a4a', 4),
    ('starwars', 'Palpatine', '#b3202a', 5),
    ('starwars', 'Unknown', '#8a8a96', 6),
    ('starwars', 'Whitesun', '#d8c89a', 7);

-- ── People (19, grouped by house) ──────────────────────────────────────────────────────────────
-- Skywalker (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('starwars', 'shmi', 'Shmi Skywalker', 'Skywalker', 'f', NULL, 0),
    ('starwars', 'anakin', 'Anakin Skywalker', 'Skywalker', 'm', NULL, 4),
    ('starwars', 'luke', 'Luke Skywalker', 'Skywalker', 'm', NULL, 9);
-- Lars (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('starwars', 'cliegg', 'Cliegg Lars', 'Lars', 'm', NULL, 1),
    ('starwars', 'owen', 'Owen Lars', 'Lars', 'm', NULL, 2);
-- Naberrie (4)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('starwars', 'padme', 'Padmé Amidala', 'Naberrie', 'f', NULL, 5),
    ('starwars', 'ruwee', 'Ruwee Naberrie', 'Naberrie', 'm', NULL, 6),
    ('starwars', 'jobal', 'Jobal Naberrie', 'Naberrie', 'f', NULL, 7),
    ('starwars', 'sola', 'Sola Naberrie', 'Naberrie', 'f', NULL, 8);
-- Organa (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('starwars', 'leia', 'Leia Organa', 'Organa', 'f', NULL, 10),
    ('starwars', 'bail', 'Bail Organa', 'Organa', 'm', NULL, 11),
    ('starwars', 'breha', 'Breha Organa', 'Organa', 'f', NULL, 12);
-- Solo (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('starwars', 'han', 'Han Solo', 'Solo', 'm', NULL, 13),
    ('starwars', 'ben', 'Ben Solo (Kylo Ren)', 'Solo', 'm', NULL, 14);
-- Palpatine (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('starwars', 'palpatine', 'Sheev Palpatine', 'Palpatine', 'm', NULL, 15),
    ('starwars', 'dathan', 'Dathan', 'Palpatine', 'm', NULL, 16),
    ('starwars', 'rey', 'Rey', 'Palpatine', 'f', NULL, 18);
-- Unknown (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('starwars', 'miramir', 'Miramir', 'Unknown', 'f', NULL, 17);
-- Whitesun (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('starwars', 'beru', 'Beru Whitesun Lars', 'Whitesun', 'f', NULL, 3);

-- ── Families (10, each followed by its members) ────────────────────────────────────────────────
-- starwars-f1: Shmi Skywalker → Anakin Skywalker
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('starwars', 'starwars-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('starwars', 'starwars-f1', 'shmi', 'parent', 0),
    ('starwars', 'starwars-f1', 'anakin', 'child', 1);
-- starwars-f2: Cliegg Lars → Owen Lars
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('starwars', 'starwars-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('starwars', 'starwars-f2', 'cliegg', 'parent', 2),
    ('starwars', 'starwars-f2', 'owen', 'child', 3);
-- starwars-f3: Cliegg Lars + Shmi Skywalker (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('starwars', 'starwars-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('starwars', 'starwars-f3', 'cliegg', 'parent', 4),
    ('starwars', 'starwars-f3', 'shmi', 'parent', 5);
-- starwars-f4: Owen Lars + Beru Whitesun Lars → Luke Skywalker   [adoptive]
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('starwars', 'starwars-f4', TRUE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('starwars', 'starwars-f4', 'owen', 'parent', 6),
    ('starwars', 'starwars-f4', 'beru', 'parent', 7),
    ('starwars', 'starwars-f4', 'luke', 'child', 8);
-- starwars-f5: Ruwee Naberrie + Jobal Naberrie → Padmé Amidala, Sola Naberrie
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('starwars', 'starwars-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('starwars', 'starwars-f5', 'ruwee', 'parent', 9),
    ('starwars', 'starwars-f5', 'jobal', 'parent', 10),
    ('starwars', 'starwars-f5', 'padme', 'child', 11),
    ('starwars', 'starwars-f5', 'sola', 'child', 12);
-- starwars-f6: Anakin Skywalker + Padmé Amidala → Luke Skywalker, Leia Organa
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('starwars', 'starwars-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('starwars', 'starwars-f6', 'anakin', 'parent', 13),
    ('starwars', 'starwars-f6', 'padme', 'parent', 14),
    ('starwars', 'starwars-f6', 'luke', 'child', 15),
    ('starwars', 'starwars-f6', 'leia', 'child', 16);
-- starwars-f7: Bail Organa + Breha Organa → Leia Organa   [adoptive]
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('starwars', 'starwars-f7', TRUE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('starwars', 'starwars-f7', 'bail', 'parent', 17),
    ('starwars', 'starwars-f7', 'breha', 'parent', 18),
    ('starwars', 'starwars-f7', 'leia', 'child', 19);
-- starwars-f8: Han Solo + Leia Organa → Ben Solo (Kylo Ren)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('starwars', 'starwars-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('starwars', 'starwars-f8', 'han', 'parent', 20),
    ('starwars', 'starwars-f8', 'leia', 'parent', 21),
    ('starwars', 'starwars-f8', 'ben', 'child', 22);
-- starwars-f9: Sheev Palpatine → Dathan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('starwars', 'starwars-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('starwars', 'starwars-f9', 'palpatine', 'parent', 23),
    ('starwars', 'starwars-f9', 'dathan', 'child', 24);
-- starwars-f10: Dathan + Miramir → Rey
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('starwars', 'starwars-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('starwars', 'starwars-f10', 'dathan', 'parent', 25),
    ('starwars', 'starwars-f10', 'miramir', 'parent', 26),
    ('starwars', 'starwars-f10', 'rey', 'child', 27);


-- =================================================================================================
-- SAGA 8 of 17: THE WHEEL OF TIME   [id: wot, category: fiction]
-- Author:  Robert Jordan; final three books completed by Brandon Sanderson
-- Medium:  Novel series (1990–2013), 14 books
-- Canon:   Novels
-- Covers:  Rand al'Thor's Aiel and Andoran royal ancestry, and the Trakand/Damodred
-- half-siblings linked through his mother Tigraine.
-- Rows:    7 houses, 17 people, 11 families, 27 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'wot';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('wot', 'fiction', 7, 'The Wheel of Time', 'The Wheel of Time', 'Novel series (1990–2013), 14 books', 'Robert Jordan; final three books completed by Brandon Sanderson', 'Novels', 'Epic fantasy', 'Rand al''Thor''s Aiel and Andoran royal ancestry, and the Trakand/Damodred half-siblings linked through his mother Tigraine.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('wot', 0, 'Tigraine is both Galad''s mother (by Taringail) and Rand''s (by Janduin), which links the two halves.'),
    ('wot', 1, 'Taringail and Moiraine are cousins, not siblings; Taringail''s parents are not named, so he has a parentless entry.');

-- ── Houses (7) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('wot', 'Mantear', '#d77f3a', 0),
    ('wot', 'Trakand', '#e0b23a', 1),
    ('wot', 'Damodred', '#3f9a4b', 2),
    ('wot', 'Aiel', '#b08a5a', 3),
    ('wot', 'al''Thor', '#5a7fa8', 4),
    ('wot', 'al''Vere', '#8a6ac8', 5),
    ('wot', 'Farshaw', '#c8a8d8', 6);

-- ── People (17, grouped by house) ──────────────────────────────────────────────────────────────
-- Mantear (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('wot', 'mordrellen', 'Mordrellen', 'Mantear', 'f', NULL, 0),
    ('wot', 'tigraine', 'Tigraine Mantear', 'Mantear', 'f', NULL, 1),
    ('wot', 'luc', 'Luc Mantear', 'Mantear', 'm', NULL, 2);
-- Trakand (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('wot', 'morgase', 'Morgase Trakand', 'Trakand', 'f', NULL, 8),
    ('wot', 'elayne', 'Elayne Trakand', 'Trakand', 'f', NULL, 10),
    ('wot', 'gawyn', 'Gawyn Trakand', 'Trakand', 'm', NULL, 11);
-- Damodred (4)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('wot', 'taringail', 'Taringail Damodred', 'Damodred', 'm', NULL, 7),
    ('wot', 'galad', 'Galad Damodred', 'Damodred', 'm', NULL, 9),
    ('wot', 'moiraine', 'Moiraine Damodred', 'Damodred', 'f', NULL, 15),
    ('wot', 'dalresin', 'Dalresin Damodred', 'Damodred', 'm', NULL, 16);
-- Aiel (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('wot', 'janduin', 'Janduin', 'Aiel', 'm', NULL, 3),
    ('wot', 'aviendha', 'Aviendha', 'Aiel', 'f', NULL, 14);
-- al'Thor (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('wot', 'tam', 'Tam al''Thor', 'al''Thor', 'm', NULL, 4),
    ('wot', 'kari', 'Kari al''Thor', 'al''Thor', 'f', NULL, 5),
    ('wot', 'rand', 'Rand al''Thor', 'al''Thor', 'm', NULL, 6);
-- al'Vere (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('wot', 'egwene', 'Egwene al''Vere', 'al''Vere', 'f', NULL, 12);
-- Farshaw (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('wot', 'min', 'Min Farshaw', 'Farshaw', 'f', NULL, 13);

-- ── Families (11, each followed by its members) ────────────────────────────────────────────────
-- wot-f1: Mordrellen → Tigraine Mantear, Luc Mantear
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f1', 'mordrellen', 'parent', 0),
    ('wot', 'wot-f1', 'tigraine', 'child', 1),
    ('wot', 'wot-f1', 'luc', 'child', 2);
-- wot-f2: Dalresin Damodred → Moiraine Damodred
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f2', 'dalresin', 'parent', 3),
    ('wot', 'wot-f2', 'moiraine', 'child', 4);
-- wot-f3: Taringail Damodred + Tigraine Mantear → Galad Damodred
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f3', 'taringail', 'parent', 5),
    ('wot', 'wot-f3', 'tigraine', 'parent', 6),
    ('wot', 'wot-f3', 'galad', 'child', 7);
-- wot-f4: Janduin + Tigraine Mantear → Rand al'Thor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f4', 'janduin', 'parent', 8),
    ('wot', 'wot-f4', 'tigraine', 'parent', 9),
    ('wot', 'wot-f4', 'rand', 'child', 10);
-- wot-f5: Tam al'Thor + Kari al'Thor → Rand al'Thor   [adoptive]
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f5', TRUE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f5', 'tam', 'parent', 11),
    ('wot', 'wot-f5', 'kari', 'parent', 12),
    ('wot', 'wot-f5', 'rand', 'child', 13);
-- wot-f6: Taringail Damodred + Morgase Trakand → Elayne Trakand, Gawyn Trakand
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f6', 'taringail', 'parent', 14),
    ('wot', 'wot-f6', 'morgase', 'parent', 15),
    ('wot', 'wot-f6', 'elayne', 'child', 16),
    ('wot', 'wot-f6', 'gawyn', 'child', 17);
-- wot-f7: Rand al'Thor + Elayne Trakand (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f7', 'rand', 'parent', 18),
    ('wot', 'wot-f7', 'elayne', 'parent', 19);
-- wot-f8: Rand al'Thor + Min Farshaw (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f8', 'rand', 'parent', 20),
    ('wot', 'wot-f8', 'min', 'parent', 21);
-- wot-f9: Rand al'Thor + Aviendha (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f9', 'rand', 'parent', 22),
    ('wot', 'wot-f9', 'aviendha', 'parent', 23);
-- wot-f10: Gawyn Trakand + Egwene al'Vere (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f10', 'gawyn', 'parent', 24),
    ('wot', 'wot-f10', 'egwene', 'parent', 25);
-- wot-f11: (parents unknown) → Taringail Damodred
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('wot', 'wot-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('wot', 'wot-f11', 'taringail', 'child', 26);


-- =================================================================================================
-- SAGA 9 of 17: THE STORMLIGHT ARCHIVE   [id: stormlight, category: fiction]
-- Author:  Brandon Sanderson
-- Medium:  Novel series (2010–), set in the Cosmere
-- Canon:   Novels (up to Wind and Truth)
-- Covers:  House Kholin and its marriages, House Davar (Shallan's family), and Kaladin's family.
-- Rows:    4 houses, 22 people, 9 families, 30 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'stormlight';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('stormlight', 'fiction', 8, 'The Stormlight Archive', 'The Stormlight Archive', 'Novel series (2010–), set in the Cosmere', 'Brandon Sanderson', 'Novels (up to Wind and Truth)', 'Epic fantasy', 'House Kholin and its marriages, House Davar (Shallan''s family), and Kaladin''s family.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('stormlight', 0, 'Unnamed parents: Gavilar & Dalinar, and Evi & Toh, are parentless sibling groups.'),
    ('stormlight', 1, 'Navani marries Gavilar, then after his death Dalinar.'),
    ('stormlight', 2, 'Aesudan''s birth house is not named in the books; she is shown in House Kholin by marriage.');

-- ── Houses (4) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('stormlight', 'Kholin', '#2f5fb0', 0),
    ('stormlight', 'Riran', '#d8c8a8', 1),
    ('stormlight', 'Davar', '#c44a3a', 2),
    ('stormlight', 'Khinar', '#6a9a7a', 3);

-- ── People (22, grouped by house) ──────────────────────────────────────────────────────────────
-- Kholin (9)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('stormlight', 'gavilar', 'Gavilar Kholin', 'Kholin', 'm', NULL, 0),
    ('stormlight', 'navani', 'Navani Kholin', 'Kholin', 'f', NULL, 1),
    ('stormlight', 'dalinar', 'Dalinar Kholin', 'Kholin', 'm', NULL, 2),
    ('stormlight', 'elhokar', 'Elhokar', 'Kholin', 'm', NULL, 5),
    ('stormlight', 'aesudan', 'Aesudan', 'Kholin', 'f', NULL, 6),
    ('stormlight', 'gavinor', 'Gavinor', 'Kholin', 'm', NULL, 7),
    ('stormlight', 'jasnah', 'Jasnah Kholin', 'Kholin', 'f', NULL, 8),
    ('stormlight', 'adolin', 'Adolin Kholin', 'Kholin', 'm', NULL, 9),
    ('stormlight', 'renarin', 'Renarin Kholin', 'Kholin', 'm', NULL, 10);
-- Riran (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('stormlight', 'evi', 'Evi', 'Riran', 'f', NULL, 3),
    ('stormlight', 'toh', 'Toh', 'Riran', 'm', NULL, 4);
-- Davar (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('stormlight', 'shallan', 'Shallan Davar', 'Davar', 'f', NULL, 11),
    ('stormlight', 'lin', 'Lin Davar', 'Davar', 'm', NULL, 12),
    ('stormlight', 'helaran', 'Helaran Davar', 'Davar', 'm', NULL, 13),
    ('stormlight', 'balat', 'Balat Davar', 'Davar', 'm', NULL, 14),
    ('stormlight', 'wikim', 'Wikim Davar', 'Davar', 'm', NULL, 15),
    ('stormlight', 'jushu', 'Jushu Davar', 'Davar', 'm', NULL, 16);
-- Khinar (5)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('stormlight', 'lirin', 'Lirin', 'Khinar', 'm', NULL, 17),
    ('stormlight', 'hesina', 'Hesina', 'Khinar', 'f', NULL, 18),
    ('stormlight', 'kaladin', 'Kaladin', 'Khinar', 'm', NULL, 19),
    ('stormlight', 'tien', 'Tien', 'Khinar', 'm', NULL, 20),
    ('stormlight', 'oroden', 'Oroden', 'Khinar', 'm', NULL, 21);

-- ── Families (9, each followed by its members) ─────────────────────────────────────────────────
-- stormlight-f1: (parents unknown) → Gavilar Kholin, Dalinar Kholin
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('stormlight', 'stormlight-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('stormlight', 'stormlight-f1', 'gavilar', 'child', 0),
    ('stormlight', 'stormlight-f1', 'dalinar', 'child', 1);
-- stormlight-f2: Gavilar Kholin + Navani Kholin → Elhokar, Jasnah Kholin
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('stormlight', 'stormlight-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('stormlight', 'stormlight-f2', 'gavilar', 'parent', 2),
    ('stormlight', 'stormlight-f2', 'navani', 'parent', 3),
    ('stormlight', 'stormlight-f2', 'elhokar', 'child', 4),
    ('stormlight', 'stormlight-f2', 'jasnah', 'child', 5);
-- stormlight-f3: Elhokar + Aesudan → Gavinor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('stormlight', 'stormlight-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('stormlight', 'stormlight-f3', 'elhokar', 'parent', 6),
    ('stormlight', 'stormlight-f3', 'aesudan', 'parent', 7),
    ('stormlight', 'stormlight-f3', 'gavinor', 'child', 8);
-- stormlight-f4: (parents unknown) → Evi, Toh
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('stormlight', 'stormlight-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('stormlight', 'stormlight-f4', 'evi', 'child', 9),
    ('stormlight', 'stormlight-f4', 'toh', 'child', 10);
-- stormlight-f5: Dalinar Kholin + Evi → Adolin Kholin, Renarin Kholin
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('stormlight', 'stormlight-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('stormlight', 'stormlight-f5', 'dalinar', 'parent', 11),
    ('stormlight', 'stormlight-f5', 'evi', 'parent', 12),
    ('stormlight', 'stormlight-f5', 'adolin', 'child', 13),
    ('stormlight', 'stormlight-f5', 'renarin', 'child', 14);
-- stormlight-f6: Dalinar Kholin + Navani Kholin (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('stormlight', 'stormlight-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('stormlight', 'stormlight-f6', 'dalinar', 'parent', 15),
    ('stormlight', 'stormlight-f6', 'navani', 'parent', 16);
-- stormlight-f7: Lin Davar → Helaran Davar, Balat Davar, Wikim Davar, Jushu Davar, Shallan Davar
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('stormlight', 'stormlight-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('stormlight', 'stormlight-f7', 'lin', 'parent', 17),
    ('stormlight', 'stormlight-f7', 'helaran', 'child', 18),
    ('stormlight', 'stormlight-f7', 'balat', 'child', 19),
    ('stormlight', 'stormlight-f7', 'wikim', 'child', 20),
    ('stormlight', 'stormlight-f7', 'jushu', 'child', 21),
    ('stormlight', 'stormlight-f7', 'shallan', 'child', 22);
-- stormlight-f8: Adolin Kholin + Shallan Davar (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('stormlight', 'stormlight-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('stormlight', 'stormlight-f8', 'adolin', 'parent', 23),
    ('stormlight', 'stormlight-f8', 'shallan', 'parent', 24);
-- stormlight-f9: Lirin + Hesina → Kaladin, Tien, Oroden
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('stormlight', 'stormlight-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('stormlight', 'stormlight-f9', 'lirin', 'parent', 25),
    ('stormlight', 'stormlight-f9', 'hesina', 'parent', 26),
    ('stormlight', 'stormlight-f9', 'kaladin', 'child', 27),
    ('stormlight', 'stormlight-f9', 'tien', 'child', 28),
    ('stormlight', 'stormlight-f9', 'oroden', 'child', 29);


-- =================================================================================================
-- SAGA 10 of 17: THE WITCHER   [id: witcher, category: fiction]
-- Author:  Andrzej Sapkowski
-- Medium:  Novel and short-story series (1986–2013), the Witcher saga
-- Canon:   Books (not the games or the Netflix series)
-- Covers:  The royal line of Cintra and the Elder Blood from Lara Dorren to Ciri, and her
-- guardians Geralt and Yennefer.
-- Rows:    10 houses, 18 people, 10 families, 28 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'witcher';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('witcher', 'fiction', 9, 'The Witcher', 'The Witcher', 'Novel and short-story series (1986–2013), the Witcher saga', 'Andrzej Sapkowski', 'Books (not the games or the Netflix series)', 'Fantasy (Slavic-inspired)', 'The royal line of Cintra and the Elder Blood from Lara Dorren to Ciri, and her guardians Geralt and Yennefer.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('witcher', 0, 'Ciri''s names trace the Elder Blood: Cirilla, Fiona, Elen, Riannon.'),
    ('witcher', 1, 'Geralt and Yennefer are Ciri''s guardians by destiny, not adoption; modelled as adoptive parents.');

-- ── Houses (10) ────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('witcher', 'Aen Seidhe', '#9ad8b0', 0),
    ('witcher', 'Lod', '#b0a8d8', 1),
    ('witcher', 'Cintra', '#d4a72c', 2),
    ('witcher', 'Temeria', '#3b6fb6', 3),
    ('witcher', 'Kovir', '#7fa8c8', 4),
    ('witcher', 'Ebbing', '#a87a4a', 5),
    ('witcher', 'Skellige', '#4a8a9a', 6),
    ('witcher', 'Nilfgaard', '#2a2a3a', 7),
    ('witcher', 'Witchers', '#a8a8b0', 8),
    ('witcher', 'Sorceresses', '#6a3a8a', 9);

-- ── People (18, grouped by house) ──────────────────────────────────────────────────────────────
-- Aen Seidhe (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('witcher', 'lara', 'Lara Dorren', 'Aen Seidhe', 'f', NULL, 0);
-- Lod (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('witcher', 'cregennan', 'Cregennan of Lod', 'Lod', 'm', NULL, 1);
-- Cintra (8)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('witcher', 'riannon', 'Riannon', 'Cintra', 'f', NULL, 2),
    ('witcher', 'fiona', 'Fiona', 'Cintra', 'f', NULL, 4),
    ('witcher', 'corbett', 'Corbett', 'Cintra', 'm', NULL, 5),
    ('witcher', 'dagorad', 'Dagorad', 'Cintra', 'm', NULL, 7),
    ('witcher', 'adalia', 'Adalia the Leech', 'Cintra', 'f', NULL, 8),
    ('witcher', 'calanthe', 'Calanthe', 'Cintra', 'f', NULL, 10),
    ('witcher', 'pavetta', 'Pavetta', 'Cintra', 'f', NULL, 12),
    ('witcher', 'ciri', 'Cirilla Fiona Elen Riannon', 'Cintra', 'f', NULL, 15);
-- Temeria (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('witcher', 'goidemar', 'Goidemar', 'Temeria', 'm', NULL, 3);
-- Kovir (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('witcher', 'elen', 'Elen of Kovir', 'Kovir', 'f', NULL, 6);
-- Ebbing (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('witcher', 'roegner', 'Roegner of Ebbing', 'Ebbing', 'm', NULL, 9);
-- Skellige (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('witcher', 'eist', 'Eist Tuirseach', 'Skellige', 'm', NULL, 11);
-- Nilfgaard (2)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('witcher', 'duny', 'Duny (Emhyr var Emreis)', 'Nilfgaard', 'm', NULL, 13),
    ('witcher', 'fergus', 'Fergus var Emreis', 'Nilfgaard', 'm', NULL, 14);
-- Witchers (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('witcher', 'geralt', 'Geralt of Rivia', 'Witchers', 'm', NULL, 16);
-- Sorceresses (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('witcher', 'yennefer', 'Yennefer of Vengerberg', 'Sorceresses', 'f', NULL, 17);

-- ── Families (10, each followed by its members) ────────────────────────────────────────────────
-- witcher-f1: Cregennan of Lod + Lara Dorren → Riannon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('witcher', 'witcher-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('witcher', 'witcher-f1', 'cregennan', 'parent', 0),
    ('witcher', 'witcher-f1', 'lara', 'parent', 1),
    ('witcher', 'witcher-f1', 'riannon', 'child', 2);
-- witcher-f2: Goidemar + Riannon → Fiona
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('witcher', 'witcher-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('witcher', 'witcher-f2', 'goidemar', 'parent', 3),
    ('witcher', 'witcher-f2', 'riannon', 'parent', 4),
    ('witcher', 'witcher-f2', 'fiona', 'child', 5);
-- witcher-f3: Fiona → Corbett
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('witcher', 'witcher-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('witcher', 'witcher-f3', 'fiona', 'parent', 6),
    ('witcher', 'witcher-f3', 'corbett', 'child', 7);
-- witcher-f4: Corbett + Elen of Kovir → Dagorad, Adalia the Leech
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('witcher', 'witcher-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('witcher', 'witcher-f4', 'corbett', 'parent', 8),
    ('witcher', 'witcher-f4', 'elen', 'parent', 9),
    ('witcher', 'witcher-f4', 'dagorad', 'child', 10),
    ('witcher', 'witcher-f4', 'adalia', 'child', 11);
-- witcher-f5: Dagorad + Adalia the Leech → Calanthe
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('witcher', 'witcher-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('witcher', 'witcher-f5', 'dagorad', 'parent', 12),
    ('witcher', 'witcher-f5', 'adalia', 'parent', 13),
    ('witcher', 'witcher-f5', 'calanthe', 'child', 14);
-- witcher-f6: Roegner of Ebbing + Calanthe → Pavetta
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('witcher', 'witcher-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('witcher', 'witcher-f6', 'roegner', 'parent', 15),
    ('witcher', 'witcher-f6', 'calanthe', 'parent', 16),
    ('witcher', 'witcher-f6', 'pavetta', 'child', 17);
-- witcher-f7: Eist Tuirseach + Calanthe (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('witcher', 'witcher-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('witcher', 'witcher-f7', 'eist', 'parent', 18),
    ('witcher', 'witcher-f7', 'calanthe', 'parent', 19);
-- witcher-f8: Fergus var Emreis → Duny (Emhyr var Emreis)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('witcher', 'witcher-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('witcher', 'witcher-f8', 'fergus', 'parent', 20),
    ('witcher', 'witcher-f8', 'duny', 'child', 21);
-- witcher-f9: Duny (Emhyr var Emreis) + Pavetta → Cirilla Fiona Elen Riannon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('witcher', 'witcher-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('witcher', 'witcher-f9', 'duny', 'parent', 22),
    ('witcher', 'witcher-f9', 'pavetta', 'parent', 23),
    ('witcher', 'witcher-f9', 'ciri', 'child', 24);
-- witcher-f10: Geralt of Rivia + Yennefer of Vengerberg → Cirilla Fiona Elen Riannon   [adoptive]
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('witcher', 'witcher-f10', TRUE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('witcher', 'witcher-f10', 'geralt', 'parent', 25),
    ('witcher', 'witcher-f10', 'yennefer', 'parent', 26),
    ('witcher', 'witcher-f10', 'ciri', 'child', 27);


-- =================================================================================================
-- SAGA 11 of 17: ENGLISH ROYAL FAMILY (TUDORS)   [id: english-royal, category: history]
-- Author:  Compiled by Chris Phillips
-- Medium:  GEDCOM genealogy (English+Tudor+Royal+Family.ged)
-- Canon:   Sources cited: The Complete Peerage; Scots Peerage; Mary Boleyn's Carey children  -
-- offspring of King Henry VIII?; The Earlier Tudors 1485-1558; Dictionary of National Biography
-- Covers:  268 people and 175 families, imported from a public GEDCOM sample.
-- Rows:    13 houses, 268 people, 175 families, 459 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'english-royal';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('english-royal', 'history', 10, 'English Royal Family (Tudors)', 'English Royal Family (Tudors)', 'GEDCOM genealogy (English+Tudor+Royal+Family.ged)', 'Compiled by Chris Phillips', 'Sources cited: The Complete Peerage; Scots Peerage; Mary Boleyn''s Carey children  - offspring of King Henry VIII?; The Earlier Tudors 1485-1558; Dictionary of National Biography', 'History', '268 people and 175 families, imported from a public GEDCOM sample.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('english-royal', 0, 'Imported from English+Tudor+Royal+Family.ged (Windows-1252; PAF 5.1.12.0; file dated 30 Aug 2003) by scripts/gedcom-to-saga.mts.'),
    ('english-royal', 1, 'Display names are the person''s name only; a monarch is shown by their regnal name (e.g. King Henry VIII). Titles, title dates and life dates are not imported.'),
    ('english-royal', 2, 'Houses are surnames; only the 12 largest keep their own colour, the rest are grouped as "Other families".');

-- ── Houses (13) ────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('english-royal', 'Stewart', '#c8102e', 0),
    ('english-royal', 'Tudor', '#e0b23a', 1),
    ('english-royal', 'Howard', '#3b6fb6', 2),
    ('english-royal', 'Plantagenet', '#3f9a4b', 3),
    ('english-royal', 'Grey', '#8a5fd0', 4),
    ('english-royal', 'Douglas', '#e07a2e', 5),
    ('english-royal', 'Stafford', '#4aa8c8', 6),
    ('english-royal', 'Seymour', '#d24fa8', 7),
    ('english-royal', 'Neville', '#9aa9b8', 8),
    ('english-royal', 'Valois', '#a87a4a', 9),
    ('english-royal', 'Stuart', '#7fc4ff', 10),
    ('english-royal', 'Stanley', '#b3202a', 11),
    ('english-royal', 'Other families', '#6f6a78', 12);

-- ── People (268, grouped by house) ─────────────────────────────────────────────────────────────
-- Stewart (21)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'james-stewart', 'James Stewart', 'Stewart', 'm', '1507-02-21', 9),
    ('english-royal', 'henry-stewart', 'Henry Stewart', 'Stewart', 'm', NULL, 70),
    ('english-royal', 'andrew-stewart', 'Andrew Stewart', 'Stewart', 'm', NULL, 71),
    ('english-royal', 'janet-stewart', 'Janet Stewart', 'Stewart', 'f', NULL, 75),
    ('english-royal', 'john-stewart', 'John Stewart', 'Stewart', 'm', NULL, 78),
    ('english-royal', 'james-stewart-2', 'James Stewart', 'Stewart', 'm', '1473-03-17', 86),
    ('english-royal', 'arthur-stewart', 'Arthur Stewart', 'Stewart', 'm', '1509-10-20', 165),
    ('english-royal', 'unnamed-daughter-stewart', '(unnamed daughter) Stewart', 'Stewart', 'f', '1508-07-15', 173),
    ('english-royal', 'james-stewart-3', 'James Stewart', 'Stewart', 'm', '1512-04-10', 215),
    ('english-royal', 'unnamed-daughter-stewart-2', '(unnamed daughter) Stewart', 'Stewart', 'f', '1512-00-00', 216),
    ('english-royal', 'alexander-stewart', 'Alexander Stewart', 'Stewart', 'm', '1513-09-09', 217),
    ('english-royal', 'alexander-stewart-2', 'Alexander Stewart', 'Stewart', 'm', '1493-00-00', 227),
    ('english-royal', 'catherine-stewart', 'Catherine Stewart', 'Stewart', 'f', NULL, 228),
    ('english-royal', 'james-stewart-4', 'James Stewart', 'Stewart', 'm', '1499-00-00', 231),
    ('english-royal', 'margaret-stewart', 'Margaret Stewart', 'Stewart', 'f', '1497-00-00', 235),
    ('english-royal', 'isabella-stewart', 'Isabella Stewart', 'Stewart', 'f', NULL, 238),
    ('english-royal', 'james-stewart-5', 'James Stewart', 'Stewart', 'm', NULL, 239),
    ('english-royal', 'janet-stewart-2', 'Janet Stewart', 'Stewart', 'f', NULL, 240),
    ('english-royal', 'james-stewart-6', 'James Stewart', 'Stewart', 'm', '1540-05-22', 248),
    ('english-royal', 'arthur-stewart-2', 'Arthur Stewart', 'Stewart', 'm', '1541-04-00', 249),
    ('english-royal', 'mary-stewart', 'Mary Stewart', 'Stewart', 'f', '1542-12-00', 250);
-- Tudor (12)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'henry-vii', 'Henry VII', 'Tudor', 'm', '1457-01-28', 0),
    ('english-royal', 'edmund-tudor', 'Edmund Tudor', 'Tudor', 'm', '1430-00-00', 2),
    ('english-royal', 'henry-viii', 'Henry VIII', 'Tudor', 'm', '1491-06-28', 13),
    ('english-royal', 'edmund-tudor-2', 'Edmund Tudor', 'Tudor', 'm', '1499-02-00', 26),
    ('english-royal', 'arthur-tudor', 'Arthur Tudor', 'Tudor', 'm', '1486-09-20', 27),
    ('english-royal', 'henry-tudor', 'Henry Tudor', 'Tudor', 'm', '1511-01-01', 31),
    ('english-royal', 'unnamed-son-tudor', '(unnamed son) Tudor', 'Tudor', 'm', '1514-11-00', 32),
    ('english-royal', 'edward-vi', 'Edward VI', 'Tudor', 'm', '1537-10-12', 33),
    ('english-royal', 'mary-tudor', 'Mary Tudor', 'Tudor', 'f', '1495-03-18', 38),
    ('english-royal', 'margaret-tudor', 'Margaret Tudor', 'Tudor', 'f', '1489-11-28', 64),
    ('english-royal', 'elizabeth-i', 'Elizabeth I', 'Tudor', 'f', '1533-09-07', 261),
    ('english-royal', 'mary-i', 'Mary I', 'Tudor', 'f', '1516-02-18', 262);
-- Howard (12)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'catherine-howard', 'Catherine Howard', 'Howard', 'f', '1524-00-00', 18),
    ('english-royal', 'mary-howard', 'Mary Howard', 'Howard', 'f', NULL, 22),
    ('english-royal', 'thomas-howard', 'Thomas Howard', 'Howard', 'm', '1473-00-00', 23),
    ('english-royal', 'elizabeth-howard', 'Elizabeth Howard', 'Howard', 'f', '1480-00-00', 36),
    ('english-royal', 'thomas-howard-2', 'Thomas Howard', 'Howard', 'm', '1443-00-00', 37),
    ('english-royal', 'unnamed-son-howard', '(unnamed son) Howard', 'Howard', 'm', NULL, 125),
    ('english-royal', 'dorothy-howard', 'Dorothy Howard', 'Howard', 'f', NULL, 177),
    ('english-royal', 'edmund-howard', 'Edmund Howard', 'Howard', 'm', NULL, 192),
    ('english-royal', 'frances-howard', 'Frances Howard', 'Howard', 'f', NULL, 196),
    ('english-royal', 'william-howard', 'William Howard', 'Howard', 'm', NULL, 197),
    ('english-royal', 'frances-howard-2', 'Frances Howard', 'Howard', 'f', NULL, 200),
    ('english-royal', 'thomas-howard-3', 'Thomas Howard', 'Howard', 'm', NULL, 202);
-- Plantagenet (10)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'elizabeth-plantagenet', 'Elizabeth Plantagenet', 'Plantagenet', 'f', '1465-02-11', 1),
    ('english-royal', 'edward-iv', 'Edward IV', 'Plantagenet', 'm', '1442-04-28', 83),
    ('english-royal', 'arthur-plantagenet', 'Arthur Plantagenet', 'Plantagenet', 'm', NULL, 85),
    ('english-royal', 'cecily-plantagenet', 'Cecily Plantagenet', 'Plantagenet', 'f', '1469-03-20', 96),
    ('english-royal', 'edward-v', 'Edward V', 'Plantagenet', 'm', '1470-11-00', 102),
    ('english-royal', 'richard-plantagenet', 'Richard Plantagenet', 'Plantagenet', 'm', '1473-08-17', 103),
    ('english-royal', 'george-plantagenet', 'George Plantagenet', 'Plantagenet', 'm', '1477-03-00', 109),
    ('english-royal', 'anne-plantagenet', 'Anne Plantagenet', 'Plantagenet', 'f', '1475-11-02', 123),
    ('english-royal', 'anne-plantagenet-2', 'Anne Plantagenet', 'Plantagenet', 'f', NULL, 134),
    ('english-royal', 'richard-plantagenet-2', 'Richard Plantagenet', 'Plantagenet', 'm', NULL, 135);
-- Grey (10)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'elizabeth-grey', 'Elizabeth Grey', 'Grey', 'f', NULL, 87),
    ('english-royal', 'edward-grey', 'Edward Grey', 'Grey', 'm', NULL, 88),
    ('english-royal', 'john-grey', 'John Grey', 'Grey', 'm', NULL, 104),
    ('english-royal', 'thomas-grey', 'Thomas Grey', 'Grey', 'm', '1455-00-00', 131),
    ('english-royal', 'thomas-grey-2', 'Thomas Grey', 'Grey', 'm', '1477-06-22', 143),
    ('english-royal', 'henry-grey', 'Henry Grey', 'Grey', 'm', '1517-01-17', 149),
    ('english-royal', 'jane-grey', 'Jane Grey', 'Grey', 'f', '1537-10-00', 156),
    ('english-royal', 'henry-grey-2', 'Henry Grey', 'Grey', 'm', NULL, 186),
    ('english-royal', 'catherine-grey', 'Catherine Grey', 'Grey', 'f', '1540-08-00', 188),
    ('english-royal', 'mary-grey', 'Mary Grey', 'Grey', 'f', NULL, 189);
-- Douglas (8)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'archibald-douglas', 'Archibald Douglas', 'Douglas', 'm', '1490-00-00', 55),
    ('english-royal', 'george-douglas', 'George Douglas', 'Douglas', 'm', NULL, 56),
    ('english-royal', 'janet-douglas', 'Janet Douglas', 'Douglas', 'f', NULL, 62),
    ('english-royal', 'james-douglas', 'James Douglas', 'Douglas', 'm', NULL, 63),
    ('english-royal', 'janet-douglas-2', 'Janet Douglas', 'Douglas', 'f', NULL, 67),
    ('english-royal', 'william-douglas', 'William Douglas', 'Douglas', 'm', NULL, 68),
    ('english-royal', 'margaret-douglas', 'Margaret Douglas', 'Douglas', 'f', '1515-10-00', 218),
    ('english-royal', 'james-douglas-2', 'James Douglas', 'Douglas', 'm', NULL, 229);
-- Stafford (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'henry-stafford', 'Henry Stafford', 'Stafford', 'm', NULL, 10),
    ('english-royal', 'humphrey-stafford', 'Humphrey Stafford', 'Stafford', 'm', NULL, 11),
    ('english-royal', 'elizabeth-stafford', 'Elizabeth Stafford', 'Stafford', 'f', '1497-00-00', 24),
    ('english-royal', 'edward-stafford', 'Edward Stafford', 'Stafford', 'm', NULL, 25),
    ('english-royal', 'henry-stafford-2', 'Henry Stafford', 'Stafford', 'm', NULL, 139),
    ('english-royal', 'william-stafford', 'William Stafford', 'Stafford', 'm', NULL, 258);
-- Seymour (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'jane-seymour', 'Jane Seymour', 'Seymour', 'f', '1508-00-00', 17),
    ('english-royal', 'john-seymour', 'John Seymour', 'Seymour', 'm', NULL, 34),
    ('english-royal', 'edward-seymour', 'Edward Seymour', 'Seymour', 'm', '1537-10-12', 191),
    ('english-royal', 'edward-seymour-2', 'Edward Seymour', 'Seymour', 'm', '1500-00-00', 193),
    ('english-royal', 'thomas-seymour', 'Thomas Seymour', 'Seymour', 'm', '1508-00-00', 208),
    ('english-royal', 'william-seymour', 'William Seymour', 'Seymour', 'm', NULL, 225);
-- Neville (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'margaret-neville', 'Margaret Neville', 'Neville', 'f', '1466-00-00', 44),
    ('english-royal', 'john-neville', 'John Neville', 'Neville', 'm', NULL, 45),
    ('english-royal', 'catherine-neville', 'Catherine Neville', 'Neville', 'f', NULL, 138),
    ('english-royal', 'eleanor-neville', 'Eleanor Neville', 'Neville', 'f', NULL, 161),
    ('english-royal', 'richard-neville', 'Richard Neville', 'Neville', 'm', NULL, 162),
    ('english-royal', 'john-neville-2', 'John Neville', 'Neville', 'm', NULL, 213);
-- Valois (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'louis-xii', 'Louis XII', 'Valois', 'm', '1462-06-27', 50),
    ('english-royal', 'henry-ii', 'Henry II', 'Valois', 'm', '1519-03-31', 242),
    ('english-royal', 'henry-of-valois', 'Henry of Valois', 'Valois', 'm', NULL, 243),
    ('english-royal', 'madeleine-of-valois', 'Madeleine of Valois', 'Valois', 'f', '1520-08-00', 244),
    ('english-royal', 'francis-i', 'Francis I', 'Valois', 'm', '1494-09-12', 245),
    ('english-royal', 'francis-ii', 'Francis II', 'Valois', 'm', '1544-01-19', 251);
-- Stuart (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'ludovic-stuart', 'Ludovic Stuart', 'Stuart', 'm', NULL, 205),
    ('english-royal', 'matthew-stuart', 'Matthew Stuart', 'Stuart', 'm', '1516-09-21', 219),
    ('english-royal', 'henry-stuart', 'Henry Stuart', 'Stuart', 'm', '1546-00-00', 220),
    ('english-royal', 'charles-stuart', 'Charles Stuart', 'Stuart', 'm', '1557-00-00', 221),
    ('english-royal', 'arabella-stuart', 'Arabella Stuart', 'Stuart', 'f', '1575-11-10', 224),
    ('english-royal', 'james-stuart', 'James Stuart', 'Stuart', 'm', '1566-06-19', 253);
-- Stanley (5)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'thomas-stanley', 'Thomas Stanley', 'Stanley', 'm', '1435-00-00', 12),
    ('english-royal', 'george-stanley', 'George Stanley', 'Stanley', 'm', '1460-00-00', 166),
    ('english-royal', 'thomas-stanley-2', 'Thomas Stanley', 'Stanley', 'm', '1485-00-00', 170),
    ('english-royal', 'edward-stanley', 'Edward Stanley', 'Stanley', 'm', '1509-05-10', 176),
    ('english-royal', 'henry-stanley', 'Henry Stanley', 'Stanley', 'm', '1531-09-00', 187);
-- Other families (160)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('english-royal', 'margaret-beaufort', 'Margaret Beaufort', 'Other families', 'f', '1443-05-31', 3),
    ('english-royal', 'john-de-la-pole', 'John de la Pole', 'Other families', 'm', NULL, 4),
    ('english-royal', 'john-beaufort', 'John Beaufort', 'Other families', 'm', NULL, 5),
    ('english-royal', 'margaret-beauchamp', 'Margaret Beauchamp', 'Other families', 'f', NULL, 6),
    ('english-royal', 'oliver-st-john', 'Oliver St John', 'Other families', 'm', NULL, 7),
    ('english-royal', 'john-beauchamp', 'John Beauchamp', 'Other families', 'm', NULL, 8),
    ('english-royal', 'catherine-of-aragon', 'Catherine of Aragon', 'Other families', 'f', '1485-12-05', 14),
    ('english-royal', 'anne-boleyn', 'Anne Boleyn', 'Other families', 'f', '1501-00-00', 15),
    ('english-royal', 'anne-of-cleves', 'Anne of Cleves', 'Other families', 'f', '1515-09-22', 16),
    ('english-royal', 'catherine-parr', 'Catherine Parr', 'Other families', 'f', '1512-00-00', 19),
    ('english-royal', 'elizabeth-blount', 'Elizabeth Blount', 'Other families', 'f', NULL, 20),
    ('english-royal', 'henry-fitzroy', 'Henry Fitzroy', 'Other families', 'm', '1519-00-00', 21),
    ('english-royal', 'ferdinand-v', 'Ferdinand V', 'Other families', 'm', '1452-03-10', 28),
    ('english-royal', 'isabella-of-castile', 'Isabella of Castile', 'Other families', 'f', '1451-04-22', 29),
    ('english-royal', 'john-ii', 'John II', 'Other families', 'm', NULL, 30),
    ('english-royal', 'thomas-boleyn', 'Thomas Boleyn', 'Other families', 'm', '1477-00-00', 35),
    ('english-royal', 'charles-brandon', 'Charles Brandon', 'Other families', 'm', '1484-00-00', 39),
    ('english-royal', 'william-brandon', 'William Brandon', 'Other families', 'm', NULL, 40),
    ('english-royal', 'elizabeth-bruyn', 'Elizabeth Bruyn', 'Other families', 'f', NULL, 41),
    ('english-royal', 'henry-bruyn', 'Henry Bruyn', 'Other families', 'm', NULL, 42),
    ('english-royal', 'anne-browne', 'Anne Browne', 'Other families', 'f', NULL, 43),
    ('english-royal', 'isabella-ingaldesthorpe', 'Isabella Ingaldesthorpe', 'Other families', 'f', NULL, 46),
    ('english-royal', 'edmund-ingaldesthorpe', 'Edmund Ingaldesthorpe', 'Other families', 'm', NULL, 47),
    ('english-royal', 'john-mortimer', 'John Mortimer', 'Other families', 'm', NULL, 48),
    ('english-royal', 'anthony-browne', 'Anthony Browne', 'Other families', 'm', NULL, 49),
    ('english-royal', 'catherine-willoughby', 'Catherine Willoughby', 'Other families', 'f', '1520-03-22', 51),
    ('english-royal', 'william-willoughby', 'William Willoughby', 'Other families', 'm', NULL, 52),
    ('english-royal', 'mary-de-salinas', 'Mary de Salinas', 'Other families', 'f', NULL, 53),
    ('english-royal', 'richard-bertie', 'Richard Bertie', 'Other families', 'm', NULL, 54),
    ('english-royal', 'elizabeth-drummond', 'Elizabeth Drummond', 'Other families', 'f', NULL, 57),
    ('english-royal', 'john-drummond', 'John Drummond', 'Other families', 'm', NULL, 58),
    ('english-royal', 'david-fleming', 'David Fleming', 'Other families', 'm', NULL, 59),
    ('english-royal', 'margaret-hepburn', 'Margaret Hepburn', 'Other families', 'f', NULL, 60),
    ('english-royal', 'patrick-hepburn', 'Patrick Hepburn', 'Other families', 'm', NULL, 61),
    ('english-royal', 'margaret-maxwell', 'Margaret Maxwell', 'Other families', 'f', NULL, 65),
    ('english-royal', 'robert-maxwell', 'Robert Maxwell', 'Other families', 'm', NULL, 66),
    ('english-royal', 'william-baillie', 'William Baillie', 'Other families', 'm', NULL, 69),
    ('english-royal', 'margaret-kennedy', 'Margaret Kennedy', 'Other families', 'f', NULL, 72),
    ('english-royal', 'john-kennedy', 'John Kennedy', 'Other families', 'm', NULL, 73),
    ('english-royal', 'unnamed-daughter-leslie', '(unnamed daughter) Leslie', 'Other families', 'f', NULL, 74),
    ('english-royal', 'hugh-kennedy', 'Hugh Kennedy', 'Other families', 'm', NULL, 76),
    ('english-royal', 'alexander-gordon', 'Alexander Gordon', 'Other families', 'm', NULL, 77),
    ('english-royal', 'janet-campbell', 'Janet Campbell', 'Other families', 'f', NULL, 79),
    ('english-royal', 'archibald-campbell', 'Archibald Campbell', 'Other families', 'm', NULL, 80),
    ('english-royal', 'patrick-ruthven', 'Patrick Ruthven', 'Other families', 'm', NULL, 81),
    ('english-royal', 'james-gray', 'James Gray', 'Other families', 'm', NULL, 82),
    ('english-royal', 'elizabeth-wydvill', 'Elizabeth Wydvill', 'Other families', 'f', '1437-00-00', 84),
    ('english-royal', 'elizabeth-talbot', 'Elizabeth Talbot', 'Other families', 'f', NULL, 89),
    ('english-royal', 'edmund-dudley', 'Edmund Dudley', 'Other families', 'm', '1470-00-00', 90),
    ('english-royal', 'honor-grenville', 'Honor Grenville', 'Other families', 'f', NULL, 91),
    ('english-royal', 'john-basset', 'John Basset', 'Other families', 'm', NULL, 92),
    ('english-royal', 'thomas-grenville', 'Thomas Grenville', 'Other families', 'm', NULL, 93),
    ('english-royal', 'isabella-gilbert', 'Isabella Gilbert', 'Other families', 'f', NULL, 94),
    ('english-royal', 'otes-gilbert', 'Otes Gilbert', 'Other families', 'm', NULL, 95),
    ('english-royal', 'john-welles', 'John Welles', 'Other families', 'm', NULL, 97),
    ('english-royal', 'richard-wydvill', 'Richard Wydvill', 'Other families', 'm', NULL, 98),
    ('english-royal', 'elizabeth-welles', 'Elizabeth Welles', 'Other families', 'f', NULL, 99),
    ('english-royal', 'anne-welles', 'Anne Welles', 'Other families', 'f', NULL, 100),
    ('english-royal', 'thomas-kyme', 'Thomas Kyme', 'Other families', 'm', NULL, 101),
    ('english-royal', 'anne-mowbray', 'Anne Mowbray', 'Other families', 'f', '1472-12-10', 105),
    ('english-royal', 'john-mowbray', 'John Mowbray', 'Other families', 'm', NULL, 106),
    ('english-royal', 'elizabeth-talbot-2', 'Elizabeth Talbot', 'Other families', 'f', NULL, 107),
    ('english-royal', 'john-talbot', 'John Talbot', 'Other families', 'm', NULL, 108),
    ('english-royal', 'elizabeth-tylney', 'Elizabeth Tylney', 'Other families', 'f', NULL, 110),
    ('english-royal', 'humphrey-bourchier', 'Humphrey Bourchier', 'Other families', 'm', NULL, 111),
    ('english-royal', 'john-bourchier', 'John Bourchier', 'Other families', 'm', NULL, 112),
    ('english-royal', 'frederick-tylney', 'Frederick Tylney', 'Other families', 'm', NULL, 113),
    ('english-royal', 'elizabeth-cheney', 'Elizabeth Cheney', 'Other families', 'f', NULL, 114),
    ('english-royal', 'lawrence-cheney', 'Lawrence Cheney', 'Other families', 'm', NULL, 115),
    ('english-royal', 'elizabeth-cokayne', 'Elizabeth Cokayne', 'Other families', 'f', NULL, 116),
    ('english-royal', 'john-cokayne', 'John Cokayne', 'Other families', 'm', NULL, 117),
    ('english-royal', 'agnes-tylney', 'Agnes Tylney', 'Other families', 'f', NULL, 118),
    ('english-royal', 'hugh-tylney', 'Hugh Tylney', 'Other families', 'm', NULL, 119),
    ('english-royal', 'philip-tylney', 'Philip Tylney', 'Other families', 'm', NULL, 120),
    ('english-royal', 'unnamed-daughter-tailboys', '(unnamed daughter) Tailboys', 'Other families', 'f', NULL, 121),
    ('english-royal', 'walter-tailboys', 'Walter Tailboys', 'Other families', 'm', NULL, 122),
    ('english-royal', 'ralph-scrope', 'Ralph Scrope', 'Other families', 'm', NULL, 124),
    ('english-royal', 'eleanor-percy', 'Eleanor Percy', 'Other families', 'f', NULL, 126),
    ('english-royal', 'henry-percy', 'Henry Percy', 'Other families', 'm', NULL, 127),
    ('english-royal', 'richard-wydvill-2', 'Richard Wydvill', 'Other families', 'm', NULL, 128),
    ('english-royal', 'jacqueline-de-luxembourg', 'Jacqueline de Luxembourg', 'Other families', 'f', '1415-00-00', 129),
    ('english-royal', 'peter-de-luxembourg', 'Peter de Luxembourg', 'Other families', 'm', NULL, 130),
    ('english-royal', 'anne-holand', 'Anne Holand', 'Other families', 'f', NULL, 132),
    ('english-royal', 'henry-holand', 'Henry Holand', 'Other families', 'm', NULL, 133),
    ('english-royal', 'cecily-bonville', 'Cecily Bonville', 'Other families', 'f', '1460-06-30', 136),
    ('english-royal', 'william-bonville', 'William Bonville', 'Other families', 'm', NULL, 137),
    ('english-royal', 'henry-brandon', 'Henry Brandon', 'Other families', 'm', '1516-03-11', 140),
    ('english-royal', 'frances-brandon', 'Frances Brandon', 'Other families', 'f', '1517-07-16', 141),
    ('english-royal', 'adrian-stokes', 'Adrian Stokes', 'Other families', 'm', NULL, 142),
    ('english-royal', 'margaret-wotton', 'Margaret Wotton', 'Other families', 'f', NULL, 144),
    ('english-royal', 'william-medley', 'William Medley', 'Other families', 'm', NULL, 145),
    ('english-royal', 'robert-wotton', 'Robert Wotton', 'Other families', 'm', NULL, 146),
    ('english-royal', 'anne-belknap', 'Anne Belknap', 'Other families', 'f', NULL, 147),
    ('english-royal', 'henry-belknap', 'Henry Belknap', 'Other families', 'm', NULL, 148),
    ('english-royal', 'catherine-fitzalan', 'Catherine FitzAlan', 'Other families', 'f', NULL, 150),
    ('english-royal', 'william-fitzalan', 'William FitzAlan', 'Other families', 'm', NULL, 151),
    ('english-royal', 'anne-percy', 'Anne Percy', 'Other families', 'f', NULL, 152),
    ('english-royal', 'eleanor-brandon', 'Eleanor Brandon', 'Other families', 'f', '1519-00-00', 153),
    ('english-royal', 'henry-clifford', 'Henry Clifford', 'Other families', 'm', '1517-00-00', 154),
    ('english-royal', 'margaret-clifford', 'Margaret Clifford', 'Other families', 'f', '1540-00-00', 155),
    ('english-royal', 'anne-dacre', 'Anne Dacre', 'Other families', 'f', NULL, 157),
    ('english-royal', 'william-dacre', 'William Dacre', 'Other families', 'm', NULL, 158),
    ('english-royal', 'elizabeth-talbot-3', 'Elizabeth Talbot', 'Other families', 'f', NULL, 159),
    ('english-royal', 'george-talbot', 'George Talbot', 'Other families', 'm', NULL, 160),
    ('english-royal', 'alice-montagu', 'Alice Montagu', 'Other families', 'f', NULL, 163),
    ('english-royal', 'thomas-montagu', 'Thomas Montagu', 'Other families', 'm', NULL, 164),
    ('english-royal', 'joan-le-strange', 'Joan le Strange', 'Other families', 'f', NULL, 167),
    ('english-royal', 'john-le-strange', 'John le Strange', 'Other families', 'm', NULL, 168),
    ('english-royal', 'jacquette-wydvill', 'Jacquette Wydvill', 'Other families', 'f', NULL, 169),
    ('english-royal', 'anne-hastings', 'Anne Hastings', 'Other families', 'f', NULL, 171),
    ('english-royal', 'edward-hastings', 'Edward Hastings', 'Other families', 'm', NULL, 172),
    ('english-royal', 'mary-hungerford', 'Mary Hungerford', 'Other families', 'f', NULL, 174),
    ('english-royal', 'thomas-hungerford', 'Thomas Hungerford', 'Other families', 'm', NULL, 175),
    ('english-royal', 'margaret-barlow', 'Margaret Barlow', 'Other families', 'f', NULL, 178),
    ('english-royal', 'ellis-barlow', 'Ellis Barlow', 'Other families', 'm', NULL, 179),
    ('english-royal', 'anne-reddish', 'Anne Reddish', 'Other families', 'f', NULL, 180),
    ('english-royal', 'otes-reddish', 'Otes Reddish', 'Other families', 'm', NULL, 181),
    ('english-royal', 'mary-cotton', 'Mary Cotton', 'Other families', 'f', NULL, 182),
    ('english-royal', 'george-cotton', 'George Cotton', 'Other families', 'm', NULL, 183),
    ('english-royal', 'mary-onley', 'Mary Onley', 'Other families', 'f', NULL, 184),
    ('english-royal', 'john-onley', 'John Onley', 'Other families', 'm', NULL, 185),
    ('english-royal', 'thomas-keyes', 'Thomas Keyes', 'Other families', 'm', NULL, 190),
    ('english-royal', 'anne-stanhope', 'Anne Stanhope', 'Other families', 'f', NULL, 194),
    ('english-royal', 'henry-herbert', 'Henry Herbert', 'Other families', 'm', '1538-00-00', 195),
    ('english-royal', 'margaret-gamage', 'Margaret Gamage', 'Other families', 'f', NULL, 198),
    ('english-royal', 'thomas-gamage', 'Thomas Gamage', 'Other families', 'm', NULL, 199),
    ('english-royal', 'henry-pranell', 'Henry Pranell', 'Other families', 'm', NULL, 201),
    ('english-royal', 'mabel-burton', 'Mabel Burton', 'Other families', 'f', NULL, 203),
    ('english-royal', 'nicholas-burton', 'Nicholas Burton', 'Other families', 'm', NULL, 204),
    ('english-royal', 'margery-wentworth', 'Margery Wentworth', 'Other families', 'f', '1478-00-00', 206),
    ('english-royal', 'henry-wentworth', 'Henry Wentworth', 'Other families', 'm', NULL, 207),
    ('english-royal', 'thomas-parr', 'Thomas Parr', 'Other families', 'm', '1478-00-00', 209),
    ('english-royal', 'maud-green', 'Maud Green', 'Other families', 'f', '1492-04-06', 210),
    ('english-royal', 'thomas-green', 'Thomas Green', 'Other families', 'm', NULL, 211),
    ('english-royal', 'edward-burgh', 'Edward Burgh', 'Other families', 'm', NULL, 212),
    ('english-royal', 'gilbert-gray', 'Gilbert Gray', 'Other families', 'm', NULL, 214),
    ('english-royal', 'elizabeth-cavendish', 'Elizabeth Cavendish', 'Other families', 'f', NULL, 222),
    ('english-royal', 'william-cavendish', 'William Cavendish', 'Other families', 'm', NULL, 223),
    ('english-royal', 'margaret-boyd', 'Margaret Boyd', 'Other families', 'f', NULL, 226),
    ('english-royal', 'janet-kennedy', 'Janet Kennedy', 'Other families', 'f', NULL, 230),
    ('english-royal', 'elizabeth-campbell', 'Elizabeth Campbell', 'Other families', 'f', NULL, 232),
    ('english-royal', 'colin-campbell', 'Colin Campbell', 'Other families', 'm', NULL, 233),
    ('english-royal', 'margaret-drummond', 'Margaret Drummond', 'Other families', 'f', NULL, 234),
    ('english-royal', 'john-gordon', 'John Gordon', 'Other families', 'm', NULL, 236),
    ('english-royal', 'john-drummond-2', 'John Drummond', 'Other families', 'm', NULL, 237),
    ('english-royal', 'malcolm-fleming', 'Malcolm Fleming', 'Other families', 'm', NULL, 241),
    ('english-royal', 'mary-of-lorraine', 'Mary of Lorraine', 'Other families', 'f', '1515-11-22', 246),
    ('english-royal', 'louis-of-orleans', 'Louis of Orleans', 'Other families', 'm', NULL, 247),
    ('english-royal', 'catherine-de-medicis', 'Catherine de Medicis', 'Other families', 'f', '1519-04-13', 252),
    ('english-royal', 'james-hepburn', 'James Hepburn', 'Other families', 'm', NULL, 254),
    ('english-royal', 'anne-of-oldenburg', 'Anne of Oldenburg', 'Other families', 'f', '1574-12-12', 255),
    ('english-royal', 'mary-boleyn', 'Mary Boleyn', 'Other families', 'f', '1499-00-00', 256),
    ('english-royal', 'william-carey', 'William Carey', 'Other families', 'm', NULL, 257),
    ('english-royal', 'henry-carey', 'Henry Carey', 'Other families', 'm', '1526-03-04', 259),
    ('english-royal', 'catherine-carey', 'Catherine Carey', 'Other families', 'f', '1524-00-00', 260),
    ('english-royal', 'francis-knollys', 'Francis Knollys', 'Other families', 'm', NULL, 263),
    ('english-royal', 'anne-morgan', 'Anne Morgan', 'Other families', 'f', NULL, 264),
    ('english-royal', 'philip-ii', 'Philip II', 'Other families', 'm', '1527-00-00', 265),
    ('english-royal', 'guilford-dudley', 'Guilford Dudley', 'Other families', 'm', '1535-00-00', 266),
    ('english-royal', 'margaret-kyme', 'Margaret Kyme', 'Other families', 'f', NULL, 267);

-- ── Families (175, each followed by its members) ───────────────────────────────────────────────
-- english-royal-f1: Henry VII + Elizabeth Plantagenet → Arthur Tudor, Margaret Tudor, Henry VIII, Mary Tudor, Edmund Tudor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f1', 'henry-vii', 'parent', 0),
    ('english-royal', 'english-royal-f1', 'elizabeth-plantagenet', 'parent', 1),
    ('english-royal', 'english-royal-f1', 'arthur-tudor', 'child', 2),
    ('english-royal', 'english-royal-f1', 'margaret-tudor', 'child', 3),
    ('english-royal', 'english-royal-f1', 'henry-viii', 'child', 4),
    ('english-royal', 'english-royal-f1', 'mary-tudor', 'child', 5),
    ('english-royal', 'english-royal-f1', 'edmund-tudor-2', 'child', 6);
-- english-royal-f2: Edmund Tudor + Margaret Beaufort → Henry VII
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f2', 'edmund-tudor', 'parent', 7),
    ('english-royal', 'english-royal-f2', 'margaret-beaufort', 'parent', 8),
    ('english-royal', 'english-royal-f2', 'henry-vii', 'child', 9);
-- english-royal-f3: Edward IV + Elizabeth Wydvill → Elizabeth Plantagenet, Cecily Plantagenet, Edward V, Richard Plantagenet, Anne Plantagenet, George Plantagenet
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f3', 'edward-iv', 'parent', 10),
    ('english-royal', 'english-royal-f3', 'elizabeth-wydvill', 'parent', 11),
    ('english-royal', 'english-royal-f3', 'elizabeth-plantagenet', 'child', 12),
    ('english-royal', 'english-royal-f3', 'cecily-plantagenet', 'child', 13),
    ('english-royal', 'english-royal-f3', 'edward-v', 'child', 14),
    ('english-royal', 'english-royal-f3', 'richard-plantagenet', 'child', 15),
    ('english-royal', 'english-royal-f3', 'anne-plantagenet', 'child', 16),
    ('english-royal', 'english-royal-f3', 'george-plantagenet', 'child', 17);
-- english-royal-f4: John de la Pole + Margaret Beaufort (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f4', 'john-de-la-pole', 'parent', 18),
    ('english-royal', 'english-royal-f4', 'margaret-beaufort', 'parent', 19);
-- english-royal-f5: Henry Stafford + Margaret Beaufort (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f5', 'henry-stafford', 'parent', 20),
    ('english-royal', 'english-royal-f5', 'margaret-beaufort', 'parent', 21);
-- english-royal-f6: Thomas Stanley + Margaret Beaufort (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f6', 'thomas-stanley', 'parent', 22),
    ('english-royal', 'english-royal-f6', 'margaret-beaufort', 'parent', 23);
-- english-royal-f7: John Beaufort + Margaret Beauchamp → Margaret Beaufort
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f7', 'john-beaufort', 'parent', 24),
    ('english-royal', 'english-royal-f7', 'margaret-beauchamp', 'parent', 25),
    ('english-royal', 'english-royal-f7', 'margaret-beaufort', 'child', 26);
-- english-royal-f8: Oliver St John + Margaret Beauchamp (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f8', 'oliver-st-john', 'parent', 27),
    ('english-royal', 'english-royal-f8', 'margaret-beauchamp', 'parent', 28);
-- english-royal-f9: John Beauchamp → Margaret Beauchamp
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f9', 'john-beauchamp', 'parent', 29),
    ('english-royal', 'english-royal-f9', 'margaret-beauchamp', 'child', 30);
-- english-royal-f10: Humphrey Stafford → Henry Stafford
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f10', 'humphrey-stafford', 'parent', 31),
    ('english-royal', 'english-royal-f10', 'henry-stafford', 'child', 32);
-- english-royal-f11: Thomas Stanley + Eleanor Neville → George Stanley
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f11', 'thomas-stanley', 'parent', 33),
    ('english-royal', 'english-royal-f11', 'eleanor-neville', 'parent', 34),
    ('english-royal', 'english-royal-f11', 'george-stanley', 'child', 35);
-- english-royal-f12: Henry VIII + Catherine of Aragon → Henry Tudor, (unnamed son) Tudor, Mary I
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f12', 'henry-viii', 'parent', 36),
    ('english-royal', 'english-royal-f12', 'catherine-of-aragon', 'parent', 37),
    ('english-royal', 'english-royal-f12', 'henry-tudor', 'child', 38),
    ('english-royal', 'english-royal-f12', 'unnamed-son-tudor', 'child', 39),
    ('english-royal', 'english-royal-f12', 'mary-i', 'child', 40);
-- english-royal-f13: Henry VIII + Anne Boleyn → Elizabeth I
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f13', FALSE, 12);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f13', 'henry-viii', 'parent', 41),
    ('english-royal', 'english-royal-f13', 'anne-boleyn', 'parent', 42),
    ('english-royal', 'english-royal-f13', 'elizabeth-i', 'child', 43);
-- english-royal-f14: Henry VIII + Jane Seymour → Edward VI
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f14', FALSE, 13);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f14', 'henry-viii', 'parent', 44),
    ('english-royal', 'english-royal-f14', 'jane-seymour', 'parent', 45),
    ('english-royal', 'english-royal-f14', 'edward-vi', 'child', 46);
-- english-royal-f15: Henry VIII + Anne of Cleves (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f15', FALSE, 14);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f15', 'henry-viii', 'parent', 47),
    ('english-royal', 'english-royal-f15', 'anne-of-cleves', 'parent', 48);
-- english-royal-f16: Henry VIII + Catherine Howard (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f16', FALSE, 15);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f16', 'henry-viii', 'parent', 49),
    ('english-royal', 'english-royal-f16', 'catherine-howard', 'parent', 50);
-- english-royal-f17: Henry VIII + Catherine Parr (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f17', FALSE, 16);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f17', 'henry-viii', 'parent', 51),
    ('english-royal', 'english-royal-f17', 'catherine-parr', 'parent', 52);
-- english-royal-f18: Henry VIII + Elizabeth Blount → Henry Fitzroy
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f18', FALSE, 17);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f18', 'henry-viii', 'parent', 53),
    ('english-royal', 'english-royal-f18', 'elizabeth-blount', 'parent', 54),
    ('english-royal', 'english-royal-f18', 'henry-fitzroy', 'child', 55);
-- english-royal-f19: Arthur Tudor + Catherine of Aragon (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f19', FALSE, 18);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f19', 'arthur-tudor', 'parent', 56),
    ('english-royal', 'english-royal-f19', 'catherine-of-aragon', 'parent', 57);
-- english-royal-f20: Ferdinand V + Isabella of Castile → Catherine of Aragon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f20', FALSE, 19);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f20', 'ferdinand-v', 'parent', 58),
    ('english-royal', 'english-royal-f20', 'isabella-of-castile', 'parent', 59),
    ('english-royal', 'english-royal-f20', 'catherine-of-aragon', 'child', 60);
-- english-royal-f21: Thomas Boleyn + Elizabeth Howard → Anne Boleyn, Mary Boleyn
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f21', FALSE, 20);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f21', 'thomas-boleyn', 'parent', 61),
    ('english-royal', 'english-royal-f21', 'elizabeth-howard', 'parent', 62),
    ('english-royal', 'english-royal-f21', 'anne-boleyn', 'child', 63),
    ('english-royal', 'english-royal-f21', 'mary-boleyn', 'child', 64);
-- english-royal-f22: John Seymour + Margery Wentworth → Jane Seymour, Edward Seymour, Thomas Seymour
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f22', FALSE, 21);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f22', 'john-seymour', 'parent', 65),
    ('english-royal', 'english-royal-f22', 'margery-wentworth', 'parent', 66),
    ('english-royal', 'english-royal-f22', 'jane-seymour', 'child', 67),
    ('english-royal', 'english-royal-f22', 'edward-seymour-2', 'child', 68),
    ('english-royal', 'english-royal-f22', 'thomas-seymour', 'child', 69);
-- english-royal-f23: Edmund Howard → Catherine Howard
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f23', FALSE, 22);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f23', 'edmund-howard', 'parent', 70),
    ('english-royal', 'english-royal-f23', 'catherine-howard', 'child', 71);
-- english-royal-f24: Edward Burgh + Catherine Parr (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f24', FALSE, 23);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f24', 'edward-burgh', 'parent', 72),
    ('english-royal', 'english-royal-f24', 'catherine-parr', 'parent', 73);
-- english-royal-f25: John Neville + Catherine Parr (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f25', FALSE, 24);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f25', 'john-neville-2', 'parent', 74),
    ('english-royal', 'english-royal-f25', 'catherine-parr', 'parent', 75);
-- english-royal-f26: Thomas Seymour + Catherine Parr (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f26', FALSE, 25);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f26', 'thomas-seymour', 'parent', 76),
    ('english-royal', 'english-royal-f26', 'catherine-parr', 'parent', 77);
-- english-royal-f27: Thomas Parr + Maud Green → Catherine Parr
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f27', FALSE, 26);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f27', 'thomas-parr', 'parent', 78),
    ('english-royal', 'english-royal-f27', 'maud-green', 'parent', 79),
    ('english-royal', 'english-royal-f27', 'catherine-parr', 'child', 80);
-- english-royal-f28: Henry Fitzroy + Mary Howard (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f28', FALSE, 27);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f28', 'henry-fitzroy', 'parent', 81),
    ('english-royal', 'english-royal-f28', 'mary-howard', 'parent', 82);
-- english-royal-f29: Thomas Howard + Elizabeth Stafford → Mary Howard, Thomas Howard
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f29', FALSE, 28);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f29', 'thomas-howard', 'parent', 83),
    ('english-royal', 'english-royal-f29', 'elizabeth-stafford', 'parent', 84),
    ('english-royal', 'english-royal-f29', 'mary-howard', 'child', 85),
    ('english-royal', 'english-royal-f29', 'thomas-howard-3', 'child', 86);
-- english-royal-f30: Thomas Howard + Anne Plantagenet → (unnamed son) Howard
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f30', FALSE, 29);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f30', 'thomas-howard', 'parent', 87),
    ('english-royal', 'english-royal-f30', 'anne-plantagenet', 'parent', 88),
    ('english-royal', 'english-royal-f30', 'unnamed-son-howard', 'child', 89);
-- english-royal-f31: Thomas Howard + Elizabeth Tylney → Elizabeth Howard, Thomas Howard, Edmund Howard
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f31', FALSE, 30);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f31', 'thomas-howard-2', 'parent', 90),
    ('english-royal', 'english-royal-f31', 'elizabeth-tylney', 'parent', 91),
    ('english-royal', 'english-royal-f31', 'elizabeth-howard', 'child', 92),
    ('english-royal', 'english-royal-f31', 'thomas-howard', 'child', 93),
    ('english-royal', 'english-royal-f31', 'edmund-howard', 'child', 94);
-- english-royal-f32: Edward Stafford + Eleanor Percy → Elizabeth Stafford
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f32', FALSE, 31);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f32', 'edward-stafford', 'parent', 95),
    ('english-royal', 'english-royal-f32', 'eleanor-percy', 'parent', 96),
    ('english-royal', 'english-royal-f32', 'elizabeth-stafford', 'child', 97);
-- english-royal-f33: John II → Isabella of Castile
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f33', FALSE, 32);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f33', 'john-ii', 'parent', 98),
    ('english-royal', 'english-royal-f33', 'isabella-of-castile', 'child', 99);
-- english-royal-f34: Thomas Howard + Agnes Tylney → Dorothy Howard, William Howard
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f34', FALSE, 33);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f34', 'thomas-howard-2', 'parent', 100),
    ('english-royal', 'english-royal-f34', 'agnes-tylney', 'parent', 101),
    ('english-royal', 'english-royal-f34', 'dorothy-howard', 'child', 102),
    ('english-royal', 'english-royal-f34', 'william-howard', 'child', 103);
-- english-royal-f35: Louis XII + Mary Tudor (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f35', FALSE, 34);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f35', 'louis-xii', 'parent', 104),
    ('english-royal', 'english-royal-f35', 'mary-tudor', 'parent', 105);
-- english-royal-f36: Charles Brandon + Mary Tudor → Henry Brandon, Frances Brandon, Eleanor Brandon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f36', FALSE, 35);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f36', 'charles-brandon', 'parent', 106),
    ('english-royal', 'english-royal-f36', 'mary-tudor', 'parent', 107),
    ('english-royal', 'english-royal-f36', 'henry-brandon', 'child', 108),
    ('english-royal', 'english-royal-f36', 'frances-brandon', 'child', 109),
    ('english-royal', 'english-royal-f36', 'eleanor-brandon', 'child', 110);
-- english-royal-f37: Charles Brandon + Anne Browne (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f37', FALSE, 36);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f37', 'charles-brandon', 'parent', 111),
    ('english-royal', 'english-royal-f37', 'anne-browne', 'parent', 112);
-- english-royal-f38: Charles Brandon + Margaret Neville (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f38', FALSE, 37);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f38', 'charles-brandon', 'parent', 113),
    ('english-royal', 'english-royal-f38', 'margaret-neville', 'parent', 114);
-- english-royal-f39: Charles Brandon + Catherine Willoughby (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f39', FALSE, 38);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f39', 'charles-brandon', 'parent', 115),
    ('english-royal', 'english-royal-f39', 'catherine-willoughby', 'parent', 116);
-- english-royal-f40: William Brandon + Elizabeth Bruyn → Charles Brandon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f40', FALSE, 39);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f40', 'william-brandon', 'parent', 117),
    ('english-royal', 'english-royal-f40', 'elizabeth-bruyn', 'parent', 118),
    ('english-royal', 'english-royal-f40', 'charles-brandon', 'child', 119);
-- english-royal-f41: Henry Bruyn → Elizabeth Bruyn
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f41', FALSE, 40);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f41', 'henry-bruyn', 'parent', 120),
    ('english-royal', 'english-royal-f41', 'elizabeth-bruyn', 'child', 121);
-- english-royal-f42: Anthony Browne → Anne Browne
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f42', FALSE, 41);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f42', 'anthony-browne', 'parent', 122),
    ('english-royal', 'english-royal-f42', 'anne-browne', 'child', 123);
-- english-royal-f43: John Mortimer + Margaret Neville (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f43', FALSE, 42);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f43', 'john-mortimer', 'parent', 124),
    ('english-royal', 'english-royal-f43', 'margaret-neville', 'parent', 125);
-- english-royal-f44: John Neville + Isabella Ingaldesthorpe → Margaret Neville
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f44', FALSE, 43);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f44', 'john-neville', 'parent', 126),
    ('english-royal', 'english-royal-f44', 'isabella-ingaldesthorpe', 'parent', 127),
    ('english-royal', 'english-royal-f44', 'margaret-neville', 'child', 128);
-- english-royal-f45: Edmund Ingaldesthorpe → Isabella Ingaldesthorpe
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f45', FALSE, 44);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f45', 'edmund-ingaldesthorpe', 'parent', 129),
    ('english-royal', 'english-royal-f45', 'isabella-ingaldesthorpe', 'child', 130);
-- english-royal-f46: Richard Bertie + Catherine Willoughby (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f46', FALSE, 45);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f46', 'richard-bertie', 'parent', 131),
    ('english-royal', 'english-royal-f46', 'catherine-willoughby', 'parent', 132);
-- english-royal-f47: William Willoughby + Mary de Salinas → Catherine Willoughby
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f47', FALSE, 46);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f47', 'william-willoughby', 'parent', 133),
    ('english-royal', 'english-royal-f47', 'mary-de-salinas', 'parent', 134),
    ('english-royal', 'english-royal-f47', 'catherine-willoughby', 'child', 135);
-- english-royal-f48: Archibald Douglas + Margaret Hepburn (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f48', FALSE, 47);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f48', 'archibald-douglas', 'parent', 136),
    ('english-royal', 'english-royal-f48', 'margaret-hepburn', 'parent', 137);
-- english-royal-f49: Archibald Douglas + Margaret Tudor → Margaret Douglas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f49', FALSE, 48);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f49', 'archibald-douglas', 'parent', 138),
    ('english-royal', 'english-royal-f49', 'margaret-tudor', 'parent', 139),
    ('english-royal', 'english-royal-f49', 'margaret-douglas', 'child', 140);
-- english-royal-f50: Archibald Douglas + Margaret Maxwell (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f50', FALSE, 49);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f50', 'archibald-douglas', 'parent', 141),
    ('english-royal', 'english-royal-f50', 'margaret-maxwell', 'parent', 142);
-- english-royal-f51: George Douglas + Elizabeth Drummond → Archibald Douglas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f51', FALSE, 50);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f51', 'george-douglas', 'parent', 143),
    ('english-royal', 'english-royal-f51', 'elizabeth-drummond', 'parent', 144),
    ('english-royal', 'english-royal-f51', 'archibald-douglas', 'child', 145);
-- english-royal-f52: David Fleming + Elizabeth Drummond (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f52', FALSE, 51);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f52', 'david-fleming', 'parent', 146),
    ('english-royal', 'english-royal-f52', 'elizabeth-drummond', 'parent', 147);
-- english-royal-f53: John Drummond → Elizabeth Drummond
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f53', FALSE, 52);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f53', 'john-drummond', 'parent', 148),
    ('english-royal', 'english-royal-f53', 'elizabeth-drummond', 'child', 149);
-- english-royal-f54: Patrick Hepburn + Janet Douglas → Margaret Hepburn
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f54', FALSE, 53);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f54', 'patrick-hepburn', 'parent', 150),
    ('english-royal', 'english-royal-f54', 'janet-douglas', 'parent', 151),
    ('english-royal', 'english-royal-f54', 'margaret-hepburn', 'child', 152);
-- english-royal-f55: James Douglas → Janet Douglas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f55', FALSE, 54);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f55', 'james-douglas', 'parent', 153),
    ('english-royal', 'english-royal-f55', 'janet-douglas', 'child', 154);
-- english-royal-f56: Henry Stewart + Margaret Tudor (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f56', FALSE, 55);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f56', 'henry-stewart', 'parent', 155),
    ('english-royal', 'english-royal-f56', 'margaret-tudor', 'parent', 156);
-- english-royal-f57: William Baillie + Margaret Maxwell (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f57', FALSE, 56);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f57', 'william-baillie', 'parent', 157),
    ('english-royal', 'english-royal-f57', 'margaret-maxwell', 'parent', 158);
-- english-royal-f58: Robert Maxwell + Janet Douglas → Margaret Maxwell
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f58', FALSE, 57);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f58', 'robert-maxwell', 'parent', 159),
    ('english-royal', 'english-royal-f58', 'janet-douglas-2', 'parent', 160),
    ('english-royal', 'english-royal-f58', 'margaret-maxwell', 'child', 161);
-- english-royal-f59: William Douglas → Janet Douglas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f59', FALSE, 58);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f59', 'william-douglas', 'parent', 162),
    ('english-royal', 'english-royal-f59', 'janet-douglas-2', 'child', 163);
-- english-royal-f60: Henry Stewart + (unnamed daughter) Leslie (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f60', FALSE, 59);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f60', 'henry-stewart', 'parent', 164),
    ('english-royal', 'english-royal-f60', 'unnamed-daughter-leslie', 'parent', 165);
-- english-royal-f61: Henry Stewart + Janet Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f61', FALSE, 60);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f61', 'henry-stewart', 'parent', 166),
    ('english-royal', 'english-royal-f61', 'janet-stewart', 'parent', 167);
-- english-royal-f62: Andrew Stewart + Margaret Kennedy → Henry Stewart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f62', FALSE, 61);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f62', 'andrew-stewart', 'parent', 168),
    ('english-royal', 'english-royal-f62', 'margaret-kennedy', 'parent', 169),
    ('english-royal', 'english-royal-f62', 'henry-stewart', 'child', 170);
-- english-royal-f63: John Kennedy → Margaret Kennedy, Janet Kennedy
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f63', FALSE, 62);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f63', 'john-kennedy', 'parent', 171),
    ('english-royal', 'english-royal-f63', 'margaret-kennedy', 'child', 172),
    ('english-royal', 'english-royal-f63', 'janet-kennedy', 'child', 173);
-- english-royal-f64: Alexander Gordon + Janet Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f64', FALSE, 63);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f64', 'alexander-gordon', 'parent', 174),
    ('english-royal', 'english-royal-f64', 'janet-stewart', 'parent', 175);
-- english-royal-f65: Hugh Kennedy + Janet Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f65', FALSE, 64);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f65', 'hugh-kennedy', 'parent', 176),
    ('english-royal', 'english-royal-f65', 'janet-stewart', 'parent', 177);
-- english-royal-f66: Patrick Ruthven + Janet Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f66', FALSE, 65);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f66', 'patrick-ruthven', 'parent', 178),
    ('english-royal', 'english-royal-f66', 'janet-stewart', 'parent', 179);
-- english-royal-f67: James Gray + Janet Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f67', FALSE, 66);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f67', 'james-gray', 'parent', 180),
    ('english-royal', 'english-royal-f67', 'janet-stewart', 'parent', 181);
-- english-royal-f68: John Stewart + Janet Campbell → Janet Stewart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f68', FALSE, 67);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f68', 'john-stewart', 'parent', 182),
    ('english-royal', 'english-royal-f68', 'janet-campbell', 'parent', 183),
    ('english-royal', 'english-royal-f68', 'janet-stewart', 'child', 184);
-- english-royal-f69: Archibald Campbell → Janet Campbell
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f69', FALSE, 68);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f69', 'archibald-campbell', 'parent', 185),
    ('english-royal', 'english-royal-f69', 'janet-campbell', 'child', 186);
-- english-royal-f70: Edward IV → Arthur Plantagenet
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f70', FALSE, 69);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f70', 'edward-iv', 'parent', 187),
    ('english-royal', 'english-royal-f70', 'arthur-plantagenet', 'child', 188);
-- english-royal-f71: John Grey + Elizabeth Wydvill → Thomas Grey
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f71', FALSE, 70);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f71', 'john-grey', 'parent', 189),
    ('english-royal', 'english-royal-f71', 'elizabeth-wydvill', 'parent', 190),
    ('english-royal', 'english-royal-f71', 'thomas-grey', 'child', 191);
-- english-royal-f72: Richard Wydvill + Jacqueline de Luxembourg → Elizabeth Wydvill, Richard Wydvill, Jacquette Wydvill
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f72', FALSE, 71);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f72', 'richard-wydvill', 'parent', 192),
    ('english-royal', 'english-royal-f72', 'jacqueline-de-luxembourg', 'parent', 193),
    ('english-royal', 'english-royal-f72', 'elizabeth-wydvill', 'child', 194),
    ('english-royal', 'english-royal-f72', 'richard-wydvill-2', 'child', 195),
    ('english-royal', 'english-royal-f72', 'jacquette-wydvill', 'child', 196);
-- english-royal-f73: Arthur Plantagenet + Elizabeth Grey (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f73', FALSE, 72);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f73', 'arthur-plantagenet', 'parent', 197),
    ('english-royal', 'english-royal-f73', 'elizabeth-grey', 'parent', 198);
-- english-royal-f74: Arthur Plantagenet + Honor Grenville (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f74', FALSE, 73);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f74', 'arthur-plantagenet', 'parent', 199),
    ('english-royal', 'english-royal-f74', 'honor-grenville', 'parent', 200);
-- english-royal-f75: Edmund Dudley + Elizabeth Grey (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f75', FALSE, 74);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f75', 'edmund-dudley', 'parent', 201),
    ('english-royal', 'english-royal-f75', 'elizabeth-grey', 'parent', 202);
-- english-royal-f76: Edward Grey + Elizabeth Talbot → Elizabeth Grey
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f76', FALSE, 75);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f76', 'edward-grey', 'parent', 203),
    ('english-royal', 'english-royal-f76', 'elizabeth-talbot', 'parent', 204),
    ('english-royal', 'english-royal-f76', 'elizabeth-grey', 'child', 205);
-- english-royal-f77: John Basset + Honor Grenville (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f77', FALSE, 76);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f77', 'john-basset', 'parent', 206),
    ('english-royal', 'english-royal-f77', 'honor-grenville', 'parent', 207);
-- english-royal-f78: Thomas Grenville + Isabella Gilbert → Honor Grenville
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f78', FALSE, 77);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f78', 'thomas-grenville', 'parent', 208),
    ('english-royal', 'english-royal-f78', 'isabella-gilbert', 'parent', 209),
    ('english-royal', 'english-royal-f78', 'honor-grenville', 'child', 210);
-- english-royal-f79: Otes Gilbert → Isabella Gilbert
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f79', FALSE, 78);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f79', 'otes-gilbert', 'parent', 211),
    ('english-royal', 'english-royal-f79', 'isabella-gilbert', 'child', 212);
-- english-royal-f80: Ralph Scrope + Cecily Plantagenet (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f80', FALSE, 79);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f80', 'ralph-scrope', 'parent', 213),
    ('english-royal', 'english-royal-f80', 'cecily-plantagenet', 'parent', 214);
-- english-royal-f81: John Welles + Cecily Plantagenet → Elizabeth Welles, Anne Welles
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f81', FALSE, 80);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f81', 'john-welles', 'parent', 215),
    ('english-royal', 'english-royal-f81', 'cecily-plantagenet', 'parent', 216),
    ('english-royal', 'english-royal-f81', 'elizabeth-welles', 'child', 217),
    ('english-royal', 'english-royal-f81', 'anne-welles', 'child', 218);
-- english-royal-f82: Thomas Kyme + Cecily Plantagenet → Margaret Kyme
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f82', FALSE, 81);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f82', 'thomas-kyme', 'parent', 219),
    ('english-royal', 'english-royal-f82', 'cecily-plantagenet', 'parent', 220),
    ('english-royal', 'english-royal-f82', 'margaret-kyme', 'child', 221);
-- english-royal-f83: Richard Plantagenet + Anne Mowbray (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f83', FALSE, 82);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f83', 'richard-plantagenet', 'parent', 222),
    ('english-royal', 'english-royal-f83', 'anne-mowbray', 'parent', 223);
-- english-royal-f84: John Mowbray + Elizabeth Talbot → Anne Mowbray
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f84', FALSE, 83);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f84', 'john-mowbray', 'parent', 224),
    ('english-royal', 'english-royal-f84', 'elizabeth-talbot-2', 'parent', 225),
    ('english-royal', 'english-royal-f84', 'anne-mowbray', 'child', 226);
-- english-royal-f85: John Talbot → Elizabeth Talbot
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f85', FALSE, 84);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f85', 'john-talbot', 'parent', 227),
    ('english-royal', 'english-royal-f85', 'elizabeth-talbot-2', 'child', 228);
-- english-royal-f86: Humphrey Bourchier + Elizabeth Tylney → John Bourchier
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f86', FALSE, 85);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f86', 'humphrey-bourchier', 'parent', 229),
    ('english-royal', 'english-royal-f86', 'elizabeth-tylney', 'parent', 230),
    ('english-royal', 'english-royal-f86', 'john-bourchier', 'child', 231);
-- english-royal-f87: Frederick Tylney + Elizabeth Cheney → Elizabeth Tylney
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f87', FALSE, 86);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f87', 'frederick-tylney', 'parent', 232),
    ('english-royal', 'english-royal-f87', 'elizabeth-cheney', 'parent', 233),
    ('english-royal', 'english-royal-f87', 'elizabeth-tylney', 'child', 234);
-- english-royal-f88: Lawrence Cheney + Elizabeth Cokayne → Elizabeth Cheney
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f88', FALSE, 87);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f88', 'lawrence-cheney', 'parent', 235),
    ('english-royal', 'english-royal-f88', 'elizabeth-cokayne', 'parent', 236),
    ('english-royal', 'english-royal-f88', 'elizabeth-cheney', 'child', 237);
-- english-royal-f89: John Cokayne → Elizabeth Cokayne
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f89', FALSE, 88);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f89', 'john-cokayne', 'parent', 238),
    ('english-royal', 'english-royal-f89', 'elizabeth-cokayne', 'child', 239);
-- english-royal-f90: Hugh Tylney + (unnamed daughter) Tailboys → Agnes Tylney, Philip Tylney
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f90', FALSE, 89);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f90', 'hugh-tylney', 'parent', 240),
    ('english-royal', 'english-royal-f90', 'unnamed-daughter-tailboys', 'parent', 241),
    ('english-royal', 'english-royal-f90', 'agnes-tylney', 'child', 242),
    ('english-royal', 'english-royal-f90', 'philip-tylney', 'child', 243);
-- english-royal-f91: Walter Tailboys → (unnamed daughter) Tailboys
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f91', FALSE, 90);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f91', 'walter-tailboys', 'parent', 244),
    ('english-royal', 'english-royal-f91', 'unnamed-daughter-tailboys', 'child', 245);
-- english-royal-f92: Henry Percy → Eleanor Percy, Anne Percy
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f92', FALSE, 91);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f92', 'henry-percy', 'parent', 246),
    ('english-royal', 'english-royal-f92', 'eleanor-percy', 'child', 247),
    ('english-royal', 'english-royal-f92', 'anne-percy', 'child', 248);
-- english-royal-f93: Peter de Luxembourg → Jacqueline de Luxembourg
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f93', FALSE, 92);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f93', 'peter-de-luxembourg', 'parent', 249),
    ('english-royal', 'english-royal-f93', 'jacqueline-de-luxembourg', 'child', 250);
-- english-royal-f94: Thomas Grey + Anne Holand (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f94', FALSE, 93);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f94', 'thomas-grey', 'parent', 251),
    ('english-royal', 'english-royal-f94', 'anne-holand', 'parent', 252);
-- english-royal-f95: Thomas Grey + Cecily Bonville → Thomas Grey
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f95', FALSE, 94);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f95', 'thomas-grey', 'parent', 253),
    ('english-royal', 'english-royal-f95', 'cecily-bonville', 'parent', 254),
    ('english-royal', 'english-royal-f95', 'thomas-grey-2', 'child', 255);
-- english-royal-f96: Henry Holand + Anne Plantagenet → Anne Holand
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f96', FALSE, 95);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f96', 'henry-holand', 'parent', 256),
    ('english-royal', 'english-royal-f96', 'anne-plantagenet-2', 'parent', 257),
    ('english-royal', 'english-royal-f96', 'anne-holand', 'child', 258);
-- english-royal-f97: Richard Plantagenet → Anne Plantagenet
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f97', FALSE, 96);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f97', 'richard-plantagenet-2', 'parent', 259),
    ('english-royal', 'english-royal-f97', 'anne-plantagenet-2', 'child', 260);
-- english-royal-f98: Henry Stafford + Cecily Bonville (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f98', FALSE, 97);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f98', 'henry-stafford-2', 'parent', 261),
    ('english-royal', 'english-royal-f98', 'cecily-bonville', 'parent', 262);
-- english-royal-f99: William Bonville + Catherine Neville → Cecily Bonville
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f99', FALSE, 98);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f99', 'william-bonville', 'parent', 263),
    ('english-royal', 'english-royal-f99', 'catherine-neville', 'parent', 264),
    ('english-royal', 'english-royal-f99', 'cecily-bonville', 'child', 265);
-- english-royal-f100: Henry Grey + Frances Brandon → Jane Grey, Catherine Grey, Mary Grey
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f100', FALSE, 99);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f100', 'henry-grey', 'parent', 266),
    ('english-royal', 'english-royal-f100', 'frances-brandon', 'parent', 267),
    ('english-royal', 'english-royal-f100', 'jane-grey', 'child', 268),
    ('english-royal', 'english-royal-f100', 'catherine-grey', 'child', 269),
    ('english-royal', 'english-royal-f100', 'mary-grey', 'child', 270);
-- english-royal-f101: Adrian Stokes + Frances Brandon (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f101', FALSE, 100);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f101', 'adrian-stokes', 'parent', 271),
    ('english-royal', 'english-royal-f101', 'frances-brandon', 'parent', 272);
-- english-royal-f102: Thomas Grey + Margaret Wotton → Henry Grey
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f102', FALSE, 101);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f102', 'thomas-grey-2', 'parent', 273),
    ('english-royal', 'english-royal-f102', 'margaret-wotton', 'parent', 274),
    ('english-royal', 'english-royal-f102', 'henry-grey', 'child', 275);
-- english-royal-f103: William Medley + Margaret Wotton (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f103', FALSE, 102);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f103', 'william-medley', 'parent', 276),
    ('english-royal', 'english-royal-f103', 'margaret-wotton', 'parent', 277);
-- english-royal-f104: Robert Wotton + Anne Belknap → Margaret Wotton
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f104', FALSE, 103);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f104', 'robert-wotton', 'parent', 278),
    ('english-royal', 'english-royal-f104', 'anne-belknap', 'parent', 279),
    ('english-royal', 'english-royal-f104', 'margaret-wotton', 'child', 280);
-- english-royal-f105: Henry Belknap → Anne Belknap
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f105', FALSE, 104);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f105', 'henry-belknap', 'parent', 281),
    ('english-royal', 'english-royal-f105', 'anne-belknap', 'child', 282);
-- english-royal-f106: Henry Grey + Catherine FitzAlan (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f106', FALSE, 105);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f106', 'henry-grey', 'parent', 283),
    ('english-royal', 'english-royal-f106', 'catherine-fitzalan', 'parent', 284);
-- english-royal-f107: William FitzAlan + Anne Percy → Catherine FitzAlan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f107', FALSE, 106);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f107', 'william-fitzalan', 'parent', 285),
    ('english-royal', 'english-royal-f107', 'anne-percy', 'parent', 286),
    ('english-royal', 'english-royal-f107', 'catherine-fitzalan', 'child', 287);
-- english-royal-f108: Henry Clifford + Eleanor Brandon → Margaret Clifford
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f108', FALSE, 107);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f108', 'henry-clifford', 'parent', 288),
    ('english-royal', 'english-royal-f108', 'eleanor-brandon', 'parent', 289),
    ('english-royal', 'english-royal-f108', 'margaret-clifford', 'child', 290);
-- english-royal-f109: Henry Clifford + Anne Dacre (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f109', FALSE, 108);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f109', 'henry-clifford', 'parent', 291),
    ('english-royal', 'english-royal-f109', 'anne-dacre', 'parent', 292);
-- english-royal-f110: Henry Stanley + Margaret Clifford (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f110', FALSE, 109);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f110', 'henry-stanley', 'parent', 293),
    ('english-royal', 'english-royal-f110', 'margaret-clifford', 'parent', 294);
-- english-royal-f111: William Dacre + Elizabeth Talbot → Anne Dacre
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f111', FALSE, 110);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f111', 'william-dacre', 'parent', 295),
    ('english-royal', 'english-royal-f111', 'elizabeth-talbot-3', 'parent', 296),
    ('english-royal', 'english-royal-f111', 'anne-dacre', 'child', 297);
-- english-royal-f112: George Talbot → Elizabeth Talbot
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f112', FALSE, 111);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f112', 'george-talbot', 'parent', 298),
    ('english-royal', 'english-royal-f112', 'elizabeth-talbot-3', 'child', 299);
-- english-royal-f113: Richard Neville + Alice Montagu → Eleanor Neville
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f113', FALSE, 112);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f113', 'richard-neville', 'parent', 300),
    ('english-royal', 'english-royal-f113', 'alice-montagu', 'parent', 301),
    ('english-royal', 'english-royal-f113', 'eleanor-neville', 'child', 302);
-- english-royal-f114: Thomas Montagu → Alice Montagu
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f114', FALSE, 113);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f114', 'thomas-montagu', 'parent', 303),
    ('english-royal', 'english-royal-f114', 'alice-montagu', 'child', 304);
-- english-royal-f115: George Stanley + Joan le Strange → Thomas Stanley
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f115', FALSE, 114);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f115', 'george-stanley', 'parent', 305),
    ('english-royal', 'english-royal-f115', 'joan-le-strange', 'parent', 306),
    ('english-royal', 'english-royal-f115', 'thomas-stanley-2', 'child', 307);
-- english-royal-f116: John le Strange + Jacquette Wydvill → Joan le Strange
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f116', FALSE, 115);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f116', 'john-le-strange', 'parent', 308),
    ('english-royal', 'english-royal-f116', 'jacquette-wydvill', 'parent', 309),
    ('english-royal', 'english-royal-f116', 'joan-le-strange', 'child', 310);
-- english-royal-f117: Thomas Stanley + Anne Hastings → Edward Stanley
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f117', FALSE, 116);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f117', 'thomas-stanley-2', 'parent', 311),
    ('english-royal', 'english-royal-f117', 'anne-hastings', 'parent', 312),
    ('english-royal', 'english-royal-f117', 'edward-stanley', 'child', 313);
-- english-royal-f118: Edward Hastings + Mary Hungerford → Anne Hastings
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f118', FALSE, 117);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f118', 'edward-hastings', 'parent', 314),
    ('english-royal', 'english-royal-f118', 'mary-hungerford', 'parent', 315),
    ('english-royal', 'english-royal-f118', 'anne-hastings', 'child', 316);
-- english-royal-f119: Thomas Hungerford → Mary Hungerford
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f119', FALSE, 118);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f119', 'thomas-hungerford', 'parent', 317),
    ('english-royal', 'english-royal-f119', 'mary-hungerford', 'child', 318);
-- english-royal-f120: Edward Stanley + Dorothy Howard → Henry Stanley
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f120', FALSE, 119);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f120', 'edward-stanley', 'parent', 319),
    ('english-royal', 'english-royal-f120', 'dorothy-howard', 'parent', 320),
    ('english-royal', 'english-royal-f120', 'henry-stanley', 'child', 321);
-- english-royal-f121: Edward Stanley + Margaret Barlow (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f121', FALSE, 120);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f121', 'edward-stanley', 'parent', 322),
    ('english-royal', 'english-royal-f121', 'margaret-barlow', 'parent', 323);
-- english-royal-f122: Edward Stanley + Mary Cotton (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f122', FALSE, 121);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f122', 'edward-stanley', 'parent', 324),
    ('english-royal', 'english-royal-f122', 'mary-cotton', 'parent', 325);
-- english-royal-f123: Ellis Barlow + Anne Reddish → Margaret Barlow
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f123', FALSE, 122);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f123', 'ellis-barlow', 'parent', 326),
    ('english-royal', 'english-royal-f123', 'anne-reddish', 'parent', 327),
    ('english-royal', 'english-royal-f123', 'margaret-barlow', 'child', 328);
-- english-royal-f124: Otes Reddish → Anne Reddish
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f124', FALSE, 123);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f124', 'otes-reddish', 'parent', 329),
    ('english-royal', 'english-royal-f124', 'anne-reddish', 'child', 330);
-- english-royal-f125: Henry Grey + Mary Cotton (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f125', FALSE, 124);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f125', 'henry-grey-2', 'parent', 331),
    ('english-royal', 'english-royal-f125', 'mary-cotton', 'parent', 332);
-- english-royal-f126: George Cotton + Mary Onley → Mary Cotton
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f126', FALSE, 125);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f126', 'george-cotton', 'parent', 333),
    ('english-royal', 'english-royal-f126', 'mary-onley', 'parent', 334),
    ('english-royal', 'english-royal-f126', 'mary-cotton', 'child', 335);
-- english-royal-f127: John Onley → Mary Onley
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f127', FALSE, 126);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f127', 'john-onley', 'parent', 336),
    ('english-royal', 'english-royal-f127', 'mary-onley', 'child', 337);
-- english-royal-f128: Henry Herbert + Catherine Grey (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f128', FALSE, 127);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f128', 'henry-herbert', 'parent', 338),
    ('english-royal', 'english-royal-f128', 'catherine-grey', 'parent', 339);
-- english-royal-f129: Edward Seymour + Catherine Grey (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f129', FALSE, 128);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f129', 'edward-seymour', 'parent', 340),
    ('english-royal', 'english-royal-f129', 'catherine-grey', 'parent', 341);
-- english-royal-f130: Thomas Keyes + Mary Grey (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f130', FALSE, 129);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f130', 'thomas-keyes', 'parent', 342),
    ('english-royal', 'english-royal-f130', 'mary-grey', 'parent', 343);
-- english-royal-f131: Edward Seymour + Frances Howard (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f131', FALSE, 130);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f131', 'edward-seymour', 'parent', 344),
    ('english-royal', 'english-royal-f131', 'frances-howard', 'parent', 345);
-- english-royal-f132: Edward Seymour + Frances Howard (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f132', FALSE, 131);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f132', 'edward-seymour', 'parent', 346),
    ('english-royal', 'english-royal-f132', 'frances-howard-2', 'parent', 347);
-- english-royal-f133: Edward Seymour + Anne Stanhope → Edward Seymour
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f133', FALSE, 132);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f133', 'edward-seymour-2', 'parent', 348),
    ('english-royal', 'english-royal-f133', 'anne-stanhope', 'parent', 349),
    ('english-royal', 'english-royal-f133', 'edward-seymour', 'child', 350);
-- english-royal-f134: William Howard + Margaret Gamage → Frances Howard
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f134', FALSE, 133);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f134', 'william-howard', 'parent', 351),
    ('english-royal', 'english-royal-f134', 'margaret-gamage', 'parent', 352),
    ('english-royal', 'english-royal-f134', 'frances-howard', 'child', 353);
-- english-royal-f135: Thomas Gamage → Margaret Gamage
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f135', FALSE, 134);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f135', 'thomas-gamage', 'parent', 354),
    ('english-royal', 'english-royal-f135', 'margaret-gamage', 'child', 355);
-- english-royal-f136: Henry Pranell + Frances Howard (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f136', FALSE, 135);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f136', 'henry-pranell', 'parent', 356),
    ('english-royal', 'english-royal-f136', 'frances-howard-2', 'parent', 357);
-- english-royal-f137: Ludovic Stuart + Frances Howard (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f137', FALSE, 136);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f137', 'ludovic-stuart', 'parent', 358),
    ('english-royal', 'english-royal-f137', 'frances-howard-2', 'parent', 359);
-- english-royal-f138: Thomas Howard + Mabel Burton → Frances Howard
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f138', FALSE, 137);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f138', 'thomas-howard-3', 'parent', 360),
    ('english-royal', 'english-royal-f138', 'mabel-burton', 'parent', 361),
    ('english-royal', 'english-royal-f138', 'frances-howard-2', 'child', 362);
-- english-royal-f139: Nicholas Burton → Mabel Burton
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f139', FALSE, 138);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f139', 'nicholas-burton', 'parent', 363),
    ('english-royal', 'english-royal-f139', 'mabel-burton', 'child', 364);
-- english-royal-f140: Henry Wentworth → Margery Wentworth
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f140', FALSE, 139);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f140', 'henry-wentworth', 'parent', 365),
    ('english-royal', 'english-royal-f140', 'margery-wentworth', 'child', 366);
-- english-royal-f141: Thomas Green → Maud Green
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f141', FALSE, 140);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f141', 'thomas-green', 'parent', 367),
    ('english-royal', 'english-royal-f141', 'maud-green', 'child', 368);
-- english-royal-f142: Gilbert Gray → James Gray
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f142', FALSE, 141);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f142', 'gilbert-gray', 'parent', 369),
    ('english-royal', 'english-royal-f142', 'james-gray', 'child', 370);
-- english-royal-f143: James Stewart + Margaret Tudor → James Stewart, (unnamed daughter) Stewart, Arthur Stewart, James Stewart, (unnamed daughter) Stewart, Alexander Stewart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f143', FALSE, 142);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f143', 'james-stewart-2', 'parent', 371),
    ('english-royal', 'english-royal-f143', 'margaret-tudor', 'parent', 372),
    ('english-royal', 'english-royal-f143', 'james-stewart', 'child', 373),
    ('english-royal', 'english-royal-f143', 'unnamed-daughter-stewart', 'child', 374),
    ('english-royal', 'english-royal-f143', 'arthur-stewart', 'child', 375),
    ('english-royal', 'english-royal-f143', 'james-stewart-3', 'child', 376),
    ('english-royal', 'english-royal-f143', 'unnamed-daughter-stewart-2', 'child', 377),
    ('english-royal', 'english-royal-f143', 'alexander-stewart', 'child', 378);
-- english-royal-f144: Matthew Stuart + Margaret Douglas → Henry Stuart, Charles Stuart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f144', FALSE, 143);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f144', 'matthew-stuart', 'parent', 379),
    ('english-royal', 'english-royal-f144', 'margaret-douglas', 'parent', 380),
    ('english-royal', 'english-royal-f144', 'henry-stuart', 'child', 381),
    ('english-royal', 'english-royal-f144', 'charles-stuart', 'child', 382);
-- english-royal-f145: Charles Stuart + Elizabeth Cavendish → Arabella Stuart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f145', FALSE, 144);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f145', 'charles-stuart', 'parent', 383),
    ('english-royal', 'english-royal-f145', 'elizabeth-cavendish', 'parent', 384),
    ('english-royal', 'english-royal-f145', 'arabella-stuart', 'child', 385);
-- english-royal-f146: William Cavendish → Elizabeth Cavendish
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f146', FALSE, 145);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f146', 'william-cavendish', 'parent', 386),
    ('english-royal', 'english-royal-f146', 'elizabeth-cavendish', 'child', 387);
-- english-royal-f147: William Seymour + Arabella Stuart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f147', FALSE, 146);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f147', 'william-seymour', 'parent', 388),
    ('english-royal', 'english-royal-f147', 'arabella-stuart', 'parent', 389);
-- english-royal-f148: James Stewart + Margaret Boyd → Alexander Stewart, Catherine Stewart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f148', FALSE, 147);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f148', 'james-stewart-2', 'parent', 390),
    ('english-royal', 'english-royal-f148', 'margaret-boyd', 'parent', 391),
    ('english-royal', 'english-royal-f148', 'alexander-stewart-2', 'child', 392),
    ('english-royal', 'english-royal-f148', 'catherine-stewart', 'child', 393);
-- english-royal-f149: James Douglas + Catherine Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f149', FALSE, 148);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f149', 'james-douglas-2', 'parent', 394),
    ('english-royal', 'english-royal-f149', 'catherine-stewart', 'parent', 395);
-- english-royal-f150: James Stewart + Janet Kennedy → James Stewart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f150', FALSE, 149);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f150', 'james-stewart-2', 'parent', 396),
    ('english-royal', 'english-royal-f150', 'janet-kennedy', 'parent', 397),
    ('english-royal', 'english-royal-f150', 'james-stewart-4', 'child', 398);
-- english-royal-f151: James Stewart + Elizabeth Campbell (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f151', FALSE, 150);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f151', 'james-stewart-4', 'parent', 399),
    ('english-royal', 'english-royal-f151', 'elizabeth-campbell', 'parent', 400);
-- english-royal-f152: Colin Campbell → Elizabeth Campbell
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f152', FALSE, 151);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f152', 'colin-campbell', 'parent', 401),
    ('english-royal', 'english-royal-f152', 'elizabeth-campbell', 'child', 402);
-- english-royal-f153: James Stewart + Margaret Drummond → Margaret Stewart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f153', FALSE, 152);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f153', 'james-stewart-2', 'parent', 403),
    ('english-royal', 'english-royal-f153', 'margaret-drummond', 'parent', 404),
    ('english-royal', 'english-royal-f153', 'margaret-stewart', 'child', 405);
-- english-royal-f154: John Gordon + Margaret Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f154', FALSE, 153);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f154', 'john-gordon', 'parent', 406),
    ('english-royal', 'english-royal-f154', 'margaret-stewart', 'parent', 407);
-- english-royal-f155: John Drummond + Margaret Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f155', FALSE, 154);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f155', 'john-drummond-2', 'parent', 408),
    ('english-royal', 'english-royal-f155', 'margaret-stewart', 'parent', 409);
-- english-royal-f156: James Stewart + Isabella Stewart → Janet Stewart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f156', FALSE, 155);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f156', 'james-stewart-2', 'parent', 410),
    ('english-royal', 'english-royal-f156', 'isabella-stewart', 'parent', 411),
    ('english-royal', 'english-royal-f156', 'janet-stewart-2', 'child', 412);
-- english-royal-f157: James Stewart → Isabella Stewart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f157', FALSE, 156);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f157', 'james-stewart-5', 'parent', 413),
    ('english-royal', 'english-royal-f157', 'isabella-stewart', 'child', 414);
-- english-royal-f158: Malcolm Fleming + Janet Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f158', FALSE, 157);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f158', 'malcolm-fleming', 'parent', 415),
    ('english-royal', 'english-royal-f158', 'janet-stewart-2', 'parent', 416);
-- english-royal-f159: Henry II + Janet Stewart → Henry of Valois
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f159', FALSE, 158);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f159', 'henry-ii', 'parent', 417),
    ('english-royal', 'english-royal-f159', 'janet-stewart-2', 'parent', 418),
    ('english-royal', 'english-royal-f159', 'henry-of-valois', 'child', 419);
-- english-royal-f160: James Stewart + Madeleine of Valois (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f160', FALSE, 159);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f160', 'james-stewart-3', 'parent', 420),
    ('english-royal', 'english-royal-f160', 'madeleine-of-valois', 'parent', 421);
-- english-royal-f161: Francis I → Madeleine of Valois
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f161', FALSE, 160);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f161', 'francis-i', 'parent', 422),
    ('english-royal', 'english-royal-f161', 'madeleine-of-valois', 'child', 423);
-- english-royal-f162: James Stewart + Mary of Lorraine → James Stewart, Arthur Stewart, Mary Stewart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f162', FALSE, 161);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f162', 'james-stewart-3', 'parent', 424),
    ('english-royal', 'english-royal-f162', 'mary-of-lorraine', 'parent', 425),
    ('english-royal', 'english-royal-f162', 'james-stewart-6', 'child', 426),
    ('english-royal', 'english-royal-f162', 'arthur-stewart-2', 'child', 427),
    ('english-royal', 'english-royal-f162', 'mary-stewart', 'child', 428);
-- english-royal-f163: Louis of Orleans + Mary of Lorraine (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f163', FALSE, 162);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f163', 'louis-of-orleans', 'parent', 429),
    ('english-royal', 'english-royal-f163', 'mary-of-lorraine', 'parent', 430);
-- english-royal-f164: Francis II + Mary Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f164', FALSE, 163);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f164', 'francis-ii', 'parent', 431),
    ('english-royal', 'english-royal-f164', 'mary-stewart', 'parent', 432);
-- english-royal-f165: Henry II + Catherine de Medicis → Francis II
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f165', FALSE, 164);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f165', 'henry-ii', 'parent', 433),
    ('english-royal', 'english-royal-f165', 'catherine-de-medicis', 'parent', 434),
    ('english-royal', 'english-royal-f165', 'francis-ii', 'child', 435);
-- english-royal-f166: Henry Stuart + Mary Stewart → James Stuart
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f166', FALSE, 165);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f166', 'henry-stuart', 'parent', 436),
    ('english-royal', 'english-royal-f166', 'mary-stewart', 'parent', 437),
    ('english-royal', 'english-royal-f166', 'james-stuart', 'child', 438);
-- english-royal-f167: James Hepburn + Mary Stewart (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f167', FALSE, 166);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f167', 'james-hepburn', 'parent', 439),
    ('english-royal', 'english-royal-f167', 'mary-stewart', 'parent', 440);
-- english-royal-f168: James Stuart + Anne of Oldenburg (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f168', FALSE, 167);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f168', 'james-stuart', 'parent', 441),
    ('english-royal', 'english-royal-f168', 'anne-of-oldenburg', 'parent', 442);
-- english-royal-f169: William Carey + Mary Boleyn (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f169', FALSE, 168);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f169', 'william-carey', 'parent', 443),
    ('english-royal', 'english-royal-f169', 'mary-boleyn', 'parent', 444);
-- english-royal-f170: William Stafford + Mary Boleyn (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f170', FALSE, 169);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f170', 'william-stafford', 'parent', 445),
    ('english-royal', 'english-royal-f170', 'mary-boleyn', 'parent', 446);
-- english-royal-f171: Henry VIII + Mary Boleyn → Henry Carey, Catherine Carey
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f171', FALSE, 170);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f171', 'henry-viii', 'parent', 447),
    ('english-royal', 'english-royal-f171', 'mary-boleyn', 'parent', 448),
    ('english-royal', 'english-royal-f171', 'henry-carey', 'child', 449),
    ('english-royal', 'english-royal-f171', 'catherine-carey', 'child', 450);
-- english-royal-f172: Francis Knollys + Catherine Carey (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f172', FALSE, 171);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f172', 'francis-knollys', 'parent', 451),
    ('english-royal', 'english-royal-f172', 'catherine-carey', 'parent', 452);
-- english-royal-f173: Henry Carey + Anne Morgan (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f173', FALSE, 172);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f173', 'henry-carey', 'parent', 453),
    ('english-royal', 'english-royal-f173', 'anne-morgan', 'parent', 454);
-- english-royal-f174: Philip II + Mary I (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f174', FALSE, 173);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f174', 'philip-ii', 'parent', 455),
    ('english-royal', 'english-royal-f174', 'mary-i', 'parent', 456);
-- english-royal-f175: Guilford Dudley + Jane Grey (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('english-royal', 'english-royal-f175', FALSE, 174);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('english-royal', 'english-royal-f175', 'guilford-dudley', 'parent', 457),
    ('english-royal', 'english-royal-f175', 'jane-grey', 'parent', 458);


-- =================================================================================================
-- SAGA 12 of 17: GREEK GODS   [id: greek-gods, category: mythology]
-- Author:  Unknown compiler
-- Medium:  GEDCOM genealogy (Greek+Gods.ged)
-- Canon:   As recorded in the GEDCOM file
-- Covers:  69 people and 45 families, imported from a public GEDCOM sample.
-- Rows:    1 houses, 69 people, 45 families, 126 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'greek-gods';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('greek-gods', 'mythology', 11, 'Greek Gods', 'Greek Gods', 'GEDCOM genealogy (Greek+Gods.ged)', 'Unknown compiler', 'As recorded in the GEDCOM file', 'Mythology', '69 people and 45 families, imported from a public GEDCOM sample.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('greek-gods', 0, 'Imported from Greek+Gods.ged (UTF-8; FTW 10.0; file dated 27 JAN 2004) by scripts/gedcom-to-saga.mts.'),
    ('greek-gods', 1, 'Names are read in mythology mode: the deity''s name is the GEDCOM surname part, and descriptive text in the given-name part (e.g. "queen of the Gods") is dropped.'),
    ('greek-gods', 2, 'Everyone is in one house, "Greek pantheon": the file has no real surnames to group by.');

-- ── Houses (1) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('greek-gods', 'Greek pantheon', '#c8102e', 0);

-- ── People (69, grouped by house) ──────────────────────────────────────────────────────────────
-- Greek pantheon (69)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('greek-gods', 'andromache', 'Andromache', 'Greek pantheon', 'f', NULL, 0),
    ('greek-gods', 'hera', 'Hera', 'Greek pantheon', 'f', NULL, 1),
    ('greek-gods', 'eros', 'Eros', 'Greek pantheon', 'm', NULL, 2),
    ('greek-gods', 'hebe', 'Hebe', 'Greek pantheon', 'f', NULL, 3),
    ('greek-gods', 'ares', 'Ares', 'Greek pantheon', 'm', NULL, 4),
    ('greek-gods', 'adonis', 'Adonis', 'Greek pantheon', 'm', NULL, 5),
    ('greek-gods', 'dionne', 'Dionne', 'Greek pantheon', 'f', NULL, 6),
    ('greek-gods', 'aphrodite', 'Aphrodite', 'Greek pantheon', 'f', NULL, 7),
    ('greek-gods', 'anchises', 'Anchises', 'Greek pantheon', 'm', NULL, 8),
    ('greek-gods', 'aeneas', 'Aeneas', 'Greek pantheon', 'm', NULL, 9),
    ('greek-gods', 'creusa', 'Creusa', 'Greek pantheon', 'f', NULL, 10),
    ('greek-gods', 'silvius-aeneas', 'Silvius Aeneas', 'Greek pantheon', 'm', NULL, 11),
    ('greek-gods', 'numa-pompilius', 'Numa Pompilius', 'Greek pantheon', 'm', NULL, 12),
    ('greek-gods', 'rhea-silvia', 'Rhea Silvia', 'Greek pantheon', 'f', NULL, 13),
    ('greek-gods', 'fetebir', 'Fetebir', 'Greek pantheon', 'm', NULL, 14),
    ('greek-gods', 'lavinia', 'Lavinia', 'Greek pantheon', 'f', NULL, 15),
    ('greek-gods', 'ascanius-iulus', 'Ascanius Iulus', 'Greek pantheon', 'm', NULL, 16),
    ('greek-gods', 'ate', 'Ate', 'Greek pantheon', 'f', NULL, 17),
    ('greek-gods', 'neoptolemus', 'Neoptolemus', 'Greek pantheon', 'm', NULL, 18),
    ('greek-gods', 'persephone', 'Persephone', 'Greek pantheon', 'f', NULL, 19),
    ('greek-gods', 'demeter', 'Demeter', 'Greek pantheon', 'f', NULL, 20),
    ('greek-gods', 'hades', 'Hades', 'Greek pantheon', 'm', NULL, 21),
    ('greek-gods', 'cronus', 'Cronus', 'Greek pantheon', 'm', NULL, 22),
    ('greek-gods', 'rhea', 'Rhea', 'Greek pantheon', 'f', NULL, 23),
    ('greek-gods', 'hephaestus', 'Hephaestus', 'Greek pantheon', 'm', NULL, 24),
    ('greek-gods', 'hercules', 'Hercules', 'Greek pantheon', 'm', NULL, 25),
    ('greek-gods', 'alcmene', 'Alcmene', 'Greek pantheon', 'f', NULL, 26),
    ('greek-gods', 'megara', 'Megara', 'Greek pantheon', 'f', NULL, 27),
    ('greek-gods', 'deianira', 'Deianira', 'Greek pantheon', 'f', NULL, 28),
    ('greek-gods', 'uranus', 'Uranus', 'Greek pantheon', 'm', NULL, 29),
    ('greek-gods', 'gaea', 'Gaea', 'Greek pantheon', 'f', NULL, 30),
    ('greek-gods', 'poseidon', 'Poseidon', 'Greek pantheon', 'm', NULL, 31),
    ('greek-gods', 'amphitrite', 'Amphitrite', 'Greek pantheon', 'f', NULL, 32),
    ('greek-gods', 'triton', 'Triton', 'Greek pantheon', 'm', NULL, 33),
    ('greek-gods', 'medusa', 'Medusa', 'Greek pantheon', 'f', NULL, 34),
    ('greek-gods', 'pegasus', 'Pegasus', 'Greek pantheon', 'm', NULL, 35),
    ('greek-gods', 'orion', 'Orion', 'Greek pantheon', 'm', NULL, 36),
    ('greek-gods', 'polyphemus', 'Polyphemus', 'Greek pantheon', 'm', NULL, 37),
    ('greek-gods', 'hestia', 'Hestia', 'Greek pantheon', 'f', NULL, 38),
    ('greek-gods', 'eileithya', 'Eileithya', 'Greek pantheon', 'f', NULL, 39),
    ('greek-gods', 'achilles', 'Achilles', 'Greek pantheon', 'm', NULL, 40),
    ('greek-gods', 'peleus', 'Peleus', 'Greek pantheon', 'm', NULL, 41),
    ('greek-gods', 'thetis', 'Thetis', 'Greek pantheon', 'f', NULL, 42),
    ('greek-gods', 'neures', 'Neures', 'Greek pantheon', 'm', NULL, 43),
    ('greek-gods', 'pontus', 'Pontus', 'Greek pantheon', 'm', NULL, 44),
    ('greek-gods', 'doris', 'Doris', 'Greek pantheon', 'f', NULL, 45),
    ('greek-gods', 'oceanus', 'Oceanus', 'Greek pantheon', 'm', NULL, 46),
    ('greek-gods', 'chaos', 'Chaos', 'Greek pantheon', 'm', NULL, 47),
    ('greek-gods', 'thethys', 'Thethys', 'Greek pantheon', 'f', NULL, 48),
    ('greek-gods', 'deidamia', 'Deidamia', 'Greek pantheon', 'f', NULL, 49),
    ('greek-gods', 'hermione', 'Hermione', 'Greek pantheon', 'f', NULL, 50),
    ('greek-gods', 'helen', 'Helen', 'Greek pantheon', 'f', NULL, 51),
    ('greek-gods', 'menelaus', 'Menelaus', 'Greek pantheon', 'm', NULL, 52),
    ('greek-gods', 'zeus', 'Zeus', 'Greek pantheon', 'm', NULL, 53),
    ('greek-gods', 'leda', 'Leda', 'Greek pantheon', 'f', NULL, 54),
    ('greek-gods', 'polydueces', 'Polydueces', 'Greek pantheon', 'm', NULL, 55),
    ('greek-gods', 'a-titan-coeus', 'A Titan Coeus', 'Greek pantheon', 'm', NULL, 56),
    ('greek-gods', 'a-titan-crius', 'A Titan Crius', 'Greek pantheon', 'm', NULL, 57),
    ('greek-gods', 'a-titan-hyperion', 'A Titan Hyperion', 'Greek pantheon', 'm', NULL, 58),
    ('greek-gods', 'a-titan-iapetus', 'A Titan Iapetus', 'Greek pantheon', 'm', NULL, 59),
    ('greek-gods', 'a-titan-thea', 'A Titan Thea', 'Greek pantheon', 'f', NULL, 60),
    ('greek-gods', 'a-titan-themis', 'A Titan Themis', 'Greek pantheon', 'f', NULL, 61),
    ('greek-gods', 'phoebe', 'Phoebe', 'Greek pantheon', 'f', NULL, 62),
    ('greek-gods', 'a-titan-mnemosyne', 'A Titan Mnemosyne', 'Greek pantheon', 'f', NULL, 63),
    ('greek-gods', 'athena', 'Athena', 'Greek pantheon', 'f', NULL, 64),
    ('greek-gods', 'apollo', 'Apollo', 'Greek pantheon', 'm', NULL, 65),
    ('greek-gods', 'artemis', 'Artemis', 'Greek pantheon', 'f', NULL, 66),
    ('greek-gods', 'leto', 'Leto', 'Greek pantheon', 'f', NULL, 67),
    ('greek-gods', 'eris', 'Eris', 'Greek pantheon', 'f', NULL, 68);

-- ── Families (45, each followed by its members) ────────────────────────────────────────────────
-- greek-gods-f1: Andromache (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f1', 'andromache', 'parent', 0);
-- greek-gods-f2: (parents unknown) → Andromache
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f2', 'andromache', 'child', 1);
-- greek-gods-f3: (parents unknown) → Anchises
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f3', 'anchises', 'child', 2);
-- greek-gods-f4: Anchises + Aphrodite → Aeneas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f4', 'anchises', 'parent', 3),
    ('greek-gods', 'greek-gods-f4', 'aphrodite', 'parent', 4),
    ('greek-gods', 'greek-gods-f4', 'aeneas', 'child', 5);
-- greek-gods-f5: Aeneas + Creusa → Silvius Aeneas, Numa Pompilius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f5', 'aeneas', 'parent', 6),
    ('greek-gods', 'greek-gods-f5', 'creusa', 'parent', 7),
    ('greek-gods', 'greek-gods-f5', 'silvius-aeneas', 'child', 8),
    ('greek-gods', 'greek-gods-f5', 'numa-pompilius', 'child', 9);
-- greek-gods-f6: Numa Pompilius → Rhea Silvia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f6', 'numa-pompilius', 'parent', 10),
    ('greek-gods', 'greek-gods-f6', 'rhea-silvia', 'child', 11);
-- greek-gods-f7: Fetebir + Rhea Silvia (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f7', 'fetebir', 'parent', 12),
    ('greek-gods', 'greek-gods-f7', 'rhea-silvia', 'parent', 13);
-- greek-gods-f8: Aeneas + Lavinia → Ascanius Iulus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f8', 'aeneas', 'parent', 14),
    ('greek-gods', 'greek-gods-f8', 'lavinia', 'parent', 15),
    ('greek-gods', 'greek-gods-f8', 'ascanius-iulus', 'child', 16);
-- greek-gods-f9: Andromache (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f9', 'andromache', 'parent', 17);
-- greek-gods-f10: Zeus + Dionne → Aphrodite
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f10', 'zeus', 'parent', 18),
    ('greek-gods', 'greek-gods-f10', 'dionne', 'parent', 19),
    ('greek-gods', 'greek-gods-f10', 'aphrodite', 'child', 20);
-- greek-gods-f11: Adonis + Aphrodite (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f11', 'adonis', 'parent', 21),
    ('greek-gods', 'greek-gods-f11', 'aphrodite', 'parent', 22);
-- greek-gods-f12: Ares + Aphrodite (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f12', 'ares', 'parent', 23),
    ('greek-gods', 'greek-gods-f12', 'aphrodite', 'parent', 24);
-- greek-gods-f13: Hephaestus + Aphrodite → Eros
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f13', FALSE, 12);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f13', 'hephaestus', 'parent', 25),
    ('greek-gods', 'greek-gods-f13', 'aphrodite', 'parent', 26),
    ('greek-gods', 'greek-gods-f13', 'eros', 'child', 27);
-- greek-gods-f14: Zeus + Hera → Hephaestus, Ares, Hebe, Eileithya
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f14', FALSE, 13);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f14', 'zeus', 'parent', 28),
    ('greek-gods', 'greek-gods-f14', 'hera', 'parent', 29),
    ('greek-gods', 'greek-gods-f14', 'hephaestus', 'child', 30),
    ('greek-gods', 'greek-gods-f14', 'ares', 'child', 31),
    ('greek-gods', 'greek-gods-f14', 'hebe', 'child', 32),
    ('greek-gods', 'greek-gods-f14', 'eileithya', 'child', 33);
-- greek-gods-f15: Neoptolemus + Andromache (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f15', FALSE, 14);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f15', 'neoptolemus', 'parent', 34),
    ('greek-gods', 'greek-gods-f15', 'andromache', 'parent', 35);
-- greek-gods-f16: Zeus + Eris → Ate
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f16', FALSE, 15);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f16', 'zeus', 'parent', 36),
    ('greek-gods', 'greek-gods-f16', 'eris', 'parent', 37),
    ('greek-gods', 'greek-gods-f16', 'ate', 'child', 38);
-- greek-gods-f17: Hercules + Megara (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f17', FALSE, 16);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f17', 'hercules', 'parent', 39),
    ('greek-gods', 'greek-gods-f17', 'megara', 'parent', 40);
-- greek-gods-f18: Hercules + Deianira (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f18', FALSE, 17);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f18', 'hercules', 'parent', 41),
    ('greek-gods', 'greek-gods-f18', 'deianira', 'parent', 42);
-- greek-gods-f19: Hercules + Hebe (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f19', FALSE, 18);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f19', 'hercules', 'parent', 43),
    ('greek-gods', 'greek-gods-f19', 'hebe', 'parent', 44);
-- greek-gods-f20: (parents unknown) → Adonis
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f20', FALSE, 19);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f20', 'adonis', 'child', 45);
-- greek-gods-f21: Adonis + Persephone (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f21', FALSE, 20);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f21', 'adonis', 'parent', 46),
    ('greek-gods', 'greek-gods-f21', 'persephone', 'parent', 47);
-- greek-gods-f22: Zeus + Demeter → Persephone
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f22', FALSE, 21);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f22', 'zeus', 'parent', 48),
    ('greek-gods', 'greek-gods-f22', 'demeter', 'parent', 49),
    ('greek-gods', 'greek-gods-f22', 'persephone', 'child', 50);
-- greek-gods-f23: Hades + Persephone (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f23', FALSE, 22);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f23', 'hades', 'parent', 51),
    ('greek-gods', 'greek-gods-f23', 'persephone', 'parent', 52);
-- greek-gods-f24: Cronus + Rhea → Demeter, Hera, Poseidon, Hades, Hestia, Zeus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f24', FALSE, 23);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f24', 'cronus', 'parent', 53),
    ('greek-gods', 'greek-gods-f24', 'rhea', 'parent', 54),
    ('greek-gods', 'greek-gods-f24', 'demeter', 'child', 55),
    ('greek-gods', 'greek-gods-f24', 'hera', 'child', 56),
    ('greek-gods', 'greek-gods-f24', 'poseidon', 'child', 57),
    ('greek-gods', 'greek-gods-f24', 'hades', 'child', 58),
    ('greek-gods', 'greek-gods-f24', 'hestia', 'child', 59),
    ('greek-gods', 'greek-gods-f24', 'zeus', 'child', 60);
-- greek-gods-f25: Zeus + Alcmene → Hercules
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f25', FALSE, 24);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f25', 'zeus', 'parent', 61),
    ('greek-gods', 'greek-gods-f25', 'alcmene', 'parent', 62),
    ('greek-gods', 'greek-gods-f25', 'hercules', 'child', 63);
-- greek-gods-f26: Alcmene (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f26', FALSE, 25);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f26', 'alcmene', 'parent', 64);
-- greek-gods-f27: Uranus + Gaea → Cronus, Rhea, Oceanus, Thethys, A Titan Coeus, A Titan Crius, A Titan Hyperion, A Titan Iapetus, A Titan Thea, A Titan Themis, Phoebe, A Titan Mnemosyne
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f27', FALSE, 26);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f27', 'uranus', 'parent', 65),
    ('greek-gods', 'greek-gods-f27', 'gaea', 'parent', 66),
    ('greek-gods', 'greek-gods-f27', 'cronus', 'child', 67),
    ('greek-gods', 'greek-gods-f27', 'rhea', 'child', 68),
    ('greek-gods', 'greek-gods-f27', 'oceanus', 'child', 69),
    ('greek-gods', 'greek-gods-f27', 'thethys', 'child', 70),
    ('greek-gods', 'greek-gods-f27', 'a-titan-coeus', 'child', 71),
    ('greek-gods', 'greek-gods-f27', 'a-titan-crius', 'child', 72),
    ('greek-gods', 'greek-gods-f27', 'a-titan-hyperion', 'child', 73),
    ('greek-gods', 'greek-gods-f27', 'a-titan-iapetus', 'child', 74),
    ('greek-gods', 'greek-gods-f27', 'a-titan-thea', 'child', 75),
    ('greek-gods', 'greek-gods-f27', 'a-titan-themis', 'child', 76),
    ('greek-gods', 'greek-gods-f27', 'phoebe', 'child', 77),
    ('greek-gods', 'greek-gods-f27', 'a-titan-mnemosyne', 'child', 78);
-- greek-gods-f28: Poseidon + Amphitrite → Triton
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f28', FALSE, 27);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f28', 'poseidon', 'parent', 79),
    ('greek-gods', 'greek-gods-f28', 'amphitrite', 'parent', 80),
    ('greek-gods', 'greek-gods-f28', 'triton', 'child', 81);
-- greek-gods-f29: Poseidon + Medusa → Pegasus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f29', FALSE, 28);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f29', 'poseidon', 'parent', 82),
    ('greek-gods', 'greek-gods-f29', 'medusa', 'parent', 83),
    ('greek-gods', 'greek-gods-f29', 'pegasus', 'child', 84);
-- greek-gods-f30: Poseidon → Orion
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f30', FALSE, 29);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f30', 'poseidon', 'parent', 85),
    ('greek-gods', 'greek-gods-f30', 'orion', 'child', 86);
-- greek-gods-f31: Poseidon → Polyphemus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f31', FALSE, 30);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f31', 'poseidon', 'parent', 87),
    ('greek-gods', 'greek-gods-f31', 'polyphemus', 'child', 88);
-- greek-gods-f32: Achilles + Deidamia → Neoptolemus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f32', FALSE, 31);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f32', 'achilles', 'parent', 89),
    ('greek-gods', 'greek-gods-f32', 'deidamia', 'parent', 90),
    ('greek-gods', 'greek-gods-f32', 'neoptolemus', 'child', 91);
-- greek-gods-f33: Peleus + Thetis → Achilles
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f33', FALSE, 32);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f33', 'peleus', 'parent', 92),
    ('greek-gods', 'greek-gods-f33', 'thetis', 'parent', 93),
    ('greek-gods', 'greek-gods-f33', 'achilles', 'child', 94);
-- greek-gods-f34: Neures + Doris → Thetis
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f34', FALSE, 33);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f34', 'neures', 'parent', 95),
    ('greek-gods', 'greek-gods-f34', 'doris', 'parent', 96),
    ('greek-gods', 'greek-gods-f34', 'thetis', 'child', 97);
-- greek-gods-f35: Pontus + Gaea → Neures
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f35', FALSE, 34);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f35', 'pontus', 'parent', 98),
    ('greek-gods', 'greek-gods-f35', 'gaea', 'parent', 99),
    ('greek-gods', 'greek-gods-f35', 'neures', 'child', 100);
-- greek-gods-f36: Chaos → Gaea
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f36', FALSE, 35);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f36', 'chaos', 'parent', 101),
    ('greek-gods', 'greek-gods-f36', 'gaea', 'child', 102);
-- greek-gods-f37: Oceanus + Thethys → Doris
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f37', FALSE, 36);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f37', 'oceanus', 'parent', 103),
    ('greek-gods', 'greek-gods-f37', 'thethys', 'parent', 104),
    ('greek-gods', 'greek-gods-f37', 'doris', 'child', 105);
-- greek-gods-f38: Neoptolemus + Hermione (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f38', FALSE, 37);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f38', 'neoptolemus', 'parent', 106),
    ('greek-gods', 'greek-gods-f38', 'hermione', 'parent', 107);
-- greek-gods-f39: Menelaus + Helen → Hermione
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f39', FALSE, 38);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f39', 'menelaus', 'parent', 108),
    ('greek-gods', 'greek-gods-f39', 'helen', 'parent', 109),
    ('greek-gods', 'greek-gods-f39', 'hermione', 'child', 110);
-- greek-gods-f40: Zeus + Leda → Helen, Polydueces
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f40', FALSE, 39);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f40', 'zeus', 'parent', 111),
    ('greek-gods', 'greek-gods-f40', 'leda', 'parent', 112),
    ('greek-gods', 'greek-gods-f40', 'helen', 'child', 113),
    ('greek-gods', 'greek-gods-f40', 'polydueces', 'child', 114);
-- greek-gods-f41: Leda (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f41', FALSE, 40);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f41', 'leda', 'parent', 115);
-- greek-gods-f42: Eris (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f42', FALSE, 41);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f42', 'eris', 'parent', 116);
-- greek-gods-f43: Zeus → Athena
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f43', FALSE, 42);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f43', 'zeus', 'parent', 117),
    ('greek-gods', 'greek-gods-f43', 'athena', 'child', 118);
-- greek-gods-f44: Zeus + Leto → Apollo, Artemis
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f44', FALSE, 43);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f44', 'zeus', 'parent', 119),
    ('greek-gods', 'greek-gods-f44', 'leto', 'parent', 120),
    ('greek-gods', 'greek-gods-f44', 'apollo', 'child', 121),
    ('greek-gods', 'greek-gods-f44', 'artemis', 'child', 122);
-- greek-gods-f45: A Titan Coeus + Phoebe → Leto
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('greek-gods', 'greek-gods-f45', FALSE, 44);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('greek-gods', 'greek-gods-f45', 'a-titan-coeus', 'parent', 123),
    ('greek-gods', 'greek-gods-f45', 'phoebe', 'parent', 124),
    ('greek-gods', 'greek-gods-f45', 'leto', 'child', 125);


-- =================================================================================================
-- SAGA 13 of 17: NORSE GODS   [id: norse-gods, category: mythology]
-- Author:  Unknown compiler
-- Medium:  GEDCOM genealogy (Norse+Gods.ged)
-- Canon:   Sources cited: RCKarnes; World Family Tree Vol. 5; Aderholt Hillman Hughes Solomon
-- Dunn Funderburg; Guy Allen Sims
-- Covers:  117 people and 59 families, imported from a public GEDCOM sample.
-- Rows:    1 houses, 117 people, 59 families, 158 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'norse-gods';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('norse-gods', 'mythology', 12, 'Norse Gods', 'Norse Gods', 'GEDCOM genealogy (Norse+Gods.ged)', 'Unknown compiler', 'Sources cited: RCKarnes; World Family Tree Vol. 5; Aderholt Hillman Hughes Solomon Dunn Funderburg; Guy Allen Sims', 'Mythology', '117 people and 59 families, imported from a public GEDCOM sample.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('norse-gods', 0, 'Imported from Norse+Gods.ged (Windows-1252; FTM Family Tree Maker (17.0.0.440); file dated 20 November 2007) by scripts/gedcom-to-saga.mts.'),
    ('norse-gods', 1, 'Names are read in mythology mode: the deity''s name is the GEDCOM surname part, and descriptive text in the given-name part (e.g. "queen of the Gods") is dropped.'),
    ('norse-gods', 2, 'Everyone is in one house, "Norse pantheon": the file has no real surnames to group by.'),
    ('norse-gods', 3, '13 people have no recorded relatives in the source and are shown on their own: Fjalar, Galar, Gefjun, Lofn, Sága, Seaxneat, Sjöfn, Skirnir, Skuld, Vár, Verdandi, Vör, Wyrd.'),
    ('norse-gods', 4, 'Import warnings: Heimdall: sex not recorded as M or F, shown as male; Ve: sex not recorded as M or F, shown as male; Vidar: sex not recorded as M or F, shown as male; Vör: sex not recorded as M or F, shown as male; Family @F000-1@: CHIL points to a missing person; Family @F000-2@: CHIL points to a missing person; Family @F000-4@: CHIL points to a missing person; Family @F000-6@: CHIL points to a missing person; Family @F00-10@: CHIL points to a missing person; Family @F00-11@: CHIL points to a missing person; Family @F00-12@: CHIL points to a missing person; Family @F00-13@: CHIL points to a missing person; Family @F00-14@: CHIL points to a missing person; Family @F00-15@: CHIL points to a missing person; Family @F00-16@: CHIL points to a missing person; Family @F00-17@: CHIL points to a missing person; Family @F00-18@: CHIL points to a missing person; Family @F00-23@: CHIL points to a missing person; Family @F00-24@: CHIL points to a missing person; Family @F00-25@: CHIL points to a missing person; Family @F00-26@: CHIL points to a missing person; Family @F00-27@: CHIL points to a missing person; Family @F00-28@: CHIL points to a missing person');

-- ── Houses (1) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('norse-gods', 'Norse pantheon', '#c8102e', 0);

-- ── People (117, grouped by house) ─────────────────────────────────────────────────────────────
-- Norse pantheon (117)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('norse-gods', 'bestla', 'Bestla', 'Norse pantheon', 'f', NULL, 0),
    ('norse-gods', 'sibil', 'Sibil', 'Norse pantheon', 'f', NULL, 1),
    ('norse-gods', 'angrboda', 'Angrboda', 'Norse pantheon', 'f', NULL, 2),
    ('norse-gods', 'annar', 'Annar', 'Norse pantheon', 'm', NULL, 3),
    ('norse-gods', 'au-r', 'Auðr', 'Norse pantheon', 'f', NULL, 4),
    ('norse-gods', 'au-umbla', 'Auðumbla', 'Norse pantheon', 'f', NULL, 5),
    ('norse-gods', 'aurbo-a', 'Aurboða', 'Norse pantheon', 'f', NULL, 6),
    ('norse-gods', 'gir', 'Ægir', 'Norse pantheon', 'm', NULL, 7),
    ('norse-gods', 'baldr', 'Baldr', 'Norse pantheon', 'm', NULL, 8),
    ('norse-gods', 'baugi', 'Baugi', 'Norse pantheon', 'm', NULL, 9),
    ('norse-gods', 'bara', 'Bára', 'Norse pantheon', 'f', NULL, 10),
    ('norse-gods', 'beli', 'Beli', 'Norse pantheon', 'm', NULL, 11),
    ('norse-gods', 'blo-ughadda', 'Blóðughadda', 'Norse pantheon', 'f', NULL, 12),
    ('norse-gods', 'bolthorn', 'Bolthorn', 'Norse pantheon', 'm', NULL, 13),
    ('norse-gods', 'borr', 'Borr', 'Norse pantheon', 'm', NULL, 14),
    ('norse-gods', 'bragi', 'Bragi', 'Norse pantheon', 'm', NULL, 15),
    ('norse-gods', 'buri', 'Búri', 'Norse pantheon', 'm', NULL, 16),
    ('norse-gods', 'bylgja', 'Bylgja', 'Norse pantheon', 'f', NULL, 17),
    ('norse-gods', 'byleistr', 'Býleistr', 'Norse pantheon', 'm', NULL, 18),
    ('norse-gods', 'giant-teacher-of-odin-of-nine-magic-charms', 'Giant Teacher of Odin of Nine Magic Charms', 'Norse pantheon', 'm', NULL, 19),
    ('norse-gods', 'dagr', 'Dagr', 'Norse pantheon', 'm', NULL, 20),
    ('norse-gods', 'delling', 'Delling', 'Norse pantheon', 'm', NULL, 21),
    ('norse-gods', 'dufa', 'Dúfa', 'Norse pantheon', 'f', NULL, 22),
    ('norse-gods', 'farbauti', 'Fárbauti', 'Norse pantheon', 'm', NULL, 23),
    ('norse-gods', 'fenrir', 'Fenrir', 'Norse pantheon', 'm', NULL, 24),
    ('norse-gods', 'fjalar', 'Fjalar', 'Norse pantheon', 'm', NULL, 25),
    ('norse-gods', 'fjolnir', 'Fjölnir', 'Norse pantheon', 'm', NULL, 26),
    ('norse-gods', 'fornjot', 'Fornjót', 'Norse pantheon', 'm', NULL, 27),
    ('norse-gods', 'forseti', 'Forseti', 'Norse pantheon', 'm', NULL, 28),
    ('norse-gods', 'freyja', 'Freyja', 'Norse pantheon', 'f', NULL, 29),
    ('norse-gods', 'freyr', 'Freyr', 'Norse pantheon', 'm', NULL, 30),
    ('norse-gods', 'frigg', 'Frigg', 'Norse pantheon', 'f', NULL, 31),
    ('norse-gods', 'galar', 'Galar', 'Norse pantheon', 'm', NULL, 32),
    ('norse-gods', 'gangr', 'Gangr', 'Norse pantheon', 'm', NULL, 33),
    ('norse-gods', 'gefjun', 'Gefjun', 'Norse pantheon', 'f', NULL, 34),
    ('norse-gods', 'gerd', 'Gerd', 'Norse pantheon', 'f', NULL, 35),
    ('norse-gods', 'gersemi', 'Gersemi', 'Norse pantheon', 'f', NULL, 36),
    ('norse-gods', 'a-giantess', 'A Giantess', 'Norse pantheon', 'f', NULL, 37),
    ('norse-gods', 'gilling', 'Gilling', 'Norse pantheon', 'm', NULL, 38),
    ('norse-gods', 'rich-girl', 'Rich Girl', 'Norse pantheon', 'f', NULL, 39),
    ('norse-gods', 'glaur', 'Glaur', 'Norse pantheon', 'f', NULL, 40),
    ('norse-gods', 'grid', 'Grid', 'Norse pantheon', 'f', NULL, 41),
    ('norse-gods', 'gunnlo', 'Gunnlöð', 'Norse pantheon', 'f', NULL, 42),
    ('norse-gods', 'hefring', 'Hefring', 'Norse pantheon', 'f', NULL, 43),
    ('norse-gods', 'heimdall', 'Heimdall', 'Norse pantheon', 'm', NULL, 44),
    ('norse-gods', 'hel', 'Hel', 'Norse pantheon', 'f', NULL, 45),
    ('norse-gods', 'helbindi', 'Helbindi', 'Norse pantheon', 'm', NULL, 46),
    ('norse-gods', 'hermod', 'Hermod', 'Norse pantheon', 'm', NULL, 47),
    ('norse-gods', 'himingl-va', 'Himinglæva', 'Norse pantheon', 'f', NULL, 48),
    ('norse-gods', 'hnoss', 'Hnoss', 'Norse pantheon', 'f', NULL, 49),
    ('norse-gods', 'ho-r', 'Höðr', 'Norse pantheon', 'm', NULL, 50),
    ('norse-gods', 'hati-hrodvitnisson', 'Hati Hródvitnisson', 'Norse pantheon', 'm', NULL, 51),
    ('norse-gods', 'hronn', 'Hrönn', 'Norse pantheon', 'f', NULL, 52),
    ('norse-gods', 'idi', 'Idi', 'Norse pantheon', 'm', NULL, 53),
    ('norse-gods', 'i-unn', 'Iðunn', 'Norse pantheon', 'f', NULL, 54),
    ('norse-gods', 'jarnsaxa', 'Járnsaxa', 'Norse pantheon', 'f', NULL, 55),
    ('norse-gods', 'jor', 'Jörð', 'Norse pantheon', 'f', NULL, 56),
    ('norse-gods', 'jormungandr', 'Jörmungandr', 'Norse pantheon', 'm', NULL, 57),
    ('norse-gods', 'kari', 'Kári', 'Norse pantheon', 'm', NULL, 58),
    ('norse-gods', 'kolga', 'Kólga', 'Norse pantheon', 'm', NULL, 59),
    ('norse-gods', 'kvasir', 'Kvasir', 'Norse pantheon', 'm', NULL, 60),
    ('norse-gods', 'laufey', 'Laufey', 'Norse pantheon', 'f', NULL, 61),
    ('norse-gods', 'lofn', 'Lofn', 'Norse pantheon', 'f', NULL, 62),
    ('norse-gods', 'logi', 'Logi', 'Norse pantheon', 'm', NULL, 63),
    ('norse-gods', 'loki', 'Loki', 'Norse pantheon', 'm', NULL, 64),
    ('norse-gods', 'magni', 'Magni', 'Norse pantheon', 'm', NULL, 65),
    ('norse-gods', 'mani', 'Máni', 'Norse pantheon', 'm', NULL, 66),
    ('norse-gods', 'mimir', 'Mímir', 'Norse pantheon', 'm', NULL, 67),
    ('norse-gods', 'mo-i', 'Móði', 'Norse pantheon', 'm', NULL, 68),
    ('norse-gods', 'mundilfari', 'Mundilfari', 'Norse pantheon', 'm', NULL, 69),
    ('norse-gods', 'naglfari', 'Naglfari', 'Norse pantheon', 'm', NULL, 70),
    ('norse-gods', 'nanna', 'Nanna', 'Norse pantheon', 'f', NULL, 71),
    ('norse-gods', 'narfi', 'Narfi', 'Norse pantheon', 'm', NULL, 72),
    ('norse-gods', 'nepr', 'Nepr', 'Norse pantheon', 'm', NULL, 73),
    ('norse-gods', 'nerthus', 'Nerthus', 'Norse pantheon', 'f', NULL, 74),
    ('norse-gods', 'njor-r', 'Njörðr', 'Norse pantheon', 'm', NULL, 75),
    ('norse-gods', 'nott', 'Nótt', 'Norse pantheon', 'f', NULL, 76),
    ('norse-gods', 'odin', 'Odin', 'Norse pantheon', 'm', NULL, 77),
    ('norse-gods', 'olvaldi', 'Olvaldi', 'Norse pantheon', 'm', NULL, 78),
    ('norse-gods', 'o-r', 'Óðr', 'Norse pantheon', 'm', NULL, 79),
    ('norse-gods', 'ran', 'Rán', 'Norse pantheon', 'f', NULL, 80),
    ('norse-gods', 'rindr', 'Rindr', 'Norse pantheon', 'f', NULL, 81),
    ('norse-gods', 'all-the-female-god-s-saliva', 'All the Female God''s Saliva', 'Norse pantheon', 'f', NULL, 82),
    ('norse-gods', 'all-the-male-god-s-saliva', 'All the Male God''s Saliva', 'Norse pantheon', 'm', NULL, 83),
    ('norse-gods', 'saga', 'Sága', 'Norse pantheon', 'f', NULL, 84),
    ('norse-gods', 'seaxneat', 'Seaxneat', 'Norse pantheon', 'm', NULL, 85),
    ('norse-gods', 'sif', 'Sif', 'Norse pantheon', 'f', NULL, 86),
    ('norse-gods', 'sigyn', 'Sigyn', 'Norse pantheon', 'f', NULL, 87),
    ('norse-gods', 'sjofn', 'Sjöfn', 'Norse pantheon', 'f', NULL, 88),
    ('norse-gods', 'ska-i', 'Skaði', 'Norse pantheon', 'f', NULL, 89),
    ('norse-gods', 'skirnir', 'Skirnir', 'Norse pantheon', 'm', NULL, 90),
    ('norse-gods', 'skoll', 'Skoll', 'Norse pantheon', 'm', NULL, 91),
    ('norse-gods', 'skuld', 'Skuld', 'Norse pantheon', 'f', NULL, 92),
    ('norse-gods', 'several-sons', 'Several Sons', 'Norse pantheon', 'm', NULL, 93),
    ('norse-gods', 'sowilo', 'Sowilo', 'Norse pantheon', 'f', NULL, 94),
    ('norse-gods', 'sunna', 'Sunna', 'Norse pantheon', 'f', NULL, 95),
    ('norse-gods', 'suttungr', 'Suttungr', 'Norse pantheon', 'm', NULL, 96),
    ('norse-gods', 'thjazi', 'Thjazi', 'Norse pantheon', 'm', NULL, 97),
    ('norse-gods', 'thor', 'Thor', 'Norse pantheon', 'm', NULL, 98),
    ('norse-gods', 'tyr', 'Týr', 'Norse pantheon', 'm', NULL, 99),
    ('norse-gods', 'ru-r', 'Þrúðr', 'Norse pantheon', 'f', NULL, 100),
    ('norse-gods', 'ullr', 'Ullr', 'Norse pantheon', 'm', NULL, 101),
    ('norse-gods', 'unknown', 'Unknown', 'Norse pantheon', 'm', NULL, 102),
    ('norse-gods', 'unknown-2', 'Unknown', 'Norse pantheon', 'm', NULL, 103),
    ('norse-gods', 'unknown-3', 'Unknown', 'Norse pantheon', 'f', NULL, 104),
    ('norse-gods', 'unnr', 'Unnr', 'Norse pantheon', 'f', NULL, 105),
    ('norse-gods', 'vali', 'Váli', 'Norse pantheon', 'm', NULL, 106),
    ('norse-gods', 'var', 'Vár', 'Norse pantheon', 'f', NULL, 107),
    ('norse-gods', 've', 'Ve', 'Norse pantheon', 'm', NULL, 108),
    ('norse-gods', 'verdandi', 'Verdandi', 'Norse pantheon', 'f', NULL, 109),
    ('norse-gods', 'vidar', 'Vidar', 'Norse pantheon', 'm', NULL, 110),
    ('norse-gods', 'vili', 'Vili', 'Norse pantheon', 'm', NULL, 111),
    ('norse-gods', 'visbur', 'Visbur', 'Norse pantheon', 'm', NULL, 112),
    ('norse-gods', 'vor', 'Vör', 'Norse pantheon', 'm', NULL, 113),
    ('norse-gods', 'gilling-s-wife', 'Gilling''s Wife', 'Norse pantheon', 'f', NULL, 114),
    ('norse-gods', 'wyrd', 'Wyrd', 'Norse pantheon', 'f', NULL, 115),
    ('norse-gods', 'ynglingatal', 'Ynglingatal', 'Norse pantheon', 'm', NULL, 116);

-- ── Families (59, each followed by its members) ────────────────────────────────────────────────
-- norse-gods-f1: Borr + Bestla → Odin, Ve, Vili
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f1', 'borr', 'parent', 0),
    ('norse-gods', 'norse-gods-f1', 'bestla', 'parent', 1),
    ('norse-gods', 'norse-gods-f1', 'odin', 'child', 2),
    ('norse-gods', 'norse-gods-f1', 've', 'child', 3),
    ('norse-gods', 'norse-gods-f1', 'vili', 'child', 4);
-- norse-gods-f2: Búri → Borr
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f2', 'buri', 'parent', 5),
    ('norse-gods', 'norse-gods-f2', 'borr', 'child', 6);
-- norse-gods-f3: Odin + Frigg → Baldr, Höðr, Bragi, Týr
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f3', 'odin', 'parent', 7),
    ('norse-gods', 'norse-gods-f3', 'frigg', 'parent', 8),
    ('norse-gods', 'norse-gods-f3', 'baldr', 'child', 9),
    ('norse-gods', 'norse-gods-f3', 'ho-r', 'child', 10),
    ('norse-gods', 'norse-gods-f3', 'bragi', 'child', 11),
    ('norse-gods', 'norse-gods-f3', 'tyr', 'child', 12);
-- norse-gods-f4: Borr (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f4', 'borr', 'parent', 13);
-- norse-gods-f5: Sibil (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f5', 'sibil', 'parent', 14);
-- norse-gods-f6: Odin + Jörð → Thor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f6', 'odin', 'parent', 15),
    ('norse-gods', 'norse-gods-f6', 'jor', 'parent', 16),
    ('norse-gods', 'norse-gods-f6', 'thor', 'child', 17);
-- norse-gods-f7: Odin + Grid → Vidar
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f7', 'odin', 'parent', 18),
    ('norse-gods', 'norse-gods-f7', 'grid', 'parent', 19),
    ('norse-gods', 'norse-gods-f7', 'vidar', 'child', 20);
-- norse-gods-f8: Odin + Rindr (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f8', 'odin', 'parent', 21),
    ('norse-gods', 'norse-gods-f8', 'rindr', 'parent', 22);
-- norse-gods-f9: Bolthorn → Bestla, Giant Teacher of Odin of Nine Magic Charms
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f9', 'bolthorn', 'parent', 23),
    ('norse-gods', 'norse-gods-f9', 'bestla', 'child', 24),
    ('norse-gods', 'norse-gods-f9', 'giant-teacher-of-odin-of-nine-magic-charms', 'child', 25);
-- norse-gods-f10: Auðumbla → Búri
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f10', 'au-umbla', 'parent', 26),
    ('norse-gods', 'norse-gods-f10', 'buri', 'child', 27);
-- norse-gods-f11: Fárbauti + Laufey → Loki, Býleistr, Helbindi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f11', 'farbauti', 'parent', 28),
    ('norse-gods', 'norse-gods-f11', 'laufey', 'parent', 29),
    ('norse-gods', 'norse-gods-f11', 'loki', 'child', 30),
    ('norse-gods', 'norse-gods-f11', 'byleistr', 'child', 31),
    ('norse-gods', 'norse-gods-f11', 'helbindi', 'child', 32);
-- norse-gods-f12: Loki + Angrboda → Fenrir, Jörmungandr, Hel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f12', 'loki', 'parent', 33),
    ('norse-gods', 'norse-gods-f12', 'angrboda', 'parent', 34),
    ('norse-gods', 'norse-gods-f12', 'fenrir', 'child', 35),
    ('norse-gods', 'norse-gods-f12', 'jormungandr', 'child', 36),
    ('norse-gods', 'norse-gods-f12', 'hel', 'child', 37);
-- norse-gods-f13: Fenrir + A Giantess → Hati Hródvitnisson, Skoll
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f13', FALSE, 12);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f13', 'fenrir', 'parent', 38),
    ('norse-gods', 'norse-gods-f13', 'a-giantess', 'parent', 39),
    ('norse-gods', 'norse-gods-f13', 'hati-hrodvitnisson', 'child', 40),
    ('norse-gods', 'norse-gods-f13', 'skoll', 'child', 41);
-- norse-gods-f14: Baldr + Nanna → Forseti
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f14', FALSE, 13);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f14', 'baldr', 'parent', 42),
    ('norse-gods', 'norse-gods-f14', 'nanna', 'parent', 43),
    ('norse-gods', 'norse-gods-f14', 'forseti', 'child', 44);
-- norse-gods-f15: Nepr → Nanna
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f15', FALSE, 14);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f15', 'nepr', 'parent', 45),
    ('norse-gods', 'norse-gods-f15', 'nanna', 'child', 46);
-- norse-gods-f16: Odin → Nepr
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f16', FALSE, 15);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f16', 'odin', 'parent', 47),
    ('norse-gods', 'norse-gods-f16', 'nepr', 'child', 48);
-- norse-gods-f17: Vili + Frigg (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f17', FALSE, 16);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f17', 'vili', 'parent', 49),
    ('norse-gods', 'norse-gods-f17', 'frigg', 'parent', 50);
-- norse-gods-f18: Mímir → Several Sons
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f18', FALSE, 17);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f18', 'mimir', 'parent', 51),
    ('norse-gods', 'norse-gods-f18', 'several-sons', 'child', 52);
-- norse-gods-f19: Unknown → Njörðr
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f19', FALSE, 18);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f19', 'unknown', 'parent', 53),
    ('norse-gods', 'norse-gods-f19', 'njor-r', 'child', 54);
-- norse-gods-f20: Njörðr + Skaði (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f20', FALSE, 19);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f20', 'njor-r', 'parent', 55),
    ('norse-gods', 'norse-gods-f20', 'ska-i', 'parent', 56);
-- norse-gods-f21: Thjazi → Skaði
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f21', FALSE, 20);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f21', 'thjazi', 'parent', 57),
    ('norse-gods', 'norse-gods-f21', 'ska-i', 'child', 58);
-- norse-gods-f22: Olvaldi → Thjazi, Gangr, Idi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f22', FALSE, 21);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f22', 'olvaldi', 'parent', 59),
    ('norse-gods', 'norse-gods-f22', 'thjazi', 'child', 60),
    ('norse-gods', 'norse-gods-f22', 'gangr', 'child', 61),
    ('norse-gods', 'norse-gods-f22', 'idi', 'child', 62);
-- norse-gods-f23: Njörðr + Nerthus → Freyr, Freyja
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f23', FALSE, 22);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f23', 'njor-r', 'parent', 63),
    ('norse-gods', 'norse-gods-f23', 'nerthus', 'parent', 64),
    ('norse-gods', 'norse-gods-f23', 'freyr', 'child', 65),
    ('norse-gods', 'norse-gods-f23', 'freyja', 'child', 66);
-- norse-gods-f24: Freyr + Gerd → Fjölnir
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f24', FALSE, 23);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f24', 'freyr', 'parent', 67),
    ('norse-gods', 'norse-gods-f24', 'gerd', 'parent', 68),
    ('norse-gods', 'norse-gods-f24', 'fjolnir', 'child', 69);
-- norse-gods-f25: Fjölnir → Ynglingatal
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f25', FALSE, 24);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f25', 'fjolnir', 'parent', 70),
    ('norse-gods', 'norse-gods-f25', 'ynglingatal', 'child', 71);
-- norse-gods-f26: Ægir + Aurboða → Beli, Gerd
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f26', FALSE, 25);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f26', 'gir', 'parent', 72),
    ('norse-gods', 'norse-gods-f26', 'aurbo-a', 'parent', 73),
    ('norse-gods', 'norse-gods-f26', 'beli', 'child', 74),
    ('norse-gods', 'norse-gods-f26', 'gerd', 'child', 75);
-- norse-gods-f27: Bragi + Iðunn (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f27', FALSE, 26);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f27', 'bragi', 'parent', 76),
    ('norse-gods', 'norse-gods-f27', 'i-unn', 'parent', 77);
-- norse-gods-f28: Annar + Nótt → Jörð
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f28', FALSE, 27);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f28', 'annar', 'parent', 78),
    ('norse-gods', 'norse-gods-f28', 'nott', 'parent', 79),
    ('norse-gods', 'norse-gods-f28', 'jor', 'child', 80);
-- norse-gods-f29: Narfi → Nótt
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f29', FALSE, 28);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f29', 'narfi', 'parent', 81),
    ('norse-gods', 'norse-gods-f29', 'nott', 'child', 82);
-- norse-gods-f30: Loki + Sigyn → Narfi, Váli
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f30', FALSE, 29);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f30', 'loki', 'parent', 83),
    ('norse-gods', 'norse-gods-f30', 'sigyn', 'parent', 84),
    ('norse-gods', 'norse-gods-f30', 'narfi', 'child', 85),
    ('norse-gods', 'norse-gods-f30', 'vali', 'child', 86);
-- norse-gods-f31: Ægir + Rán → Bára, Blóðughadda, Bylgja, Dúfa, Hefring, Himinglæva, Hrönn, Kólga, Unnr
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f31', FALSE, 30);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f31', 'gir', 'parent', 87),
    ('norse-gods', 'norse-gods-f31', 'ran', 'parent', 88),
    ('norse-gods', 'norse-gods-f31', 'bara', 'child', 89),
    ('norse-gods', 'norse-gods-f31', 'blo-ughadda', 'child', 90),
    ('norse-gods', 'norse-gods-f31', 'bylgja', 'child', 91),
    ('norse-gods', 'norse-gods-f31', 'dufa', 'child', 92),
    ('norse-gods', 'norse-gods-f31', 'hefring', 'child', 93),
    ('norse-gods', 'norse-gods-f31', 'himingl-va', 'child', 94),
    ('norse-gods', 'norse-gods-f31', 'hronn', 'child', 95),
    ('norse-gods', 'norse-gods-f31', 'kolga', 'child', 96),
    ('norse-gods', 'norse-gods-f31', 'unnr', 'child', 97);
-- norse-gods-f32: Fornjót → Ægir, Logi, Kári
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f32', FALSE, 31);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f32', 'fornjot', 'parent', 98),
    ('norse-gods', 'norse-gods-f32', 'gir', 'child', 99),
    ('norse-gods', 'norse-gods-f32', 'logi', 'child', 100),
    ('norse-gods', 'norse-gods-f32', 'kari', 'child', 101);
-- norse-gods-f33: Delling + Nótt → Dagr
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f33', FALSE, 32);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f33', 'delling', 'parent', 102),
    ('norse-gods', 'norse-gods-f33', 'nott', 'parent', 103),
    ('norse-gods', 'norse-gods-f33', 'dagr', 'child', 104);
-- norse-gods-f34: Naglfari + Nótt → Auðr
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f34', FALSE, 33);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f34', 'naglfari', 'parent', 105),
    ('norse-gods', 'norse-gods-f34', 'nott', 'parent', 106),
    ('norse-gods', 'norse-gods-f34', 'au-r', 'child', 107);
-- norse-gods-f35: Auðr → Rich Girl
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f35', FALSE, 34);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f35', 'au-r', 'parent', 108),
    ('norse-gods', 'norse-gods-f35', 'rich-girl', 'child', 109);
-- norse-gods-f36: Visbur + Rich Girl (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f36', FALSE, 35);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f36', 'visbur', 'parent', 110),
    ('norse-gods', 'norse-gods-f36', 'rich-girl', 'parent', 111);
-- norse-gods-f37: Thor + Sif → Þrúðr, Móði
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f37', FALSE, 36);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f37', 'thor', 'parent', 112),
    ('norse-gods', 'norse-gods-f37', 'sif', 'parent', 113),
    ('norse-gods', 'norse-gods-f37', 'ru-r', 'child', 114),
    ('norse-gods', 'norse-gods-f37', 'mo-i', 'child', 115);
-- norse-gods-f38: Thor + Járnsaxa → Magni
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f38', FALSE, 37);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f38', 'thor', 'parent', 116),
    ('norse-gods', 'norse-gods-f38', 'jarnsaxa', 'parent', 117),
    ('norse-gods', 'norse-gods-f38', 'magni', 'child', 118);
-- norse-gods-f39: Unknown + Sif → Ullr
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f39', FALSE, 38);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f39', 'unknown-2', 'parent', 119),
    ('norse-gods', 'norse-gods-f39', 'sif', 'parent', 120),
    ('norse-gods', 'norse-gods-f39', 'ullr', 'child', 121);
-- norse-gods-f40: Óðr + Freyja → Hnoss, Gersemi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f40', FALSE, 39);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f40', 'o-r', 'parent', 122),
    ('norse-gods', 'norse-gods-f40', 'freyja', 'parent', 123),
    ('norse-gods', 'norse-gods-f40', 'hnoss', 'child', 124),
    ('norse-gods', 'norse-gods-f40', 'gersemi', 'child', 125);
-- norse-gods-f41: Odin → Hermod, Heimdall
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f41', FALSE, 40);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f41', 'odin', 'parent', 126),
    ('norse-gods', 'norse-gods-f41', 'hermod', 'child', 127),
    ('norse-gods', 'norse-gods-f41', 'heimdall', 'child', 128);
-- norse-gods-f42: Mundilfari + Glaur → Sowilo, Sunna, Máni
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f42', FALSE, 41);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f42', 'mundilfari', 'parent', 129),
    ('norse-gods', 'norse-gods-f42', 'glaur', 'parent', 130),
    ('norse-gods', 'norse-gods-f42', 'sowilo', 'child', 131),
    ('norse-gods', 'norse-gods-f42', 'sunna', 'child', 132),
    ('norse-gods', 'norse-gods-f42', 'mani', 'child', 133);
-- norse-gods-f43: All the Male God's Saliva + All the Female God's Saliva → Kvasir
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f43', FALSE, 42);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f43', 'all-the-male-god-s-saliva', 'parent', 134),
    ('norse-gods', 'norse-gods-f43', 'all-the-female-god-s-saliva', 'parent', 135),
    ('norse-gods', 'norse-gods-f43', 'kvasir', 'child', 136);
-- norse-gods-f44: Gilling + Gilling's Wife → Suttungr
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f44', FALSE, 43);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f44', 'gilling', 'parent', 137),
    ('norse-gods', 'norse-gods-f44', 'gilling-s-wife', 'parent', 138),
    ('norse-gods', 'norse-gods-f44', 'suttungr', 'child', 139);
-- norse-gods-f45: Gilling + Unknown → Baugi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f45', FALSE, 44);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f45', 'gilling', 'parent', 140),
    ('norse-gods', 'norse-gods-f45', 'unknown-3', 'parent', 141),
    ('norse-gods', 'norse-gods-f45', 'baugi', 'child', 142);
-- norse-gods-f46: Suttungr → Gunnlöð
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f46', FALSE, 45);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f46', 'suttungr', 'parent', 143),
    ('norse-gods', 'norse-gods-f46', 'gunnlo', 'child', 144);
-- norse-gods-f47: Fjalar (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f47', FALSE, 46);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f47', 'fjalar', 'parent', 145);
-- norse-gods-f48: Galar (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f48', FALSE, 47);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f48', 'galar', 'parent', 146);
-- norse-gods-f49: Gefjun (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f49', FALSE, 48);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f49', 'gefjun', 'parent', 147);
-- norse-gods-f50: Lofn (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f50', FALSE, 49);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f50', 'lofn', 'parent', 148);
-- norse-gods-f51: Sága (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f51', FALSE, 50);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f51', 'saga', 'parent', 149);
-- norse-gods-f52: Seaxneat (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f52', FALSE, 51);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f52', 'seaxneat', 'parent', 150);
-- norse-gods-f53: Sjöfn (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f53', FALSE, 52);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f53', 'sjofn', 'parent', 151);
-- norse-gods-f54: Skirnir (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f54', FALSE, 53);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f54', 'skirnir', 'parent', 152);
-- norse-gods-f55: Skuld (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f55', FALSE, 54);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f55', 'skuld', 'parent', 153);
-- norse-gods-f56: Vár (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f56', FALSE, 55);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f56', 'var', 'parent', 154);
-- norse-gods-f57: Verdandi (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f57', FALSE, 56);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f57', 'verdandi', 'parent', 155);
-- norse-gods-f58: Vör (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f58', FALSE, 57);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f58', 'vor', 'parent', 156);
-- norse-gods-f59: Wyrd (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('norse-gods', 'norse-gods-f59', FALSE, 58);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('norse-gods', 'norse-gods-f59', 'wyrd', 'parent', 157);


-- =================================================================================================
-- SAGA 14 of 17: ROMAN GODS   [id: roman-gods, category: mythology]
-- Author:  Unknown compiler
-- Medium:  GEDCOM genealogy (Roman+Gods.ged)
-- Canon:   As recorded in the GEDCOM file
-- Covers:  322 people and 165 families, imported from a public GEDCOM sample.
-- Rows:    1 houses, 322 people, 165 families, 508 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'roman-gods';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('roman-gods', 'mythology', 13, 'Roman Gods', 'Roman Gods', 'GEDCOM genealogy (Roman+Gods.ged)', 'Unknown compiler', 'As recorded in the GEDCOM file', 'Mythology', '322 people and 165 families, imported from a public GEDCOM sample.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('roman-gods', 0, 'Imported from Roman+Gods.ged (Windows-1252; FTM Family Tree Maker (17.0.0.440); file dated 19 November 2007) by scripts/gedcom-to-saga.mts.'),
    ('roman-gods', 1, 'Names are read in mythology mode: the deity''s name is the GEDCOM surname part, and descriptive text in the given-name part (e.g. "queen of the Gods") is dropped.'),
    ('roman-gods', 2, 'Everyone is in one house, "Roman pantheon": the file has no real surnames to group by.'),
    ('roman-gods', 3, '2 people have no recorded relatives in the source and are shown on their own: Honos, Virtus.'),
    ('roman-gods', 4, 'Import warnings: Achaeus: sex not recorded as M or F, shown as male; Aesimus: sex not recorded as M or F, shown as male; Amulius: sex not recorded as M or F, shown as male; Antevorta: sex not recorded as M or F, shown as male; Aratus: sex not recorded as M or F, shown as male; Bellerophon: sex not recorded as M or F, shown as male; Brutus of Britain: sex not recorded as M or F, shown as male; Cadmus: sex not recorded as M or F, shown as male; Carmenta: sex not recorded as M or F, shown as male; Carystus.: sex not recorded as M or F, shown as male; Dardanus: sex not recorded as M or F, shown as male; Deidameia: sex not recorded as M or F, shown as male; Egeria: sex not recorded as M or F, shown as male; Electra: sex not recorded as M or F, shown as male; Endeis: sex not recorded as M or F, shown as male; Epimetheus: sex not recorded as M or F, shown as male; Erichtonius: sex not recorded as M or F, shown as male; Eurypylus: sex not recorded as M or F, shown as male; Ganymede: sex not recorded as M or F, shown as male; Gigantes: sex not recorded as M or F, shown as male; Gorgorphone: sex not recorded as M or F, shown as male; Harmonia: sex not recorded as M or F, shown as male; Hellen: sex not recorded as M or F, shown as male; Herulus: sex not recorded as M or F, shown as male; Hippe: sex not recorded as M or F, shown as male; Hyades: sex not recorded as M or F, shown as male; Icarius: sex not recorded as M or F, shown as male; II Lares: sex not recorded as M or F, shown as male; The Lares: sex not recorded as M or F, shown as male; Lavinia: sex not recorded as M or F, shown as male; Libera: sex not recorded as M or F, shown as male; Maia: sex not recorded as M or F, shown as male; Makedon: sex not recorded as M or F, shown as male; The Manes: sex not recorded as M or F, shown as male; The Minyas: sex not recorded as M or F, shown as male; Nox: sex not recorded as M or F, shown as male; Lydian nymphs: sex not recorded as M or F, shown as male; Ocyrhoe: sex not recorded as M or F, shown as male; Pallas: sex not recorded as M or F, shown as male; Panacea: sex not recorded as M or F, shown as male; Pandora: sex not recorded as M or F, shown as male; Pax: sex not recorded as M or F, shown as male; Penelope: sex not recorded as M or F, shown as male; Perimede: sex not recorded as M or F, shown as male; Perleres: sex not recorded as M or F, shown as male; Picumnus: sex not recorded as M or F, shown as male; Pleiades: sex not recorded as M or F, shown as male; Postvorta: sex not recorded as M or F, shown as male; Prometheus: sex not recorded as M or F, shown as male; Salus: sex not recorded as M or F, shown as male; Sarpedon: sex not recorded as M or F, shown as male; Sinon: sex not recorded as M or F, shown as male; 49 Other Sons: sex not recorded as M or F, shown as male; Stimula: sex not recorded as M or F, shown as male; Tenes: sex not recorded as M or F, shown as male; 3000 Rivers (Sons of Oceanus and Tethys): sex not recorded as M or F, shown as male; Thestius: sex not recorded as M or F, shown as male; Tiresias: sex not recorded as M or F, shown as male; Trivia: sex not recorded as M or F, shown as male; Tros: sex not recorded as M or F, shown as male; Unknown: sex not recorded as M or F, shown as male; Virtue: sex not recorded as M or F, shown as male; Virtus: sex not recorded as M or F, shown as male');

-- ── Houses (1) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('roman-gods', 'Roman pantheon', '#c8102e', 0);

-- ── People (322, grouped by house) ─────────────────────────────────────────────────────────────
-- Roman pantheon (322)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('roman-gods', 'jupiter', 'Jupiter', 'Roman pantheon', 'm', NULL, 0),
    ('roman-gods', 'unnamed-daughter', '(unnamed daughter)', 'Roman pantheon', 'f', NULL, 1),
    ('roman-gods', 'abrota', 'Abrota', 'Roman pantheon', 'f', NULL, 2),
    ('roman-gods', 'aceso', 'Aceso', 'Roman pantheon', 'f', NULL, 3),
    ('roman-gods', 'achaeus', 'Achaeus', 'Roman pantheon', 'm', NULL, 4),
    ('roman-gods', 'achilles', 'Achilles', 'Roman pantheon', 'm', NULL, 5),
    ('roman-gods', 'achiroe', 'Achiroe', 'Roman pantheon', 'f', NULL, 6),
    ('roman-gods', 'acis', 'Acis', 'Roman pantheon', 'm', NULL, 7),
    ('roman-gods', 'aegeus', 'Aegeus', 'Roman pantheon', 'm', NULL, 8),
    ('roman-gods', 'aegyptus', 'Aegyptus', 'Roman pantheon', 'm', NULL, 9),
    ('roman-gods', 'aeneas', 'Aeneas', 'Roman pantheon', 'm', NULL, 10),
    ('roman-gods', 'aesculapius', 'Aesculapius', 'Roman pantheon', 'm', NULL, 11),
    ('roman-gods', 'aesimus', 'Aesimus', 'Roman pantheon', 'm', NULL, 12),
    ('roman-gods', 'aglaea', 'Aglaea', 'Roman pantheon', 'f', NULL, 13),
    ('roman-gods', 'agrippa', 'Agrippa', 'Roman pantheon', 'm', NULL, 14),
    ('roman-gods', 'ajax', 'Ajax', 'Roman pantheon', 'm', NULL, 15),
    ('roman-gods', 'alba', 'Alba', 'Roman pantheon', 'm', NULL, 16),
    ('roman-gods', 'alcmene', 'Alcmene', 'Roman pantheon', 'f', NULL, 17),
    ('roman-gods', 'alexiares', 'Alexiares', 'Roman pantheon', 'm', NULL, 18),
    ('roman-gods', 'almon', 'Almon', 'Roman pantheon', 'm', NULL, 19),
    ('roman-gods', 'amata', 'Amata', 'Roman pantheon', 'f', NULL, 20),
    ('roman-gods', 'amphithea', 'Amphithea', 'Roman pantheon', 'f', NULL, 21),
    ('roman-gods', 'amulius', 'Amulius', 'Roman pantheon', 'm', NULL, 22),
    ('roman-gods', 'anchises', 'Anchises', 'Roman pantheon', 'm', NULL, 23),
    ('roman-gods', 'anicetus', 'Anicetus', 'Roman pantheon', 'm', NULL, 24),
    ('roman-gods', 'antevorta', 'Antevorta', 'Roman pantheon', 'm', NULL, 25),
    ('roman-gods', 'anticlea', 'Anticlea', 'Roman pantheon', 'f', NULL, 26),
    ('roman-gods', 'anton', 'Anton', 'Roman pantheon', 'm', NULL, 27),
    ('roman-gods', 'apollo', 'Apollo', 'Roman pantheon', 'm', NULL, 28),
    ('roman-gods', 'aquilo', 'Aquilo', 'Roman pantheon', 'm', NULL, 29),
    ('roman-gods', 'aratus', 'Aratus', 'Roman pantheon', 'm', NULL, 30),
    ('roman-gods', 'arcesius', 'Arcesius', 'Roman pantheon', 'm', NULL, 31),
    ('roman-gods', 'aricia', 'Aricia', 'Roman pantheon', 'f', NULL, 32),
    ('roman-gods', 'aristodama', 'Aristodama', 'Roman pantheon', 'f', NULL, 33),
    ('roman-gods', 'ascanius', 'Ascanius', 'Roman pantheon', 'm', NULL, 34),
    ('roman-gods', 'asopus', 'Asopus', 'Roman pantheon', 'm', NULL, 35),
    ('roman-gods', 'asteria', 'Asteria', 'Roman pantheon', 'f', NULL, 36),
    ('roman-gods', 'astraeus', 'Astraeus', 'Roman pantheon', 'm', NULL, 37),
    ('roman-gods', 'astyoche', 'Astyoche', 'Roman pantheon', 'f', NULL, 38),
    ('roman-gods', 'ate', 'Ate', 'Roman pantheon', 'f', NULL, 39),
    ('roman-gods', 'atlas', 'Atlas', 'Roman pantheon', 'm', NULL, 40),
    ('roman-gods', 'atys', 'Atys', 'Roman pantheon', 'm', NULL, 41),
    ('roman-gods', 'aurora', 'Aurora', 'Roman pantheon', 'f', NULL, 42),
    ('roman-gods', 'auster', 'Auster', 'Roman pantheon', 'm', NULL, 43),
    ('roman-gods', 'autolycus', 'Autolycus', 'Roman pantheon', 'm', NULL, 44),
    ('roman-gods', 'aventinus', 'Aventinus', 'Roman pantheon', 'm', NULL, 45),
    ('roman-gods', 'olus', 'Æolus', 'Roman pantheon', 'm', NULL, 46),
    ('roman-gods', 'bacchus', 'Bacchus', 'Roman pantheon', 'm', NULL, 47),
    ('roman-gods', 'bellerophon', 'Bellerophon', 'Roman pantheon', 'm', NULL, 48),
    ('roman-gods', 'bellona', 'Bellona', 'Roman pantheon', 'f', NULL, 49),
    ('roman-gods', 'belus', 'Belus', 'Roman pantheon', 'm', NULL, 50),
    ('roman-gods', 'bia', 'Bia', 'Roman pantheon', 'f', NULL, 51),
    ('roman-gods', 'brutus-of-britain', 'Brutus of Britain', 'Roman pantheon', 'm', NULL, 52),
    ('roman-gods', 'caca', 'Caca', 'Roman pantheon', 'f', NULL, 53),
    ('roman-gods', 'cacus', 'Cacus', 'Roman pantheon', 'm', NULL, 54),
    ('roman-gods', 'cadmus', 'Cadmus', 'Roman pantheon', 'm', NULL, 55),
    ('roman-gods', 'caelus', 'Caelus', 'Roman pantheon', 'm', NULL, 56),
    ('roman-gods', 'caliadne', 'Caliadne', 'Roman pantheon', 'f', NULL, 57),
    ('roman-gods', 'capetus', 'Capetus', 'Roman pantheon', 'm', NULL, 58),
    ('roman-gods', 'capys', 'Capys', 'Roman pantheon', 'm', NULL, 59),
    ('roman-gods', 'carmenta', 'Carmenta', 'Roman pantheon', 'f', NULL, 60),
    ('roman-gods', 'carmenta-2', 'Carmenta', 'Roman pantheon', 'm', NULL, 61),
    ('roman-gods', 'carystus', 'Carystus.', 'Roman pantheon', 'm', NULL, 62),
    ('roman-gods', 'cephalus', 'Cephalus', 'Roman pantheon', 'm', NULL, 63),
    ('roman-gods', 'ceres', 'Ceres', 'Roman pantheon', 'f', NULL, 64),
    ('roman-gods', 'chaos', 'Chaos', 'Roman pantheon', 'm', NULL, 65),
    ('roman-gods', 'chariclo', 'Chariclo', 'Roman pantheon', 'f', NULL, 66),
    ('roman-gods', 'charopus', 'Charopus', 'Roman pantheon', 'm', NULL, 67),
    ('roman-gods', 'chione', 'Chione', 'Roman pantheon', 'f', NULL, 68),
    ('roman-gods', 'chiron', 'Chiron', 'Roman pantheon', 'm', NULL, 69),
    ('roman-gods', 'chryse', 'Chryse', 'Roman pantheon', 'f', NULL, 70),
    ('roman-gods', 'cleopatra', 'Cleopatra', 'Roman pantheon', 'f', NULL, 71),
    ('roman-gods', 'clitunno', 'Clitunno', 'Roman pantheon', 'm', NULL, 72),
    ('roman-gods', 'clymene', 'Clymene', 'Roman pantheon', 'f', NULL, 73),
    ('roman-gods', 'clymene-2', 'Clymene', 'Roman pantheon', 'f', NULL, 74),
    ('roman-gods', 'clytius', 'Clytius', 'Roman pantheon', 'm', NULL, 75),
    ('roman-gods', 'coronis', 'Coronis', 'Roman pantheon', 'f', NULL, 76),
    ('roman-gods', 'cratos', 'Cratos', 'Roman pantheon', 'm', NULL, 77),
    ('roman-gods', 'creusa', 'Creusa', 'Roman pantheon', 'f', NULL, 78),
    ('roman-gods', 'crius', 'Crius', 'Roman pantheon', 'm', NULL, 79),
    ('roman-gods', 'cupid', 'Cupid', 'Roman pantheon', 'm', NULL, 80),
    ('roman-gods', 'cychreus', 'Cychreus', 'Roman pantheon', 'm', NULL, 81),
    ('roman-gods', 'cycnus', 'Cycnus', 'Roman pantheon', 'm', NULL, 82),
    ('roman-gods', 'danaus', 'Danaus', 'Roman pantheon', 'm', NULL, 83),
    ('roman-gods', 'daphne', 'Daphne', 'Roman pantheon', 'f', NULL, 84),
    ('roman-gods', 'dardanus', 'Dardanus', 'Roman pantheon', 'm', NULL, 85),
    ('roman-gods', 'decima', 'Decima', 'Roman pantheon', 'f', NULL, 86),
    ('roman-gods', 'deianira', 'Deianira', 'Roman pantheon', 'f', NULL, 87),
    ('roman-gods', 'deidameia', 'Deidameia', 'Roman pantheon', 'm', NULL, 88),
    ('roman-gods', 'deidamia', 'Deidamia', 'Roman pantheon', 'f', NULL, 89),
    ('roman-gods', 'deioneus', 'Deioneus', 'Roman pantheon', 'm', NULL, 90),
    ('roman-gods', 'deliades', 'Deliades', 'Roman pantheon', 'm', NULL, 91),
    ('roman-gods', 'deucalion', 'Deucalion', 'Roman pantheon', 'm', NULL, 92),
    ('roman-gods', 'deucalion-2', 'Deucalion', 'Roman pantheon', 'm', NULL, 93),
    ('roman-gods', 'diana', 'Diana', 'Roman pantheon', 'f', NULL, 94),
    ('roman-gods', 'dione', 'Dione', 'Roman pantheon', 'f', NULL, 95),
    ('roman-gods', 'discordia', 'Discordia', 'Roman pantheon', 'f', NULL, 96),
    ('roman-gods', 'discordia-2', 'Discordia', 'Roman pantheon', 'f', NULL, 97),
    ('roman-gods', 'dolops', 'Dolops', 'Roman pantheon', 'm', NULL, 98),
    ('roman-gods', 'doris', 'Doris', 'Roman pantheon', 'f', NULL, 99),
    ('roman-gods', 'dorus', 'Dorus', 'Roman pantheon', 'm', NULL, 100),
    ('roman-gods', 'egeria', 'Egeria', 'Roman pantheon', 'm', NULL, 101),
    ('roman-gods', 'eileithya', 'Eileithya', 'Roman pantheon', 'f', NULL, 102),
    ('roman-gods', 'electra', 'Electra', 'Roman pantheon', 'm', NULL, 103),
    ('roman-gods', 'endeis', 'Endeis', 'Roman pantheon', 'm', NULL, 104),
    ('roman-gods', 'eos', 'Eos', 'Roman pantheon', 'f', NULL, 105),
    ('roman-gods', 'epimetheus', 'Epimetheus', 'Roman pantheon', 'm', NULL, 106),
    ('roman-gods', 'epione', 'Epione', 'Roman pantheon', 'f', NULL, 107),
    ('roman-gods', 'erichtonius', 'Erichtonius', 'Roman pantheon', 'm', NULL, 108),
    ('roman-gods', 'eros', 'Eros', 'Roman pantheon', 'f', NULL, 109),
    ('roman-gods', 'eurybia', 'Eurybia', 'Roman pantheon', 'f', NULL, 110),
    ('roman-gods', 'eurynome', 'Eurynome', 'Roman pantheon', 'f', NULL, 111),
    ('roman-gods', 'eurypylus', 'Eurypylus', 'Roman pantheon', 'm', NULL, 112),
    ('roman-gods', 'evander', 'Evander', 'Roman pantheon', 'm', NULL, 113),
    ('roman-gods', 'everes', 'Everes', 'Roman pantheon', 'm', NULL, 114),
    ('roman-gods', 'fama', 'Fama', 'Roman pantheon', 'm', NULL, 115),
    ('roman-gods', 'fauna', 'Fauna', 'Roman pantheon', 'f', NULL, 116),
    ('roman-gods', 'faunus', 'Faunus', 'Roman pantheon', 'm', NULL, 117),
    ('roman-gods', 'faustulus', 'Faustulus', 'Roman pantheon', 'm', NULL, 118),
    ('roman-gods', 'favonius', 'Favonius', 'Roman pantheon', 'm', NULL, 119),
    ('roman-gods', 'feronia', 'Feronia', 'Roman pantheon', 'f', NULL, 120),
    ('roman-gods', 'fontus', 'Fontus', 'Roman pantheon', 'm', NULL, 121),
    ('roman-gods', 'ganymede', 'Ganymede', 'Roman pantheon', 'm', NULL, 122),
    ('roman-gods', 'gigantes', 'Gigantes', 'Roman pantheon', 'm', NULL, 123),
    ('roman-gods', 'glaucus', 'Glaucus', 'Roman pantheon', 'm', NULL, 124),
    ('roman-gods', 'glaucus-2', 'Glaucus', 'Roman pantheon', 'm', NULL, 125),
    ('roman-gods', 'gorgorphone', 'Gorgorphone', 'Roman pantheon', 'm', NULL, 126),
    ('roman-gods', 'graecus', 'Graecus', 'Roman pantheon', 'm', NULL, 127),
    ('roman-gods', 'harmonia', 'Harmonia', 'Roman pantheon', 'm', NULL, 128),
    ('roman-gods', 'helen', 'Helen', 'Roman pantheon', 'f', NULL, 129),
    ('roman-gods', 'hellen', 'Hellen', 'Roman pantheon', 'm', NULL, 130),
    ('roman-gods', 'hemithea', 'Hemithea', 'Roman pantheon', 'f', NULL, 131),
    ('roman-gods', 'hercules', 'Hercules', 'Roman pantheon', 'm', NULL, 132),
    ('roman-gods', 'hermione', 'Hermione', 'Roman pantheon', 'f', NULL, 133),
    ('roman-gods', 'hermus', 'Hermus', 'Roman pantheon', 'm', NULL, 134),
    ('roman-gods', 'hermus-2', 'Hermus', 'Roman pantheon', 'm', NULL, 135),
    ('roman-gods', 'hersilia', 'Hersilia', 'Roman pantheon', 'f', NULL, 136),
    ('roman-gods', 'herulus', 'Herulus', 'Roman pantheon', 'm', NULL, 137),
    ('roman-gods', 'hesione', 'Hesione', 'Roman pantheon', 'f', NULL, 138),
    ('roman-gods', 'hicetaon', 'Hicetaon', 'Roman pantheon', 'm', NULL, 139),
    ('roman-gods', 'hippasus', 'Hippasus', 'Roman pantheon', 'm', NULL, 140),
    ('roman-gods', 'hippe', 'Hippe', 'Roman pantheon', 'm', NULL, 141),
    ('roman-gods', 'honos', 'Honos', 'Roman pantheon', 'm', NULL, 142),
    ('roman-gods', 'hyades', 'Hyades', 'Roman pantheon', 'm', NULL, 143),
    ('roman-gods', 'hyperion', 'Hyperion', 'Roman pantheon', 'm', NULL, 144),
    ('roman-gods', 'hypermnestra', 'Hypermnestra', 'Roman pantheon', 'f', NULL, 145),
    ('roman-gods', 'iapetus', 'Iapetus', 'Roman pantheon', 'm', NULL, 146),
    ('roman-gods', 'iaso', 'Iaso', 'Roman pantheon', 'f', NULL, 147),
    ('roman-gods', 'icarius', 'Icarius', 'Roman pantheon', 'm', NULL, 148),
    ('roman-gods', 'ilus', 'Ilus', 'Roman pantheon', 'm', NULL, 149),
    ('roman-gods', 'iphiclus', 'Iphiclus', 'Roman pantheon', 'm', NULL, 150),
    ('roman-gods', 'iustitia', 'Iustitia', 'Roman pantheon', 'f', NULL, 151),
    ('roman-gods', 'janus', 'Janus', 'Roman pantheon', 'm', NULL, 152),
    ('roman-gods', 'juno', 'Juno', 'Roman pantheon', 'f', NULL, 153),
    ('roman-gods', 'justitia', 'Justitia', 'Roman pantheon', 'f', NULL, 154),
    ('roman-gods', 'juturna', 'Juturna', 'Roman pantheon', 'f', NULL, 155),
    ('roman-gods', 'juventas', 'Juventas', 'Roman pantheon', 'f', NULL, 156),
    ('roman-gods', 'ladon', 'Ladon', 'Roman pantheon', 'm', NULL, 157),
    ('roman-gods', 'laertes', 'Laertes', 'Roman pantheon', 'm', NULL, 158),
    ('roman-gods', 'lampus', 'Lampus', 'Roman pantheon', 'm', NULL, 159),
    ('roman-gods', 'laodamia', 'Laodamia', 'Roman pantheon', 'f', NULL, 160),
    ('roman-gods', 'laomedon', 'Laomedon', 'Roman pantheon', 'm', NULL, 161),
    ('roman-gods', 'lara', 'Lara', 'Roman pantheon', 'f', NULL, 162),
    ('roman-gods', 'acca-larentia', 'Acca Larentia', 'Roman pantheon', 'f', NULL, 163),
    ('roman-gods', 'lares-i', 'Lares I', 'Roman pantheon', 'm', NULL, 164),
    ('roman-gods', 'lares-ii', 'Lares II', 'Roman pantheon', 'm', NULL, 165),
    ('roman-gods', 'the-lares', 'The Lares', 'Roman pantheon', 'm', NULL, 166),
    ('roman-gods', 'latinus', 'Latinus', 'Roman pantheon', 'm', NULL, 167),
    ('roman-gods', 'latinus-2', 'Latinus', 'Roman pantheon', 'm', NULL, 168),
    ('roman-gods', 'latona', 'Latona', 'Roman pantheon', 'f', NULL, 169),
    ('roman-gods', 'lavinia', 'Lavinia', 'Roman pantheon', 'm', NULL, 170),
    ('roman-gods', 'leda', 'Leda', 'Roman pantheon', 'f', NULL, 171),
    ('roman-gods', 'leucippe', 'Leucippe', 'Roman pantheon', 'f', NULL, 172),
    ('roman-gods', 'libera', 'Libera', 'Roman pantheon', 'm', NULL, 173),
    ('roman-gods', 'lucifer', 'Lucifer', 'Roman pantheon', 'm', NULL, 174),
    ('roman-gods', 'luna', 'Luna', 'Roman pantheon', 'f', NULL, 175),
    ('roman-gods', 'lycus', 'Lycus', 'Roman pantheon', 'm', NULL, 176),
    ('roman-gods', 'lynceus', 'Lynceus', 'Roman pantheon', 'm', NULL, 177),
    ('roman-gods', 'machaon', 'Machaon', 'Roman pantheon', 'm', NULL, 178),
    ('roman-gods', 'magnetas', 'Magnetas', 'Roman pantheon', 'm', NULL, 179),
    ('roman-gods', 'maia', 'Maia', 'Roman pantheon', 'm', NULL, 180),
    ('roman-gods', 'makedon', 'Makedon', 'Roman pantheon', 'm', NULL, 181),
    ('roman-gods', 'the-manes', 'The Manes', 'Roman pantheon', 'm', NULL, 182),
    ('roman-gods', 'mania', 'Mania', 'Roman pantheon', 'f', NULL, 183),
    ('roman-gods', 'mantus', 'Mantus', 'Roman pantheon', 'm', NULL, 184),
    ('roman-gods', 'marica', 'Marica', 'Roman pantheon', 'f', NULL, 185),
    ('roman-gods', 'mars', 'Mars', 'Roman pantheon', 'm', NULL, 186),
    ('roman-gods', 'meditrina', 'Meditrina', 'Roman pantheon', 'f', NULL, 187),
    ('roman-gods', 'medusa', 'Medusa', 'Roman pantheon', 'f', NULL, 188),
    ('roman-gods', 'megara', 'Megara', 'Roman pantheon', 'f', NULL, 189),
    ('roman-gods', 'melanippus', 'Melanippus', 'Roman pantheon', 'm', NULL, 190),
    ('roman-gods', 'menelaus', 'Menelaus', 'Roman pantheon', 'm', NULL, 191),
    ('roman-gods', 'mercury', 'Mercury', 'Roman pantheon', 'm', NULL, 192),
    ('roman-gods', 'metis', 'Metis', 'Roman pantheon', 'f', NULL, 193),
    ('roman-gods', 'metope', 'Metope', 'Roman pantheon', 'f', NULL, 194),
    ('roman-gods', 'minerva', 'Minerva', 'Roman pantheon', 'f', NULL, 195),
    ('roman-gods', 'minyas', 'Minyas', 'Roman pantheon', 'm', NULL, 196),
    ('roman-gods', 'the-minyas', 'The Minyas', 'Roman pantheon', 'm', NULL, 197),
    ('roman-gods', 'moneta', 'Moneta', 'Roman pantheon', 'f', NULL, 198),
    ('roman-gods', 'mors', 'Mors', 'Roman pantheon', 'm', NULL, 199),
    ('roman-gods', 'morta', 'Morta', 'Roman pantheon', 'f', NULL, 200),
    ('roman-gods', 'neoptolemus', 'Neoptolemus', 'Roman pantheon', 'm', NULL, 201),
    ('roman-gods', 'neptune', 'Neptune', 'Roman pantheon', 'm', NULL, 202),
    ('roman-gods', 'neures', 'Neures', 'Roman pantheon', 'm', NULL, 203),
    ('roman-gods', 'nireus', 'Nireus', 'Roman pantheon', 'm', NULL, 204),
    ('roman-gods', 'nisos', 'Nisos', 'Roman pantheon', 'm', NULL, 205),
    ('roman-gods', 'nona', 'Nona', 'Roman pantheon', 'f', NULL, 206),
    ('roman-gods', 'nox', 'Nox', 'Roman pantheon', 'm', NULL, 207),
    ('roman-gods', 'numitor', 'Numitor', 'Roman pantheon', 'm', NULL, 208),
    ('roman-gods', 'lydian-nymphs', 'Lydian nymphs', 'Roman pantheon', 'm', NULL, 209),
    ('roman-gods', 'oceanus', 'Oceanus', 'Roman pantheon', 'm', NULL, 210),
    ('roman-gods', 'ocyrhoe', 'Ocyrhoe', 'Roman pantheon', 'm', NULL, 211),
    ('roman-gods', 'oebalus', 'Oebalus', 'Roman pantheon', 'm', NULL, 212),
    ('roman-gods', 'ops', 'Ops', 'Roman pantheon', 'f', NULL, 213),
    ('roman-gods', 'orion', 'Orion', 'Roman pantheon', 'm', NULL, 214),
    ('roman-gods', 'orseis', 'Orseis', 'Roman pantheon', 'f', NULL, 215),
    ('roman-gods', 'pallas', 'Pallas', 'Roman pantheon', 'm', NULL, 216),
    ('roman-gods', 'pallas-2', 'Pallas', 'Roman pantheon', 'm', NULL, 217),
    ('roman-gods', 'pallas-3', 'Pallas', 'Roman pantheon', 'm', NULL, 218),
    ('roman-gods', 'panacea', 'Panacea', 'Roman pantheon', 'm', NULL, 219),
    ('roman-gods', 'pandion-ii', 'Pandion II', 'Roman pantheon', 'm', NULL, 220),
    ('roman-gods', 'pandora', 'Pandora', 'Roman pantheon', 'm', NULL, 221),
    ('roman-gods', 'pandora-2', 'Pandora', 'Roman pantheon', 'f', NULL, 222),
    ('roman-gods', 'pax', 'Pax', 'Roman pantheon', 'm', NULL, 223),
    ('roman-gods', 'pegasus', 'Pegasus', 'Roman pantheon', 'm', NULL, 224),
    ('roman-gods', 'peleus', 'Peleus', 'Roman pantheon', 'm', NULL, 225),
    ('roman-gods', 'penelope', 'Penelope', 'Roman pantheon', 'm', NULL, 226),
    ('roman-gods', 'penia', 'Penia', 'Roman pantheon', 'f', NULL, 227),
    ('roman-gods', 'periboea', 'Periboea', 'Roman pantheon', 'f', NULL, 228),
    ('roman-gods', 'perimede', 'Perimede', 'Roman pantheon', 'm', NULL, 229),
    ('roman-gods', 'perleres', 'Perleres', 'Roman pantheon', 'm', NULL, 230),
    ('roman-gods', 'philyra', 'Philyra', 'Roman pantheon', 'f', NULL, 231),
    ('roman-gods', 'phlegyas', 'Phlegyas', 'Roman pantheon', 'm', NULL, 232),
    ('roman-gods', 'phoebe', 'Phoebe', 'Roman pantheon', 'f', NULL, 233),
    ('roman-gods', 'phylacus', 'Phylacus', 'Roman pantheon', 'm', NULL, 234),
    ('roman-gods', 'picumnus', 'Picumnus', 'Roman pantheon', 'm', NULL, 235),
    ('roman-gods', 'pleiades', 'Pleiades', 'Roman pantheon', 'm', NULL, 236),
    ('roman-gods', 'pluto', 'Pluto', 'Roman pantheon', 'm', NULL, 237),
    ('roman-gods', 'podalirius', 'Podalirius', 'Roman pantheon', 'm', NULL, 238),
    ('roman-gods', 'polus', 'Polus', 'Roman pantheon', 'm', NULL, 239),
    ('roman-gods', 'polydueces', 'Polydueces', 'Roman pantheon', 'm', NULL, 240),
    ('roman-gods', 'polyphemus', 'Polyphemus', 'Roman pantheon', 'm', NULL, 241),
    ('roman-gods', 'polyxo', 'Polyxo', 'Roman pantheon', 'f', NULL, 242),
    ('roman-gods', 'pomona', 'Pomona', 'Roman pantheon', 'f', NULL, 243),
    ('roman-gods', 'pontus', 'Pontus', 'Roman pantheon', 'm', NULL, 244),
    ('roman-gods', 'porus', 'Porus', 'Roman pantheon', 'm', NULL, 245),
    ('roman-gods', 'postvorta', 'Postvorta', 'Roman pantheon', 'm', NULL, 246),
    ('roman-gods', 'priam', 'Priam', 'Roman pantheon', 'm', NULL, 247),
    ('roman-gods', 'procas', 'Procas', 'Roman pantheon', 'm', NULL, 248),
    ('roman-gods', 'proclia', 'Proclia', 'Roman pantheon', 'f', NULL, 249),
    ('roman-gods', 'prometheus', 'Prometheus', 'Roman pantheon', 'm', NULL, 250),
    ('roman-gods', 'prometheus-2', 'Prometheus', 'Roman pantheon', 'm', NULL, 251),
    ('roman-gods', 'pronoia', 'Pronoia', 'Roman pantheon', 'f', NULL, 252),
    ('roman-gods', 'proserpina', 'Proserpina', 'Roman pantheon', 'f', NULL, 253),
    ('roman-gods', 'psyche', 'Psyche', 'Roman pantheon', 'f', NULL, 254),
    ('roman-gods', 'pyrrha', 'Pyrrha', 'Roman pantheon', 'f', NULL, 255),
    ('roman-gods', 'pyrrha-2', 'Pyrrha', 'Roman pantheon', 'f', NULL, 256),
    ('roman-gods', 'remus', 'Remus', 'Roman pantheon', 'm', NULL, 257),
    ('roman-gods', 'robigo', 'Robigo', 'Roman pantheon', 'f', NULL, 258),
    ('roman-gods', 'robigus', 'Robigus', 'Roman pantheon', 'm', NULL, 259),
    ('roman-gods', 'kings-of-rome', 'Kings of Rome', 'Roman pantheon', 'm', NULL, 260),
    ('roman-gods', 'romulus', 'Romulus', 'Roman pantheon', 'm', NULL, 261),
    ('roman-gods', 'salacia', 'Salacia', 'Roman pantheon', 'f', NULL, 262),
    ('roman-gods', 'salamis', 'Salamis', 'Roman pantheon', 'f', NULL, 263),
    ('roman-gods', 'salus', 'Salus', 'Roman pantheon', 'm', NULL, 264),
    ('roman-gods', 'sarpedon', 'Sarpedon', 'Roman pantheon', 'm', NULL, 265),
    ('roman-gods', 'saturn', 'Saturn', 'Roman pantheon', 'm', NULL, 266),
    ('roman-gods', 'rhea-silvia', 'Rhea Silvia', 'Roman pantheon', 'f', NULL, 267),
    ('roman-gods', 'silvius', 'Silvius', 'Roman pantheon', 'm', NULL, 268),
    ('roman-gods', 'silvius-2', 'Silvius', 'Roman pantheon', 'm', NULL, 269),
    ('roman-gods', 'aeneas-silvius', 'Aeneas Silvius', 'Roman pantheon', 'm', NULL, 270),
    ('roman-gods', 'latinus-silvius', 'Latinus Silvius', 'Roman pantheon', 'm', NULL, 271),
    ('roman-gods', 'romulus-silvius', 'Romulus Silvius', 'Roman pantheon', 'm', NULL, 272),
    ('roman-gods', 'tiberinus-silvius', 'Tiberinus Silvius', 'Roman pantheon', 'm', NULL, 273),
    ('roman-gods', 'sinon', 'Sinon', 'Roman pantheon', 'm', NULL, 274),
    ('roman-gods', 'sisyphus', 'Sisyphus', 'Roman pantheon', 'm', NULL, 275),
    ('roman-gods', 'sol', 'Sol', 'Roman pantheon', 'm', NULL, 276),
    ('roman-gods', 'somnus', 'Somnus', 'Roman pantheon', 'm', NULL, 277),
    ('roman-gods', 'sons', 'Sons', 'Roman pantheon', 'm', NULL, 278),
    ('roman-gods', 'statanus', 'Statanus', 'Roman pantheon', 'm', NULL, 279),
    ('roman-gods', 'statina', 'Statina', 'Roman pantheon', 'f', NULL, 280),
    ('roman-gods', 'stilbe', 'Stilbe', 'Roman pantheon', 'f', NULL, 281),
    ('roman-gods', 'stimula', 'Stimula', 'Roman pantheon', 'm', NULL, 282),
    ('roman-gods', 'strymo', 'Strymo', 'Roman pantheon', 'f', NULL, 283),
    ('roman-gods', 'symaethis', 'Symaethis', 'Roman pantheon', 'f', NULL, 284),
    ('roman-gods', 'telamon', 'Telamon', 'Roman pantheon', 'm', NULL, 285),
    ('roman-gods', 'telemachus', 'Telemachus', 'Roman pantheon', 'm', NULL, 286),
    ('roman-gods', 'telephus', 'Telephus', 'Roman pantheon', 'm', NULL, 287),
    ('roman-gods', 'telesphorus', 'Telesphorus', 'Roman pantheon', 'm', NULL, 288),
    ('roman-gods', 'tellus', 'Tellus', 'Roman pantheon', 'f', NULL, 289),
    ('roman-gods', 'tenes', 'Tenes', 'Roman pantheon', 'm', NULL, 290),
    ('roman-gods', 'tethys', 'Tethys)', 'Roman pantheon', 'm', NULL, 291),
    ('roman-gods', 'tethys-2', 'Tethys', 'Roman pantheon', 'f', NULL, 292),
    ('roman-gods', 'teucer', 'Teucer', 'Roman pantheon', 'm', NULL, 293),
    ('roman-gods', 'thea', 'Thea', 'Roman pantheon', 'f', NULL, 294),
    ('roman-gods', 'thestius', 'Thestius', 'Roman pantheon', 'm', NULL, 295),
    ('roman-gods', 'thetis', 'Thetis', 'Roman pantheon', 'f', NULL, 296),
    ('roman-gods', 'tiberinus', 'Tiberinus', 'Roman pantheon', 'm', NULL, 297),
    ('roman-gods', 'tiresias', 'Tiresias', 'Roman pantheon', 'm', NULL, 298),
    ('roman-gods', 'tithonus', 'Tithonus', 'Roman pantheon', 'm', NULL, 299),
    ('roman-gods', 'triton', 'Triton', 'Roman pantheon', 'm', NULL, 300),
    ('roman-gods', 'trivia', 'Trivia', 'Roman pantheon', 'm', NULL, 301),
    ('roman-gods', 'tros', 'Tros', 'Roman pantheon', 'm', NULL, 302),
    ('roman-gods', 'turnus', 'Turnus', 'Roman pantheon', 'm', NULL, 303),
    ('roman-gods', 'ulysses', 'Ulysses', 'Roman pantheon', 'm', NULL, 304),
    ('roman-gods', 'unknown', 'Unknown', 'Roman pantheon', 'm', NULL, 305),
    ('roman-gods', 'unknown-2', 'Unknown', 'Roman pantheon', 'm', NULL, 306),
    ('roman-gods', 'unknown-3', 'Unknown', 'Roman pantheon', 'm', NULL, 307),
    ('roman-gods', 'unknown-4', 'Unknown', 'Roman pantheon', 'm', NULL, 308),
    ('roman-gods', 'venus', 'Venus', 'Roman pantheon', 'f', NULL, 309),
    ('roman-gods', 'veritas', 'Veritas', 'Roman pantheon', 'f', NULL, 310),
    ('roman-gods', 'vertumnus', 'Vertumnus', 'Roman pantheon', 'm', NULL, 311),
    ('roman-gods', 'vesta', 'Vesta', 'Roman pantheon', 'f', NULL, 312),
    ('roman-gods', 'victoria', 'Victoria', 'Roman pantheon', 'f', NULL, 313),
    ('roman-gods', 'virbius', 'Virbius', 'Roman pantheon', 'm', NULL, 314),
    ('roman-gods', 'virtue', 'Virtue', 'Roman pantheon', 'm', NULL, 315),
    ('roman-gods', 'virtus', 'Virtus', 'Roman pantheon', 'm', NULL, 316),
    ('roman-gods', 'volupta', 'Volupta', 'Roman pantheon', 'f', NULL, 317),
    ('roman-gods', 'vulcan', 'Vulcan', 'Roman pantheon', 'm', NULL, 318),
    ('roman-gods', 'vulturnus', 'Vulturnus', 'Roman pantheon', 'm', NULL, 319),
    ('roman-gods', 'xuthus', 'Xuthus', 'Roman pantheon', 'm', NULL, 320),
    ('roman-gods', 'zelus', 'Zelus', 'Roman pantheon', 'm', NULL, 321);

-- ── Families (165, each followed by its members) ───────────────────────────────────────────────
-- roman-gods-f1: (unnamed daughter) (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f1', 'unnamed-daughter', 'parent', 0);
-- roman-gods-f2: (parents unknown) → (unnamed daughter)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f2', 'unnamed-daughter', 'child', 1);
-- roman-gods-f3: (parents unknown) → Anchises
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f3', 'anchises', 'child', 2);
-- roman-gods-f4: Anchises + Venus → Aeneas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f4', 'anchises', 'parent', 3),
    ('roman-gods', 'roman-gods-f4', 'venus', 'parent', 4),
    ('roman-gods', 'roman-gods-f4', 'aeneas', 'child', 5);
-- roman-gods-f5: Numitor → Rhea Silvia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f5', 'numitor', 'parent', 6),
    ('roman-gods', 'roman-gods-f5', 'rhea-silvia', 'child', 7);
-- roman-gods-f6: Tiberinus + Rhea Silvia (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f6', 'tiberinus', 'parent', 8),
    ('roman-gods', 'roman-gods-f6', 'rhea-silvia', 'parent', 9);
-- roman-gods-f7: Aeneas + Creusa → Ascanius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f7', 'aeneas', 'parent', 10),
    ('roman-gods', 'roman-gods-f7', 'creusa', 'parent', 11),
    ('roman-gods', 'roman-gods-f7', 'ascanius', 'child', 12);
-- roman-gods-f8: (unnamed daughter) (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f8', 'unnamed-daughter', 'parent', 13);
-- roman-gods-f9: Jupiter + Dione (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f9', 'jupiter', 'parent', 14),
    ('roman-gods', 'roman-gods-f9', 'dione', 'parent', 15);
-- roman-gods-f10: Mars + Venus → Harmonia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f10', 'mars', 'parent', 16),
    ('roman-gods', 'roman-gods-f10', 'venus', 'parent', 17),
    ('roman-gods', 'roman-gods-f10', 'harmonia', 'child', 18);
-- roman-gods-f11: Vulcan + Venus → Cacus, Caca
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f11', 'vulcan', 'parent', 19),
    ('roman-gods', 'roman-gods-f11', 'venus', 'parent', 20),
    ('roman-gods', 'roman-gods-f11', 'cacus', 'child', 21),
    ('roman-gods', 'roman-gods-f11', 'caca', 'child', 22);
-- roman-gods-f12: Jupiter + Juno → Vulcan, Juventas, Eileithya, Bellona, Mars
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f12', 'jupiter', 'parent', 23),
    ('roman-gods', 'roman-gods-f12', 'juno', 'parent', 24),
    ('roman-gods', 'roman-gods-f12', 'vulcan', 'child', 25),
    ('roman-gods', 'roman-gods-f12', 'juventas', 'child', 26),
    ('roman-gods', 'roman-gods-f12', 'eileithya', 'child', 27),
    ('roman-gods', 'roman-gods-f12', 'bellona', 'child', 28),
    ('roman-gods', 'roman-gods-f12', 'mars', 'child', 29);
-- roman-gods-f13: Neoptolemus + (unnamed daughter) (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f13', FALSE, 12);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f13', 'neoptolemus', 'parent', 30),
    ('roman-gods', 'roman-gods-f13', 'unnamed-daughter', 'parent', 31);
-- roman-gods-f14: Jupiter + Discordia → Ate
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f14', FALSE, 13);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f14', 'jupiter', 'parent', 32),
    ('roman-gods', 'roman-gods-f14', 'discordia', 'parent', 33),
    ('roman-gods', 'roman-gods-f14', 'ate', 'child', 34);
-- roman-gods-f15: Hercules + Megara (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f15', FALSE, 14);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f15', 'hercules', 'parent', 35),
    ('roman-gods', 'roman-gods-f15', 'megara', 'parent', 36);
-- roman-gods-f16: Hercules + Deianira (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f16', FALSE, 15);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f16', 'hercules', 'parent', 37),
    ('roman-gods', 'roman-gods-f16', 'deianira', 'parent', 38);
-- roman-gods-f17: Hercules + Juventas → Anton, Alexiares, Anicetus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f17', FALSE, 16);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f17', 'hercules', 'parent', 39),
    ('roman-gods', 'roman-gods-f17', 'juventas', 'parent', 40),
    ('roman-gods', 'roman-gods-f17', 'anton', 'child', 41),
    ('roman-gods', 'roman-gods-f17', 'alexiares', 'child', 42),
    ('roman-gods', 'roman-gods-f17', 'anicetus', 'child', 43);
-- roman-gods-f18: Jupiter + Ceres → Proserpina
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f18', FALSE, 17);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f18', 'jupiter', 'parent', 44),
    ('roman-gods', 'roman-gods-f18', 'ceres', 'parent', 45),
    ('roman-gods', 'roman-gods-f18', 'proserpina', 'child', 46);
-- roman-gods-f19: Pluto + Proserpina (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f19', FALSE, 18);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f19', 'pluto', 'parent', 47),
    ('roman-gods', 'roman-gods-f19', 'proserpina', 'parent', 48);
-- roman-gods-f20: Saturn + Ops → Ceres, Juno, Pluto, Vesta, Jupiter, Veritas, Neptune
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f20', FALSE, 19);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f20', 'saturn', 'parent', 49),
    ('roman-gods', 'roman-gods-f20', 'ops', 'parent', 50),
    ('roman-gods', 'roman-gods-f20', 'ceres', 'child', 51),
    ('roman-gods', 'roman-gods-f20', 'juno', 'child', 52),
    ('roman-gods', 'roman-gods-f20', 'pluto', 'child', 53),
    ('roman-gods', 'roman-gods-f20', 'vesta', 'child', 54),
    ('roman-gods', 'roman-gods-f20', 'jupiter', 'child', 55),
    ('roman-gods', 'roman-gods-f20', 'veritas', 'child', 56),
    ('roman-gods', 'roman-gods-f20', 'neptune', 'child', 57);
-- roman-gods-f21: Jupiter + Alcmene → Hercules
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f21', FALSE, 20);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f21', 'jupiter', 'parent', 58),
    ('roman-gods', 'roman-gods-f21', 'alcmene', 'parent', 59),
    ('roman-gods', 'roman-gods-f21', 'hercules', 'child', 60);
-- roman-gods-f22: Alcmene (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f22', FALSE, 21);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f22', 'alcmene', 'parent', 61);
-- roman-gods-f23: Caelus + Tellus → Saturn, Ops, Polus, Crius, Hyperion, Iapetus, Thea, Justitia, Phoebe, Moneta, Fama, Gigantes, Oceanus, Tethys
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f23', FALSE, 22);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f23', 'caelus', 'parent', 62),
    ('roman-gods', 'roman-gods-f23', 'tellus', 'parent', 63),
    ('roman-gods', 'roman-gods-f23', 'saturn', 'child', 64),
    ('roman-gods', 'roman-gods-f23', 'ops', 'child', 65),
    ('roman-gods', 'roman-gods-f23', 'polus', 'child', 66),
    ('roman-gods', 'roman-gods-f23', 'crius', 'child', 67),
    ('roman-gods', 'roman-gods-f23', 'hyperion', 'child', 68),
    ('roman-gods', 'roman-gods-f23', 'iapetus', 'child', 69),
    ('roman-gods', 'roman-gods-f23', 'thea', 'child', 70),
    ('roman-gods', 'roman-gods-f23', 'justitia', 'child', 71),
    ('roman-gods', 'roman-gods-f23', 'phoebe', 'child', 72),
    ('roman-gods', 'roman-gods-f23', 'moneta', 'child', 73),
    ('roman-gods', 'roman-gods-f23', 'fama', 'child', 74),
    ('roman-gods', 'roman-gods-f23', 'gigantes', 'child', 75),
    ('roman-gods', 'roman-gods-f23', 'oceanus', 'child', 76),
    ('roman-gods', 'roman-gods-f23', 'tethys-2', 'child', 77);
-- roman-gods-f24: Neptune + Salacia → Triton
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f24', FALSE, 23);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f24', 'neptune', 'parent', 78),
    ('roman-gods', 'roman-gods-f24', 'salacia', 'parent', 79),
    ('roman-gods', 'roman-gods-f24', 'triton', 'child', 80);
-- roman-gods-f25: Neptune + Medusa → Pegasus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f25', FALSE, 24);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f25', 'neptune', 'parent', 81),
    ('roman-gods', 'roman-gods-f25', 'medusa', 'parent', 82),
    ('roman-gods', 'roman-gods-f25', 'pegasus', 'child', 83);
-- roman-gods-f26: Achilles + Deidamia → Neoptolemus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f26', FALSE, 25);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f26', 'achilles', 'parent', 84),
    ('roman-gods', 'roman-gods-f26', 'deidamia', 'parent', 85),
    ('roman-gods', 'roman-gods-f26', 'neoptolemus', 'child', 86);
-- roman-gods-f27: Peleus + Thetis → Achilles
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f27', FALSE, 26);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f27', 'peleus', 'parent', 87),
    ('roman-gods', 'roman-gods-f27', 'thetis', 'parent', 88),
    ('roman-gods', 'roman-gods-f27', 'achilles', 'child', 89);
-- roman-gods-f28: Neures + Doris → Thetis
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f28', FALSE, 27);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f28', 'neures', 'parent', 90),
    ('roman-gods', 'roman-gods-f28', 'doris', 'parent', 91),
    ('roman-gods', 'roman-gods-f28', 'thetis', 'child', 92);
-- roman-gods-f29: Pontus + Tellus → Neures
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f29', FALSE, 28);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f29', 'pontus', 'parent', 93),
    ('roman-gods', 'roman-gods-f29', 'tellus', 'parent', 94),
    ('roman-gods', 'roman-gods-f29', 'neures', 'child', 95);
-- roman-gods-f30: Oceanus + Tethys → Doris, Clitunno, Tethys), Tiberinus, Hermus, Daphne, Ladon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f30', FALSE, 29);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f30', 'oceanus', 'parent', 96),
    ('roman-gods', 'roman-gods-f30', 'tethys-2', 'parent', 97),
    ('roman-gods', 'roman-gods-f30', 'doris', 'child', 98),
    ('roman-gods', 'roman-gods-f30', 'clitunno', 'child', 99),
    ('roman-gods', 'roman-gods-f30', 'tethys', 'child', 100),
    ('roman-gods', 'roman-gods-f30', 'tiberinus', 'child', 101),
    ('roman-gods', 'roman-gods-f30', 'hermus', 'child', 102),
    ('roman-gods', 'roman-gods-f30', 'daphne', 'child', 103),
    ('roman-gods', 'roman-gods-f30', 'ladon', 'child', 104);
-- roman-gods-f31: Neoptolemus + Hermione (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f31', FALSE, 30);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f31', 'neoptolemus', 'parent', 105),
    ('roman-gods', 'roman-gods-f31', 'hermione', 'parent', 106);
-- roman-gods-f32: Menelaus + Helen → Hermione
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f32', FALSE, 31);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f32', 'menelaus', 'parent', 107),
    ('roman-gods', 'roman-gods-f32', 'helen', 'parent', 108),
    ('roman-gods', 'roman-gods-f32', 'hermione', 'child', 109);
-- roman-gods-f33: Jupiter + Leda → Helen, Polydueces
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f33', FALSE, 32);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f33', 'jupiter', 'parent', 110),
    ('roman-gods', 'roman-gods-f33', 'leda', 'parent', 111),
    ('roman-gods', 'roman-gods-f33', 'helen', 'child', 112),
    ('roman-gods', 'roman-gods-f33', 'polydueces', 'child', 113);
-- roman-gods-f34: Leda (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f34', FALSE, 33);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f34', 'leda', 'parent', 114);
-- roman-gods-f35: Discordia (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f35', FALSE, 34);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f35', 'discordia', 'parent', 115);
-- roman-gods-f36: Jupiter + Metis → Minerva, Porus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f36', FALSE, 35);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f36', 'jupiter', 'parent', 116),
    ('roman-gods', 'roman-gods-f36', 'metis', 'parent', 117),
    ('roman-gods', 'roman-gods-f36', 'minerva', 'child', 118),
    ('roman-gods', 'roman-gods-f36', 'porus', 'child', 119);
-- roman-gods-f37: Jupiter + Latona → Apollo, Diana
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f37', FALSE, 36);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f37', 'jupiter', 'parent', 120),
    ('roman-gods', 'roman-gods-f37', 'latona', 'parent', 121),
    ('roman-gods', 'roman-gods-f37', 'apollo', 'child', 122),
    ('roman-gods', 'roman-gods-f37', 'diana', 'child', 123);
-- roman-gods-f38: Polus + Phoebe → Latona, Asteria
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f38', FALSE, 37);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f38', 'polus', 'parent', 124),
    ('roman-gods', 'roman-gods-f38', 'phoebe', 'parent', 125),
    ('roman-gods', 'roman-gods-f38', 'latona', 'child', 126),
    ('roman-gods', 'roman-gods-f38', 'asteria', 'child', 127);
-- roman-gods-f39: Iapetus + Clymene → Atlas, Epimetheus, Prometheus, Prometheus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f39', FALSE, 38);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f39', 'iapetus', 'parent', 128),
    ('roman-gods', 'roman-gods-f39', 'clymene', 'parent', 129),
    ('roman-gods', 'roman-gods-f39', 'atlas', 'child', 130),
    ('roman-gods', 'roman-gods-f39', 'epimetheus', 'child', 131),
    ('roman-gods', 'roman-gods-f39', 'prometheus', 'child', 132),
    ('roman-gods', 'roman-gods-f39', 'prometheus-2', 'child', 133);
-- roman-gods-f40: Atlas → Pleiades, Hyades
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f40', FALSE, 39);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f40', 'atlas', 'parent', 134),
    ('roman-gods', 'roman-gods-f40', 'pleiades', 'child', 135),
    ('roman-gods', 'roman-gods-f40', 'hyades', 'child', 136);
-- roman-gods-f41: Epimetheus + Pandora → Pyrrha
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f41', FALSE, 40);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f41', 'epimetheus', 'parent', 137),
    ('roman-gods', 'roman-gods-f41', 'pandora', 'parent', 138),
    ('roman-gods', 'roman-gods-f41', 'pyrrha', 'child', 139);
-- roman-gods-f42: Deucalion + Pyrrha → Hellen
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f42', FALSE, 41);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f42', 'deucalion', 'parent', 140),
    ('roman-gods', 'roman-gods-f42', 'pyrrha', 'parent', 141),
    ('roman-gods', 'roman-gods-f42', 'hellen', 'child', 142);
-- roman-gods-f43: Hellen → Æolus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f43', FALSE, 42);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f43', 'hellen', 'parent', 143),
    ('roman-gods', 'roman-gods-f43', 'olus', 'child', 144);
-- roman-gods-f44: Perleres + Gorgorphone → Deidameia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f44', FALSE, 43);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f44', 'perleres', 'parent', 145),
    ('roman-gods', 'roman-gods-f44', 'gorgorphone', 'parent', 146),
    ('roman-gods', 'roman-gods-f44', 'deidameia', 'child', 147);
-- roman-gods-f45: Oebalus + Gorgorphone → Icarius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f45', FALSE, 44);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f45', 'oebalus', 'parent', 148),
    ('roman-gods', 'roman-gods-f45', 'gorgorphone', 'parent', 149),
    ('roman-gods', 'roman-gods-f45', 'icarius', 'child', 150);
-- roman-gods-f46: Icarius → Penelope
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f46', FALSE, 45);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f46', 'icarius', 'parent', 151),
    ('roman-gods', 'roman-gods-f46', 'penelope', 'child', 152);
-- roman-gods-f47: Deidameia → Thestius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f47', FALSE, 46);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f47', 'deidameia', 'parent', 153),
    ('roman-gods', 'roman-gods-f47', 'thestius', 'child', 154);
-- roman-gods-f48: Thestius → Leda
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f48', FALSE, 47);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f48', 'thestius', 'parent', 155),
    ('roman-gods', 'roman-gods-f48', 'leda', 'child', 156);
-- roman-gods-f49: Ulysses + Penelope → Telemachus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f49', FALSE, 48);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f49', 'ulysses', 'parent', 157),
    ('roman-gods', 'roman-gods-f49', 'penelope', 'parent', 158),
    ('roman-gods', 'roman-gods-f49', 'telemachus', 'child', 159);
-- roman-gods-f50: Pleiades → Electra, Maia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f50', FALSE, 49);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f50', 'pleiades', 'parent', 160),
    ('roman-gods', 'roman-gods-f50', 'electra', 'child', 161),
    ('roman-gods', 'roman-gods-f50', 'maia', 'child', 162);
-- roman-gods-f51: Electra + Jupiter → Dardanus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f51', FALSE, 50);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f51', 'electra', 'parent', 163),
    ('roman-gods', 'roman-gods-f51', 'jupiter', 'parent', 164),
    ('roman-gods', 'roman-gods-f51', 'dardanus', 'child', 165);
-- roman-gods-f52: Dardanus → Erichtonius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f52', FALSE, 51);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f52', 'dardanus', 'parent', 166),
    ('roman-gods', 'roman-gods-f52', 'erichtonius', 'child', 167);
-- roman-gods-f53: Erichtonius → Tros
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f53', FALSE, 52);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f53', 'erichtonius', 'parent', 168),
    ('roman-gods', 'roman-gods-f53', 'tros', 'child', 169);
-- roman-gods-f54: Tros → Ganymede, Ilus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f54', FALSE, 53);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f54', 'tros', 'parent', 170),
    ('roman-gods', 'roman-gods-f54', 'ganymede', 'child', 171),
    ('roman-gods', 'roman-gods-f54', 'ilus', 'child', 172);
-- roman-gods-f55: Jupiter + Maia → Mercury
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f55', FALSE, 54);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f55', 'jupiter', 'parent', 173),
    ('roman-gods', 'roman-gods-f55', 'maia', 'parent', 174),
    ('roman-gods', 'roman-gods-f55', 'mercury', 'child', 175);
-- roman-gods-f56: Harmonia + Cadmus → Stimula
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f56', FALSE, 55);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f56', 'harmonia', 'parent', 176),
    ('roman-gods', 'roman-gods-f56', 'cadmus', 'parent', 177),
    ('roman-gods', 'roman-gods-f56', 'stimula', 'child', 178);
-- roman-gods-f57: Stimula → Bacchus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f57', FALSE, 56);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f57', 'stimula', 'parent', 179),
    ('roman-gods', 'roman-gods-f57', 'bacchus', 'child', 180);
-- roman-gods-f58: Bacchus + Ceres → Libera
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f58', FALSE, 57);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f58', 'bacchus', 'parent', 181),
    ('roman-gods', 'roman-gods-f58', 'ceres', 'parent', 182),
    ('roman-gods', 'roman-gods-f58', 'libera', 'child', 183);
-- roman-gods-f59: Apollo + Coronis → Aesculapius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f59', FALSE, 58);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f59', 'apollo', 'parent', 184),
    ('roman-gods', 'roman-gods-f59', 'coronis', 'parent', 185),
    ('roman-gods', 'roman-gods-f59', 'aesculapius', 'child', 186);
-- roman-gods-f60: Hyperion + Thea → Aurora, Sol, Luna, Eos
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f60', FALSE, 59);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f60', 'hyperion', 'parent', 187),
    ('roman-gods', 'roman-gods-f60', 'thea', 'parent', 188),
    ('roman-gods', 'roman-gods-f60', 'aurora', 'child', 189),
    ('roman-gods', 'roman-gods-f60', 'sol', 'child', 190),
    ('roman-gods', 'roman-gods-f60', 'luna', 'child', 191),
    ('roman-gods', 'roman-gods-f60', 'eos', 'child', 192);
-- roman-gods-f61: Astraeus + Aurora → Aquilo, Auster, Vulturnus, Favonius, Lucifer
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f61', FALSE, 60);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f61', 'astraeus', 'parent', 193),
    ('roman-gods', 'roman-gods-f61', 'aurora', 'parent', 194),
    ('roman-gods', 'roman-gods-f61', 'aquilo', 'child', 195),
    ('roman-gods', 'roman-gods-f61', 'auster', 'child', 196),
    ('roman-gods', 'roman-gods-f61', 'vulturnus', 'child', 197),
    ('roman-gods', 'roman-gods-f61', 'favonius', 'child', 198),
    ('roman-gods', 'roman-gods-f61', 'lucifer', 'child', 199);
-- roman-gods-f62: Mars + Bellona (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f62', FALSE, 61);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f62', 'mars', 'parent', 200),
    ('roman-gods', 'roman-gods-f62', 'bellona', 'parent', 201);
-- roman-gods-f63: Jupiter + Venus → Cupid
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f63', FALSE, 62);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f63', 'jupiter', 'parent', 202),
    ('roman-gods', 'roman-gods-f63', 'venus', 'parent', 203),
    ('roman-gods', 'roman-gods-f63', 'cupid', 'child', 204);
-- roman-gods-f64: Cupid + Psyche → Volupta
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f64', FALSE, 63);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f64', 'cupid', 'parent', 205),
    ('roman-gods', 'roman-gods-f64', 'psyche', 'parent', 206),
    ('roman-gods', 'roman-gods-f64', 'volupta', 'child', 207);
-- roman-gods-f65: Chaos → Tellus, Nox
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f65', FALSE, 64);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f65', 'chaos', 'parent', 208),
    ('roman-gods', 'roman-gods-f65', 'tellus', 'child', 209),
    ('roman-gods', 'roman-gods-f65', 'nox', 'child', 210);
-- roman-gods-f66: Jupiter + Iustitia → Pax
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f66', FALSE, 65);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f66', 'jupiter', 'parent', 211),
    ('roman-gods', 'roman-gods-f66', 'iustitia', 'parent', 212),
    ('roman-gods', 'roman-gods-f66', 'pax', 'child', 213);
-- roman-gods-f67: Aesculapius + Epione → Salus, Meditrina, Panacea, Iaso, Aceso, Aglaea, Machaon, Podalirius, Telesphorus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f67', FALSE, 66);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f67', 'aesculapius', 'parent', 214),
    ('roman-gods', 'roman-gods-f67', 'epione', 'parent', 215),
    ('roman-gods', 'roman-gods-f67', 'salus', 'child', 216),
    ('roman-gods', 'roman-gods-f67', 'meditrina', 'child', 217),
    ('roman-gods', 'roman-gods-f67', 'panacea', 'child', 218),
    ('roman-gods', 'roman-gods-f67', 'iaso', 'child', 219),
    ('roman-gods', 'roman-gods-f67', 'aceso', 'child', 220),
    ('roman-gods', 'roman-gods-f67', 'aglaea', 'child', 221),
    ('roman-gods', 'roman-gods-f67', 'machaon', 'child', 222),
    ('roman-gods', 'roman-gods-f67', 'podalirius', 'child', 223),
    ('roman-gods', 'roman-gods-f67', 'telesphorus', 'child', 224);
-- roman-gods-f68: Nox → Mors, Somnus, Discordia, Decima, Morta, Nona
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f68', FALSE, 67);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f68', 'nox', 'parent', 225),
    ('roman-gods', 'roman-gods-f68', 'mors', 'child', 226),
    ('roman-gods', 'roman-gods-f68', 'somnus', 'child', 227),
    ('roman-gods', 'roman-gods-f68', 'discordia-2', 'child', 228),
    ('roman-gods', 'roman-gods-f68', 'decima', 'child', 229),
    ('roman-gods', 'roman-gods-f68', 'morta', 'child', 230),
    ('roman-gods', 'roman-gods-f68', 'nona', 'child', 231);
-- roman-gods-f69: Mercury + Carmenta → Faunus, Evander
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f69', FALSE, 68);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f69', 'mercury', 'parent', 232),
    ('roman-gods', 'roman-gods-f69', 'carmenta', 'parent', 233),
    ('roman-gods', 'roman-gods-f69', 'faunus', 'child', 234),
    ('roman-gods', 'roman-gods-f69', 'evander', 'child', 235);
-- roman-gods-f70: Faunus + Marica → Fauna, Latinus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f70', FALSE, 69);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f70', 'faunus', 'parent', 236),
    ('roman-gods', 'roman-gods-f70', 'marica', 'parent', 237),
    ('roman-gods', 'roman-gods-f70', 'fauna', 'child', 238),
    ('roman-gods', 'roman-gods-f70', 'latinus-2', 'child', 239);
-- roman-gods-f71: Evander → Pallas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f71', FALSE, 70);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f71', 'evander', 'parent', 240),
    ('roman-gods', 'roman-gods-f71', 'pallas', 'child', 241);
-- roman-gods-f72: Mars + Rhea Silvia → Remus, Romulus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f72', FALSE, 71);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f72', 'mars', 'parent', 242),
    ('roman-gods', 'roman-gods-f72', 'rhea-silvia', 'parent', 243),
    ('roman-gods', 'roman-gods-f72', 'remus', 'child', 244),
    ('roman-gods', 'roman-gods-f72', 'romulus', 'child', 245);
-- roman-gods-f73: Ilus → Laomedon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f73', FALSE, 72);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f73', 'ilus', 'parent', 246),
    ('roman-gods', 'roman-gods-f73', 'laomedon', 'child', 247);
-- roman-gods-f74: Laomedon + Strymo → Tithonus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f74', FALSE, 73);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f74', 'laomedon', 'parent', 248),
    ('roman-gods', 'roman-gods-f74', 'strymo', 'parent', 249),
    ('roman-gods', 'roman-gods-f74', 'tithonus', 'child', 250);
-- roman-gods-f75: Laomedon + Leucippe → Priam, Astyoche, Lampus, Hicetaon, Clytius, Proclia, Hesione
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f75', FALSE, 74);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f75', 'laomedon', 'parent', 251),
    ('roman-gods', 'roman-gods-f75', 'leucippe', 'parent', 252),
    ('roman-gods', 'roman-gods-f75', 'priam', 'child', 253),
    ('roman-gods', 'roman-gods-f75', 'astyoche', 'child', 254),
    ('roman-gods', 'roman-gods-f75', 'lampus', 'child', 255),
    ('roman-gods', 'roman-gods-f75', 'hicetaon', 'child', 256),
    ('roman-gods', 'roman-gods-f75', 'clytius', 'child', 257),
    ('roman-gods', 'roman-gods-f75', 'proclia', 'child', 258),
    ('roman-gods', 'roman-gods-f75', 'hesione', 'child', 259);
-- roman-gods-f76: Telephus + Astyoche → Eurypylus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f76', FALSE, 75);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f76', 'telephus', 'parent', 260),
    ('roman-gods', 'roman-gods-f76', 'astyoche', 'parent', 261),
    ('roman-gods', 'roman-gods-f76', 'eurypylus', 'child', 262);
-- roman-gods-f77: Lampus → Dolops
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f77', FALSE, 76);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f77', 'lampus', 'parent', 263),
    ('roman-gods', 'roman-gods-f77', 'dolops', 'child', 264);
-- roman-gods-f78: Hicetaon → Melanippus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f78', FALSE, 77);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f78', 'hicetaon', 'parent', 265),
    ('roman-gods', 'roman-gods-f78', 'melanippus', 'child', 266);
-- roman-gods-f79: Cycnus + Proclia → Tenes, Hemithea
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f79', FALSE, 78);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f79', 'cycnus', 'parent', 267),
    ('roman-gods', 'roman-gods-f79', 'proclia', 'parent', 268),
    ('roman-gods', 'roman-gods-f79', 'tenes', 'child', 269),
    ('roman-gods', 'roman-gods-f79', 'hemithea', 'child', 270);
-- roman-gods-f80: Telamon + Hesione → Teucer
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f80', FALSE, 79);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f80', 'telamon', 'parent', 271),
    ('roman-gods', 'roman-gods-f80', 'hesione', 'parent', 272),
    ('roman-gods', 'roman-gods-f80', 'teucer', 'child', 273);
-- roman-gods-f81: Telamon + Periboea → Ajax
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f81', FALSE, 80);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f81', 'telamon', 'parent', 274),
    ('roman-gods', 'roman-gods-f81', 'periboea', 'parent', 275),
    ('roman-gods', 'roman-gods-f81', 'ajax', 'child', 276);
-- roman-gods-f82: Caelus → Venus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f82', FALSE, 81);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f82', 'caelus', 'parent', 277),
    ('roman-gods', 'roman-gods-f82', 'venus', 'child', 278);
-- roman-gods-f83: Mercury + Lara → Lares I, Lares II
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f83', FALSE, 82);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f83', 'mercury', 'parent', 279),
    ('roman-gods', 'roman-gods-f83', 'lara', 'parent', 280),
    ('roman-gods', 'roman-gods-f83', 'lares-i', 'child', 281),
    ('roman-gods', 'roman-gods-f83', 'lares-ii', 'child', 282);
-- roman-gods-f84: Almon → Lara
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f84', FALSE, 83);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f84', 'almon', 'parent', 283),
    ('roman-gods', 'roman-gods-f84', 'lara', 'child', 284);
-- roman-gods-f85: Unknown → Juturna, Turnus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f85', FALSE, 84);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f85', 'unknown', 'parent', 285),
    ('roman-gods', 'roman-gods-f85', 'juturna', 'child', 286),
    ('roman-gods', 'roman-gods-f85', 'turnus', 'child', 287);
-- roman-gods-f86: Janus + Juturna → Fontus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f86', FALSE, 85);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f86', 'janus', 'parent', 288),
    ('roman-gods', 'roman-gods-f86', 'juturna', 'parent', 289),
    ('roman-gods', 'roman-gods-f86', 'fontus', 'child', 290);
-- roman-gods-f87: Hercules + Acca Larentia (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f87', FALSE, 86);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f87', 'hercules', 'parent', 291),
    ('roman-gods', 'roman-gods-f87', 'acca-larentia', 'parent', 292);
-- roman-gods-f88: Faustulus + Acca Larentia (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f88', FALSE, 87);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f88', 'faustulus', 'parent', 293),
    ('roman-gods', 'roman-gods-f88', 'acca-larentia', 'parent', 294);
-- roman-gods-f89: Feronia → Herulus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f89', FALSE, 88);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f89', 'feronia', 'parent', 295),
    ('roman-gods', 'roman-gods-f89', 'herulus', 'child', 296);
-- roman-gods-f90: Romulus + Hersilia → Kings of Rome
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f90', FALSE, 89);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f90', 'romulus', 'parent', 297),
    ('roman-gods', 'roman-gods-f90', 'hersilia', 'parent', 298),
    ('roman-gods', 'roman-gods-f90', 'kings-of-rome', 'child', 299);
-- roman-gods-f91: Procas → Numitor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f91', FALSE, 90);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f91', 'procas', 'parent', 300),
    ('roman-gods', 'roman-gods-f91', 'numitor', 'child', 301);
-- roman-gods-f92: Aventinus → Procas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f92', FALSE, 91);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f92', 'aventinus', 'parent', 302),
    ('roman-gods', 'roman-gods-f92', 'procas', 'child', 303);
-- roman-gods-f93: Romulus Silvius → Aventinus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f93', FALSE, 92);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f93', 'romulus-silvius', 'parent', 304),
    ('roman-gods', 'roman-gods-f93', 'aventinus', 'child', 305);
-- roman-gods-f94: Agrippa → Romulus Silvius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f94', FALSE, 93);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f94', 'agrippa', 'parent', 306),
    ('roman-gods', 'roman-gods-f94', 'romulus-silvius', 'child', 307);
-- roman-gods-f95: Tiberinus Silvius → Agrippa
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f95', FALSE, 94);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f95', 'tiberinus-silvius', 'parent', 308),
    ('roman-gods', 'roman-gods-f95', 'agrippa', 'child', 309);
-- roman-gods-f96: Capetus → Tiberinus Silvius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f96', FALSE, 95);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f96', 'capetus', 'parent', 310),
    ('roman-gods', 'roman-gods-f96', 'tiberinus-silvius', 'child', 311);
-- roman-gods-f97: Capys → Capetus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f97', FALSE, 96);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f97', 'capys', 'parent', 312),
    ('roman-gods', 'roman-gods-f97', 'capetus', 'child', 313);
-- roman-gods-f98: Atys → Capys
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f98', FALSE, 97);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f98', 'atys', 'parent', 314),
    ('roman-gods', 'roman-gods-f98', 'capys', 'child', 315);
-- roman-gods-f99: Alba → Atys
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f99', FALSE, 98);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f99', 'alba', 'parent', 316),
    ('roman-gods', 'roman-gods-f99', 'atys', 'child', 317);
-- roman-gods-f100: Latinus Silvius → Alba
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f100', FALSE, 99);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f100', 'latinus-silvius', 'parent', 318),
    ('roman-gods', 'roman-gods-f100', 'alba', 'child', 319);
-- roman-gods-f101: Aeneas Silvius → Latinus Silvius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f101', FALSE, 100);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f101', 'aeneas-silvius', 'parent', 320),
    ('roman-gods', 'roman-gods-f101', 'latinus-silvius', 'child', 321);
-- roman-gods-f102: Silvius → Aeneas Silvius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f102', FALSE, 101);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f102', 'silvius-2', 'parent', 322),
    ('roman-gods', 'roman-gods-f102', 'aeneas-silvius', 'child', 323);
-- roman-gods-f103: Aeneas + Lavinia → Silvius, Amulius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f103', FALSE, 102);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f103', 'aeneas', 'parent', 324),
    ('roman-gods', 'roman-gods-f103', 'lavinia', 'parent', 325),
    ('roman-gods', 'roman-gods-f103', 'silvius-2', 'child', 326),
    ('roman-gods', 'roman-gods-f103', 'amulius', 'child', 327);
-- roman-gods-f104: Latinus → Lavinia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f104', FALSE, 103);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f104', 'latinus', 'parent', 328),
    ('roman-gods', 'roman-gods-f104', 'lavinia', 'child', 329);
-- roman-gods-f105: Ascanius → Silvius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f105', FALSE, 104);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f105', 'ascanius', 'parent', 330),
    ('roman-gods', 'roman-gods-f105', 'silvius', 'child', 331);
-- roman-gods-f106: Silvius → Brutus of Britain
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f106', FALSE, 105);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f106', 'silvius', 'parent', 332),
    ('roman-gods', 'roman-gods-f106', 'brutus-of-britain', 'child', 333);
-- roman-gods-f107: Belus + Achiroe → Danaus, Aegyptus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f107', FALSE, 106);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f107', 'belus', 'parent', 334),
    ('roman-gods', 'roman-gods-f107', 'achiroe', 'parent', 335),
    ('roman-gods', 'roman-gods-f107', 'danaus', 'child', 336),
    ('roman-gods', 'roman-gods-f107', 'aegyptus', 'child', 337);
-- roman-gods-f108: Danaus → Lynceus, Sons
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f108', FALSE, 107);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f108', 'danaus', 'parent', 338),
    ('roman-gods', 'roman-gods-f108', 'lynceus', 'child', 339),
    ('roman-gods', 'roman-gods-f108', 'sons', 'child', 340);
-- roman-gods-f109: Lynceus + Hypermnestra (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f109', FALSE, 108);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f109', 'lynceus', 'parent', 341),
    ('roman-gods', 'roman-gods-f109', 'hypermnestra', 'parent', 342);
-- roman-gods-f110: Unknown → Belus, Picumnus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f110', FALSE, 109);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f110', 'unknown-2', 'parent', 343),
    ('roman-gods', 'roman-gods-f110', 'belus', 'child', 344),
    ('roman-gods', 'roman-gods-f110', 'picumnus', 'child', 345);
-- roman-gods-f111: Latinus + Amata → Lavinia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f111', FALSE, 110);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f111', 'latinus-2', 'parent', 346),
    ('roman-gods', 'roman-gods-f111', 'amata', 'parent', 347),
    ('roman-gods', 'roman-gods-f111', 'lavinia', 'child', 348);
-- roman-gods-f112: Porus + Penia → Eros
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f112', FALSE, 111);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f112', 'porus', 'parent', 349),
    ('roman-gods', 'roman-gods-f112', 'penia', 'parent', 350),
    ('roman-gods', 'roman-gods-f112', 'eros', 'child', 351);
-- roman-gods-f113: Unknown → Robigus, Robigo
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f113', FALSE, 112);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f113', 'unknown-3', 'parent', 352),
    ('roman-gods', 'roman-gods-f113', 'robigus', 'child', 353),
    ('roman-gods', 'roman-gods-f113', 'robigo', 'child', 354);
-- roman-gods-f114: Veritas → Virtue
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f114', FALSE, 113);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f114', 'veritas', 'parent', 355),
    ('roman-gods', 'roman-gods-f114', 'virtue', 'child', 356);
-- roman-gods-f115: Vertumnus + Pomona (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f115', FALSE, 114);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f115', 'vertumnus', 'parent', 357),
    ('roman-gods', 'roman-gods-f115', 'pomona', 'parent', 358);
-- roman-gods-f116: Virbius + Aricia (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f116', FALSE, 115);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f116', 'virbius', 'parent', 359),
    ('roman-gods', 'roman-gods-f116', 'aricia', 'parent', 360);
-- roman-gods-f117: Pallas → Aricia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f117', FALSE, 116);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f117', 'pallas-2', 'parent', 361),
    ('roman-gods', 'roman-gods-f117', 'aricia', 'child', 362);
-- roman-gods-f118: Pandion II → Pallas, Aegeus, Nisos, Lycus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f118', FALSE, 117);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f118', 'pandion-ii', 'parent', 363),
    ('roman-gods', 'roman-gods-f118', 'pallas-2', 'child', 364),
    ('roman-gods', 'roman-gods-f118', 'aegeus', 'child', 365),
    ('roman-gods', 'roman-gods-f118', 'nisos', 'child', 366),
    ('roman-gods', 'roman-gods-f118', 'lycus', 'child', 367);
-- roman-gods-f119: Nisos + Abrota → Eurynome
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f119', FALSE, 118);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f119', 'nisos', 'parent', 368),
    ('roman-gods', 'roman-gods-f119', 'abrota', 'parent', 369),
    ('roman-gods', 'roman-gods-f119', 'eurynome', 'child', 370);
-- roman-gods-f120: Glaucus + Eurynome → Bellerophon, Deliades
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f120', FALSE, 119);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f120', 'glaucus', 'parent', 371),
    ('roman-gods', 'roman-gods-f120', 'eurynome', 'parent', 372),
    ('roman-gods', 'roman-gods-f120', 'bellerophon', 'child', 373),
    ('roman-gods', 'roman-gods-f120', 'deliades', 'child', 374);
-- roman-gods-f121: Bellerophon → Unknown, Laodamia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f121', FALSE, 120);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f121', 'bellerophon', 'parent', 375),
    ('roman-gods', 'roman-gods-f121', 'unknown-4', 'child', 376),
    ('roman-gods', 'roman-gods-f121', 'laodamia', 'child', 377);
-- roman-gods-f122: Unknown → Glaucus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f122', FALSE, 121);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f122', 'unknown-4', 'parent', 378),
    ('roman-gods', 'roman-gods-f122', 'glaucus-2', 'child', 379);
-- roman-gods-f123: Sisyphus → Glaucus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f123', FALSE, 122);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f123', 'sisyphus', 'parent', 380),
    ('roman-gods', 'roman-gods-f123', 'glaucus', 'child', 381);
-- roman-gods-f124: Laodamia → Sarpedon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f124', FALSE, 123);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f124', 'laodamia', 'parent', 382),
    ('roman-gods', 'roman-gods-f124', 'sarpedon', 'child', 383);
-- roman-gods-f125: Faunus + Symaethis → Acis
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f125', FALSE, 124);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f125', 'faunus', 'parent', 384),
    ('roman-gods', 'roman-gods-f125', 'symaethis', 'parent', 385),
    ('roman-gods', 'roman-gods-f125', 'acis', 'child', 386);
-- roman-gods-f126: Charopus + Aglaea → Nireus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f126', FALSE, 125);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f126', 'charopus', 'parent', 387),
    ('roman-gods', 'roman-gods-f126', 'aglaea', 'parent', 388),
    ('roman-gods', 'roman-gods-f126', 'nireus', 'child', 389);
-- roman-gods-f127: Phlegyas → Coronis
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f127', FALSE, 126);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f127', 'phlegyas', 'parent', 390),
    ('roman-gods', 'roman-gods-f127', 'coronis', 'child', 391);
-- roman-gods-f128: Aesculapius + Aristodama → Aratus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f128', FALSE, 127);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f128', 'aesculapius', 'parent', 392),
    ('roman-gods', 'roman-gods-f128', 'aristodama', 'parent', 393),
    ('roman-gods', 'roman-gods-f128', 'aratus', 'child', 394);
-- roman-gods-f129: Hermus → Lydian nymphs
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f129', FALSE, 128);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f129', 'hermus', 'parent', 395),
    ('roman-gods', 'roman-gods-f129', 'lydian-nymphs', 'child', 396);
-- roman-gods-f130: Aegyptus + Caliadne → Hermus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f130', FALSE, 129);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f130', 'aegyptus', 'parent', 397),
    ('roman-gods', 'roman-gods-f130', 'caliadne', 'parent', 398),
    ('roman-gods', 'roman-gods-f130', 'hermus-2', 'child', 399);
-- roman-gods-f131: Hermus + Cleopatra (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f131', FALSE, 130);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f131', 'hermus-2', 'parent', 400),
    ('roman-gods', 'roman-gods-f131', 'cleopatra', 'parent', 401);
-- roman-gods-f132: Danaus + Polyxo → Cleopatra
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f132', FALSE, 131);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f132', 'danaus', 'parent', 402),
    ('roman-gods', 'roman-gods-f132', 'polyxo', 'parent', 403),
    ('roman-gods', 'roman-gods-f132', 'cleopatra', 'child', 404);
-- roman-gods-f133: Mantus + Mania → The Lares, The Manes
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f133', FALSE, 132);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f133', 'mantus', 'parent', 405),
    ('roman-gods', 'roman-gods-f133', 'mania', 'parent', 406),
    ('roman-gods', 'roman-gods-f133', 'the-lares', 'child', 407),
    ('roman-gods', 'roman-gods-f133', 'the-manes', 'child', 408);
-- roman-gods-f134: Moneta → Egeria, Antevorta, Postvorta, Carmenta
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f134', FALSE, 133);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f134', 'moneta', 'parent', 409),
    ('roman-gods', 'roman-gods-f134', 'egeria', 'child', 410),
    ('roman-gods', 'roman-gods-f134', 'antevorta', 'child', 411),
    ('roman-gods', 'roman-gods-f134', 'postvorta', 'child', 412),
    ('roman-gods', 'roman-gods-f134', 'carmenta-2', 'child', 413);
-- roman-gods-f135: Statanus + Statina (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f135', FALSE, 134);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f135', 'statanus', 'parent', 414),
    ('roman-gods', 'roman-gods-f135', 'statina', 'parent', 415);
-- roman-gods-f136: Asteria → Trivia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f136', FALSE, 135);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f136', 'asteria', 'parent', 416),
    ('roman-gods', 'roman-gods-f136', 'trivia', 'child', 417);
-- roman-gods-f137: Crius + Eurybia → Astraeus, Pallas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f137', FALSE, 136);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f137', 'crius', 'parent', 418),
    ('roman-gods', 'roman-gods-f137', 'eurybia', 'parent', 419),
    ('roman-gods', 'roman-gods-f137', 'astraeus', 'child', 420),
    ('roman-gods', 'roman-gods-f137', 'pallas-3', 'child', 421);
-- roman-gods-f138: Pallas → Victoria, Zelus, Cratos, Bia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f138', FALSE, 137);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f138', 'pallas-3', 'parent', 422),
    ('roman-gods', 'roman-gods-f138', 'victoria', 'child', 423),
    ('roman-gods', 'roman-gods-f138', 'zelus', 'child', 424),
    ('roman-gods', 'roman-gods-f138', 'cratos', 'child', 425),
    ('roman-gods', 'roman-gods-f138', 'bia', 'child', 426);
-- roman-gods-f139: Mars + Chryse → Phlegyas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f139', FALSE, 138);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f139', 'mars', 'parent', 427),
    ('roman-gods', 'roman-gods-f139', 'chryse', 'parent', 428),
    ('roman-gods', 'roman-gods-f139', 'phlegyas', 'child', 429);
-- roman-gods-f140: Saturn + Philyra → Chiron
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f140', FALSE, 139);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f140', 'saturn', 'parent', 430),
    ('roman-gods', 'roman-gods-f140', 'philyra', 'parent', 431),
    ('roman-gods', 'roman-gods-f140', 'chiron', 'child', 432);
-- roman-gods-f141: Oceanus (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f141', FALSE, 140);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f141', 'oceanus', 'parent', 433);
-- roman-gods-f142: Chiron + Chariclo → Hippe, Endeis, Ocyrhoe, Carystus.
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f142', FALSE, 141);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f142', 'chiron', 'parent', 434),
    ('roman-gods', 'roman-gods-f142', 'chariclo', 'parent', 435),
    ('roman-gods', 'roman-gods-f142', 'hippe', 'child', 436),
    ('roman-gods', 'roman-gods-f142', 'endeis', 'child', 437),
    ('roman-gods', 'roman-gods-f142', 'ocyrhoe', 'child', 438),
    ('roman-gods', 'roman-gods-f142', 'carystus', 'child', 439);
-- roman-gods-f143: Cychreus + Stilbe → Chariclo
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f143', FALSE, 142);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f143', 'cychreus', 'parent', 440),
    ('roman-gods', 'roman-gods-f143', 'stilbe', 'parent', 441),
    ('roman-gods', 'roman-gods-f143', 'chariclo', 'child', 442);
-- roman-gods-f144: Everes + Chariclo → Tiresias
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f144', FALSE, 143);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f144', 'everes', 'parent', 443),
    ('roman-gods', 'roman-gods-f144', 'chariclo', 'parent', 444),
    ('roman-gods', 'roman-gods-f144', 'tiresias', 'child', 445);
-- roman-gods-f145: Neptune + Salamis → Cychreus, Orion, Polyphemus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f145', FALSE, 144);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f145', 'neptune', 'parent', 446),
    ('roman-gods', 'roman-gods-f145', 'salamis', 'parent', 447),
    ('roman-gods', 'roman-gods-f145', 'cychreus', 'child', 448),
    ('roman-gods', 'roman-gods-f145', 'orion', 'child', 449),
    ('roman-gods', 'roman-gods-f145', 'polyphemus', 'child', 450);
-- roman-gods-f146: Asopus + Metope → Salamis
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f146', FALSE, 145);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f146', 'asopus', 'parent', 451),
    ('roman-gods', 'roman-gods-f146', 'metope', 'parent', 452),
    ('roman-gods', 'roman-gods-f146', 'salamis', 'child', 453);
-- roman-gods-f147: Ladon → Metope, Daphne
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f147', FALSE, 146);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f147', 'ladon', 'parent', 454),
    ('roman-gods', 'roman-gods-f147', 'metope', 'child', 455),
    ('roman-gods', 'roman-gods-f147', 'daphne', 'child', 456);
-- roman-gods-f148: Laertes + Anticlea → Ulysses
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f148', FALSE, 147);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f148', 'laertes', 'parent', 457),
    ('roman-gods', 'roman-gods-f148', 'anticlea', 'parent', 458),
    ('roman-gods', 'roman-gods-f148', 'ulysses', 'child', 459);
-- roman-gods-f149: Arcesius → Laertes
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f149', FALSE, 148);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f149', 'arcesius', 'parent', 460),
    ('roman-gods', 'roman-gods-f149', 'laertes', 'child', 461);
-- roman-gods-f150: Cephalus + Clymene → Arcesius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f150', FALSE, 149);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f150', 'cephalus', 'parent', 462),
    ('roman-gods', 'roman-gods-f150', 'clymene-2', 'parent', 463),
    ('roman-gods', 'roman-gods-f150', 'arcesius', 'child', 464);
-- roman-gods-f151: Minyas → Clymene, The Minyas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f151', FALSE, 150);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f151', 'minyas', 'parent', 465),
    ('roman-gods', 'roman-gods-f151', 'clymene-2', 'child', 466),
    ('roman-gods', 'roman-gods-f151', 'the-minyas', 'child', 467);
-- roman-gods-f152: The Minyas → Hippasus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f152', FALSE, 151);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f152', 'the-minyas', 'parent', 468),
    ('roman-gods', 'roman-gods-f152', 'hippasus', 'child', 469);
-- roman-gods-f153: Phylacus + Clymene → Iphiclus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f153', FALSE, 152);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f153', 'phylacus', 'parent', 470),
    ('roman-gods', 'roman-gods-f153', 'clymene-2', 'parent', 471),
    ('roman-gods', 'roman-gods-f153', 'iphiclus', 'child', 472);
-- roman-gods-f154: Deioneus → Cephalus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f154', FALSE, 153);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f154', 'deioneus', 'parent', 473),
    ('roman-gods', 'roman-gods-f154', 'cephalus', 'child', 474);
-- roman-gods-f155: Æolus → Deioneus, Perleres
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f155', FALSE, 154);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f155', 'olus', 'parent', 475),
    ('roman-gods', 'roman-gods-f155', 'deioneus', 'child', 476),
    ('roman-gods', 'roman-gods-f155', 'perleres', 'child', 477);
-- roman-gods-f156: Hellen + Orseis → Æolus, Dorus, Xuthus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f156', FALSE, 155);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f156', 'hellen', 'parent', 478),
    ('roman-gods', 'roman-gods-f156', 'orseis', 'parent', 479),
    ('roman-gods', 'roman-gods-f156', 'olus', 'child', 480),
    ('roman-gods', 'roman-gods-f156', 'dorus', 'child', 481),
    ('roman-gods', 'roman-gods-f156', 'xuthus', 'child', 482);
-- roman-gods-f157: Deucalion + Pyrrha → Pandora, Hellen
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f157', FALSE, 156);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f157', 'deucalion-2', 'parent', 483),
    ('roman-gods', 'roman-gods-f157', 'pyrrha-2', 'parent', 484),
    ('roman-gods', 'roman-gods-f157', 'pandora-2', 'child', 485),
    ('roman-gods', 'roman-gods-f157', 'hellen', 'child', 486);
-- roman-gods-f158: Pandora → Graecus, Magnetas, Makedon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f158', FALSE, 157);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f158', 'pandora-2', 'parent', 487),
    ('roman-gods', 'roman-gods-f158', 'graecus', 'child', 488),
    ('roman-gods', 'roman-gods-f158', 'magnetas', 'child', 489),
    ('roman-gods', 'roman-gods-f158', 'makedon', 'child', 490);
-- roman-gods-f159: Xuthus → Achaeus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f159', FALSE, 158);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f159', 'xuthus', 'parent', 491),
    ('roman-gods', 'roman-gods-f159', 'achaeus', 'child', 492);
-- roman-gods-f160: Prometheus + Pronoia → Deucalion
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f160', FALSE, 159);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f160', 'prometheus', 'parent', 493),
    ('roman-gods', 'roman-gods-f160', 'pronoia', 'parent', 494),
    ('roman-gods', 'roman-gods-f160', 'deucalion', 'child', 495);
-- roman-gods-f161: Autolycus + Amphithea → Anticlea, Perimede, Aesimus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f161', FALSE, 160);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f161', 'autolycus', 'parent', 496),
    ('roman-gods', 'roman-gods-f161', 'amphithea', 'parent', 497),
    ('roman-gods', 'roman-gods-f161', 'anticlea', 'child', 498),
    ('roman-gods', 'roman-gods-f161', 'perimede', 'child', 499),
    ('roman-gods', 'roman-gods-f161', 'aesimus', 'child', 500);
-- roman-gods-f162: Aesimus → Sinon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f162', FALSE, 161);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f162', 'aesimus', 'parent', 501),
    ('roman-gods', 'roman-gods-f162', 'sinon', 'child', 502);
-- roman-gods-f163: Mercury + Chione → Amphithea
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f163', FALSE, 162);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f163', 'mercury', 'parent', 503),
    ('roman-gods', 'roman-gods-f163', 'chione', 'parent', 504),
    ('roman-gods', 'roman-gods-f163', 'amphithea', 'child', 505);
-- roman-gods-f164: Honos (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f164', FALSE, 163);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f164', 'honos', 'parent', 506);
-- roman-gods-f165: Virtus (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('roman-gods', 'roman-gods-f165', FALSE, 164);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('roman-gods', 'roman-gods-f165', 'virtus', 'parent', 507);


-- =================================================================================================
-- SAGA 15 of 17: THE BIBLE   [id: bible, category: religion]
-- Author:  Compiled by Jeffrey Philip Stoker
-- Medium:  GEDCOM genealogy (Bible+Family+Tree.ged)
-- Canon:   As recorded in the GEDCOM file
-- Covers:  583 people and 317 families, imported from a public GEDCOM sample.
-- Rows:    1 houses, 583 people, 317 families, 911 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'bible';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('bible', 'religion', 14, 'The Bible', 'The Bible', 'GEDCOM genealogy (Bible+Family+Tree.ged)', 'Compiled by Jeffrey Philip Stoker', 'As recorded in the GEDCOM file', 'Religion', '583 people and 317 families, imported from a public GEDCOM sample.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('bible', 0, 'Imported from Bible+Family+Tree.ged (UTF-8; PAF 5.2.18.0; file dated 9 Aug 2002) by scripts/gedcom-to-saga.mts.'),
    ('bible', 1, 'Display names are the person''s name only; a monarch is shown by their regnal name (e.g. King Henry VIII). Titles, title dates and life dates are not imported.'),
    ('bible', 2, '36 names were corrected from bible.json, where the file writes them badly (e.g. "Jacob (Israel)"); the reasons are in that file.'),
    ('bible', 3, 'Everyone is in one house, "Bible": the file has no real surnames to group by.'),
    ('bible', 4, '1 people have no recorded relatives in the source and are shown on their own: Mariam.'),
    ('bible', 5, 'Import warnings: Heth: sex not recorded as M or F, shown as male; Hivite: sex not recorded as M or F, shown as male; Isui: sex not recorded as M or F, shown as male; Ishuah: sex not recorded as M or F, shown as male; Sarah: sex not recorded as M or F, shown as male');

-- ── Houses (1) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('bible', 'Bible', '#c9ad73', 0);

-- ── People (583, grouped by house) ─────────────────────────────────────────────────────────────
-- Bible (583)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('bible', 'mizraim', 'Mizraim', 'Bible', 'm', NULL, 0),
    ('bible', 'phut', 'Phut', 'Bible', 'm', NULL, 1),
    ('bible', 'cush', 'Cush', 'Bible', 'm', NULL, 2),
    ('bible', 'sabtah', 'Sabtah', 'Bible', 'm', NULL, 3),
    ('bible', 'raamah', 'Raamah', 'Bible', 'm', NULL, 4),
    ('bible', 'canaan', 'Canaan', 'Bible', 'm', NULL, 5),
    ('bible', 'egyptus', 'Egyptus', 'Bible', 'f', NULL, 6),
    ('bible', 'reumah', 'Reumah', 'Bible', 'f', NULL, 7),
    ('bible', 'leah', 'Leah', 'Bible', 'f', NULL, 8),
    ('bible', 'jacob', 'Jacob (Israel)', 'Bible', 'm', NULL, 9),
    ('bible', 'isaac', 'Isaac', 'Bible', 'm', NULL, 10),
    ('bible', 'rebekah', 'Rebekah', 'Bible', 'f', NULL, 11),
    ('bible', 'abraham-abram', 'Abraham (Abram)', 'Bible', 'm', NULL, 12),
    ('bible', 'terah', 'Terah', 'Bible', 'm', NULL, 13),
    ('bible', 'nahor', 'Nahor', 'Bible', 'm', NULL, 14),
    ('bible', 'serug', 'Serug', 'Bible', 'm', NULL, 15),
    ('bible', 'reu', 'Reu', 'Bible', 'm', NULL, 16),
    ('bible', 'peleg', 'Peleg', 'Bible', 'm', NULL, 17),
    ('bible', 'eber', 'Eber', 'Bible', 'm', NULL, 18),
    ('bible', 'salah', 'Salah', 'Bible', 'm', NULL, 19),
    ('bible', 'arphaxad', 'Arphaxad', 'Bible', 'm', NULL, 20),
    ('bible', 'shem', 'Shem', 'Bible', 'm', NULL, 21),
    ('bible', 'noah', 'Noah', 'Bible', 'm', NULL, 22),
    ('bible', 'lamech', 'Lamech', 'Bible', 'm', NULL, 23),
    ('bible', 'methuselah', 'Methuselah', 'Bible', 'm', NULL, 24),
    ('bible', 'enoch', 'Enoch', 'Bible', 'm', NULL, 25),
    ('bible', 'jared', 'Jared', 'Bible', 'm', NULL, 26),
    ('bible', 'mahalaleel', 'Mahalaleel', 'Bible', 'm', NULL, 27),
    ('bible', 'cainan', 'Cainan', 'Bible', 'm', NULL, 28),
    ('bible', 'enos', 'Enos', 'Bible', 'm', NULL, 29),
    ('bible', 'seth', 'Seth', 'Bible', 'm', NULL, 30),
    ('bible', 'adam', 'Adam', 'Bible', 'm', NULL, 31),
    ('bible', 'japheth', 'Japheth', 'Bible', 'm', NULL, 32),
    ('bible', 'ham', 'Ham', 'Bible', 'm', NULL, 33),
    ('bible', 'titea', 'Titea', 'Bible', 'f', NULL, 34),
    ('bible', 'tait', 'Tait', 'Bible', 'm', NULL, 35),
    ('bible', 'oghaman', 'Oghaman', 'Bible', 'm', NULL, 36),
    ('bible', 'beouman', 'Beouman', 'Bible', 'm', NULL, 37),
    ('bible', 'heber-scut-scott', 'Heber Scut (Scott)', 'Bible', 'm', NULL, 38),
    ('bible', 'sruth', 'Sruth', 'Bible', 'm', NULL, 39),
    ('bible', 'asruth-easruth', 'Asruth (Easruth)', 'Bible', 'm', NULL, 40),
    ('bible', 'gaodhal-glas', 'Gaodhal Glas', 'Bible', 'm', NULL, 41),
    ('bible', 'niul', 'Niul', 'Bible', 'm', NULL, 42),
    ('bible', 'phoeniusa-farsaidh', 'King Phoeniusa Farsaidh of Scythia', 'Bible', 'm', NULL, 43),
    ('bible', 'boath', 'Boath', 'Bible', 'm', NULL, 44),
    ('bible', 'magog', 'Magog', 'Bible', 'm', NULL, 45),
    ('bible', 'scota', 'Scota', 'Bible', 'f', NULL, 46),
    ('bible', 'huz', 'Huz', 'Bible', 'm', NULL, 47),
    ('bible', 'hazo', 'Hazo', 'Bible', 'm', NULL, 48),
    ('bible', 'chesed', 'Chesed', 'Bible', 'm', NULL, 49),
    ('bible', 'adah', 'Adah', 'Bible', 'f', NULL, 50),
    ('bible', 'buz', 'Buz', 'Bible', 'm', NULL, 51),
    ('bible', 'nenall', 'Nenall', 'Bible', 'm', NULL, 52),
    ('bible', 'laban', 'Laban', 'Bible', 'm', NULL, 53),
    ('bible', 'abel', 'Abel', 'Bible', 'm', NULL, 54),
    ('bible', 'zilah', 'Zilah', 'Bible', 'f', NULL, 55),
    ('bible', 'enoch-2', 'Enoch', 'Bible', 'm', NULL, 56),
    ('bible', 'irad', 'Irad', 'Bible', 'm', NULL, 57),
    ('bible', 'mahujael', 'Mahujael', 'Bible', 'm', NULL, 58),
    ('bible', 'methusael', 'Methusael', 'Bible', 'm', NULL, 59),
    ('bible', 'lamech-2', 'Lamech', 'Bible', 'm', NULL, 60),
    ('bible', 'trbal-cain', 'Trbal-Cain', 'Bible', 'm', NULL, 61),
    ('bible', 'adah-2', 'Adah', 'Bible', 'f', NULL, 62),
    ('bible', 'naamah', 'Naamah', 'Bible', 'm', NULL, 63),
    ('bible', 'jabal', 'Jabal', 'Bible', 'm', NULL, 64),
    ('bible', 'meshech', 'Meshech', 'Bible', 'm', NULL, 65),
    ('bible', 'madai', 'Madai', 'Bible', 'm', NULL, 66),
    ('bible', 'tubul', 'Tubul', 'Bible', 'm', NULL, 67),
    ('bible', 'gomor', 'Gomor', 'Bible', 'm', NULL, 68),
    ('bible', 'tiras', 'Tiras', 'Bible', 'm', NULL, 69),
    ('bible', 'javan', 'Javan', 'Bible', 'm', NULL, 70),
    ('bible', 'ashkeraz', 'Ashkeraz', 'Bible', 'm', NULL, 71),
    ('bible', 'riphath', 'Riphath', 'Bible', 'm', NULL, 72),
    ('bible', 'togarmar', 'Togarmar', 'Bible', 'm', NULL, 73),
    ('bible', 'tarshish', 'Tarshish', 'Bible', 'm', NULL, 74),
    ('bible', 'elisaah', 'Elisaah', 'Bible', 'm', NULL, 75),
    ('bible', 'kittim', 'Kittim', 'Bible', 'm', NULL, 76),
    ('bible', 'dodanim', 'Dodanim', 'Bible', 'm', NULL, 77),
    ('bible', 'havilah', 'Havilah', 'Bible', 'm', NULL, 78),
    ('bible', 'sabtecha', 'Sabtecha', 'Bible', 'm', NULL, 79),
    ('bible', 'seba', 'Seba', 'Bible', 'm', NULL, 80),
    ('bible', 'nimrod', 'Nimrod', 'Bible', 'm', NULL, 81),
    ('bible', 'sheba', 'Sheba', 'Bible', 'm', NULL, 82),
    ('bible', 'dedan', 'Dedan', 'Bible', 'm', NULL, 83),
    ('bible', 'sidon', 'Sidon', 'Bible', 'm', NULL, 84),
    ('bible', 'heth', 'Heth', 'Bible', 'm', NULL, 85),
    ('bible', 'jebusite', 'Jebusite', 'Bible', 'm', NULL, 86),
    ('bible', 'amorite', 'Amorite', 'Bible', 'm', NULL, 87),
    ('bible', 'girgassite', 'Girgassite', 'Bible', 'm', NULL, 88),
    ('bible', 'hivite', 'Hivite', 'Bible', 'm', NULL, 89),
    ('bible', 'arkite', 'Arkite', 'Bible', 'm', NULL, 90),
    ('bible', 'sirite', 'Sirite', 'Bible', 'm', NULL, 91),
    ('bible', 'arvadite', 'Arvadite', 'Bible', 'm', NULL, 92),
    ('bible', 'zemarite', 'Zemarite', 'Bible', 'm', NULL, 93),
    ('bible', 'hamathite', 'Hamathite', 'Bible', 'm', NULL, 94),
    ('bible', 'ludim', 'Ludim', 'Bible', 'm', NULL, 95),
    ('bible', 'anamim', 'Anamim', 'Bible', 'm', NULL, 96),
    ('bible', 'lehabim', 'Lehabim', 'Bible', 'm', NULL, 97),
    ('bible', 'nephtuihim', 'Nephtuihim', 'Bible', 'm', NULL, 98),
    ('bible', 'pethusim', 'Pethusim', 'Bible', 'm', NULL, 99),
    ('bible', 'caphtorim', 'Caphtorim', 'Bible', 'm', NULL, 100),
    ('bible', 'casluhim', 'Casluhim', 'Bible', 'm', NULL, 101),
    ('bible', 'philstem', 'Philstem', 'Bible', 'm', NULL, 102),
    ('bible', 'aram', 'Aram', 'Bible', 'm', NULL, 103),
    ('bible', 'asshur', 'Asshur', 'Bible', 'm', NULL, 104),
    ('bible', 'lud', 'Lud', 'Bible', 'm', NULL, 105),
    ('bible', 'elam', 'Elam', 'Bible', 'm', NULL, 106),
    ('bible', 'hul', 'Hul', 'Bible', 'm', NULL, 107),
    ('bible', 'mash', 'Mash', 'Bible', 'm', NULL, 108),
    ('bible', 'uz', 'Uz', 'Bible', 'm', NULL, 109),
    ('bible', 'gether', 'Gether', 'Bible', 'm', NULL, 110),
    ('bible', 'jokan', 'Jokan', 'Bible', 'm', NULL, 111),
    ('bible', 'almodad', 'Almodad', 'Bible', 'm', NULL, 112),
    ('bible', 'sheleph', 'Sheleph', 'Bible', 'm', NULL, 113),
    ('bible', 'hazarmaveth', 'Hazarmaveth', 'Bible', 'm', NULL, 114),
    ('bible', 'jerah', 'Jerah', 'Bible', 'm', NULL, 115),
    ('bible', 'hadoram', 'Hadoram', 'Bible', 'm', NULL, 116),
    ('bible', 'uzal', 'Uzal', 'Bible', 'm', NULL, 117),
    ('bible', 'diklah', 'Diklah', 'Bible', 'm', NULL, 118),
    ('bible', 'obal', 'Obal', 'Bible', 'm', NULL, 119),
    ('bible', 'abimael', 'Abimael', 'Bible', 'm', NULL, 120),
    ('bible', 'sheba-2', 'Sheba', 'Bible', 'm', NULL, 121),
    ('bible', 'ophir', 'Ophir', 'Bible', 'm', NULL, 122),
    ('bible', 'havilah-2', 'Havilah', 'Bible', 'm', NULL, 123),
    ('bible', 'jobab', 'Jobab', 'Bible', 'm', NULL, 124),
    ('bible', 'haran', 'Haran', 'Bible', 'm', NULL, 125),
    ('bible', 'milcah', 'Milcah', 'Bible', 'f', NULL, 126),
    ('bible', 'sarai', 'Sarai (Sarah)', 'Bible', 'f', NULL, 127),
    ('bible', 'lot', 'Lot', 'Bible', 'm', NULL, 128),
    ('bible', 'iscah', 'Iscah', 'Bible', 'f', NULL, 129),
    ('bible', 'tebah', 'Tebah', 'Bible', 'm', NULL, 130),
    ('bible', 'gaham', 'Gaham', 'Bible', 'm', NULL, 131),
    ('bible', 'thahash', 'Thahash', 'Bible', 'm', NULL, 132),
    ('bible', 'maachah', 'Maachah', 'Bible', 'm', NULL, 133),
    ('bible', 'bethuel', 'Bethuel', 'Bible', 'm', NULL, 134),
    ('bible', 'moab', 'Moab', 'Bible', 'm', NULL, 135),
    ('bible', 'benammi', 'Benammi', 'Bible', 'm', NULL, 136),
    ('bible', 'pildesh', 'Pildesh', 'Bible', 'm', NULL, 137),
    ('bible', 'jidlaph', 'Jidlaph', 'Bible', 'm', NULL, 138),
    ('bible', 'kemuel', 'Kemuel', 'Bible', 'm', NULL, 139),
    ('bible', 'aram-2', 'Aram', 'Bible', 'm', NULL, 140),
    ('bible', 'rachal', 'Rachal', 'Bible', 'f', NULL, 141),
    ('bible', 'bilhah', 'Bilhah', 'Bible', 'f', NULL, 142),
    ('bible', 'zalpah', 'Zalpah', 'Bible', 'f', NULL, 143),
    ('bible', 'esau', 'Esau', 'Bible', 'm', NULL, 144),
    ('bible', 'bashemath', 'Bashemath', 'Bible', 'f', NULL, 145),
    ('bible', 'nahath', 'Nahath', 'Bible', 'm', NULL, 146),
    ('bible', 'adbeel', 'Adbeel', 'Bible', 'm', NULL, 147),
    ('bible', 'mibsam', 'Mibsam', 'Bible', 'm', NULL, 148),
    ('bible', 'nephish', 'Nephish', 'Bible', 'm', NULL, 149),
    ('bible', 'mishma', 'Mishma', 'Bible', 'm', NULL, 150),
    ('bible', 'kedemah', 'Kedemah', 'Bible', 'm', NULL, 151),
    ('bible', 'dumah', 'Dumah', 'Bible', 'm', NULL, 152),
    ('bible', 'tema', 'Tema', 'Bible', 'm', NULL, 153),
    ('bible', 'jetur', 'Jetur', 'Bible', 'm', NULL, 154),
    ('bible', 'kendar', 'Kendar', 'Bible', 'm', NULL, 155),
    ('bible', 'massa', 'Massa', 'Bible', 'm', NULL, 156),
    ('bible', 'nebajoth', 'Nebajoth', 'Bible', 'm', NULL, 157),
    ('bible', 'hadar', 'Hadar', 'Bible', 'm', NULL, 158),
    ('bible', 'ephah', 'Ephah', 'Bible', 'm', NULL, 159),
    ('bible', 'epher', 'Epher', 'Bible', 'm', NULL, 160),
    ('bible', 'hanoch', 'Hanoch', 'Bible', 'm', NULL, 161),
    ('bible', 'abida', 'Abida', 'Bible', 'm', NULL, 162),
    ('bible', 'eldaah', 'Eldaah', 'Bible', 'm', NULL, 163),
    ('bible', 'hagar', 'Hagar', 'Bible', 'f', NULL, 164),
    ('bible', 'ishmael', 'Ishmael', 'Bible', 'm', NULL, 165),
    ('bible', 'dedan-2', 'Dedan', 'Bible', 'm', NULL, 166),
    ('bible', 'shuah', 'Shuah', 'Bible', 'm', NULL, 167),
    ('bible', 'sheba-3', 'Sheba', 'Bible', 'm', NULL, 168),
    ('bible', 'madan', 'Madan', 'Bible', 'm', NULL, 169),
    ('bible', 'ishbak', 'Ishbak', 'Bible', 'm', NULL, 170),
    ('bible', 'judith', 'Judith', 'Bible', 'f', NULL, 171),
    ('bible', 'keturah', 'Keturah', 'Bible', 'f', NULL, 172),
    ('bible', 'zemran', 'Zemran', 'Bible', 'm', NULL, 173),
    ('bible', 'jokshon', 'Jokshon', 'Bible', 'm', NULL, 174),
    ('bible', 'eve', 'Eve', 'Bible', 'f', NULL, 175),
    ('bible', 'cain', 'Cain', 'Bible', 'm', NULL, 176),
    ('bible', 'nahor-2', 'Nahor', 'Bible', 'm', NULL, 177),
    ('bible', 'lot-elder-daughter', 'Elder daughter of Lot', 'Bible', 'f', NULL, 178),
    ('bible', 'lot-younger-daughter', 'Younger daughter of Lot', 'Bible', 'f', NULL, 179),
    ('bible', 'jubal', 'Jubal', 'Bible', 'm', NULL, 180),
    ('bible', 'reuel-jethro', 'Reuel (Jethro)', 'Bible', 'm', NULL, 181),
    ('bible', 'aholitamah', 'Aholitamah', 'Bible', 'f', NULL, 182),
    ('bible', 'aeush', 'Aeush', 'Bible', 'm', NULL, 183),
    ('bible', 'jaalam', 'Jaalam', 'Bible', 'm', NULL, 184),
    ('bible', 'korah', 'Korah', 'Bible', 'm', NULL, 185),
    ('bible', 'anah', 'Anah', 'Bible', 'm', NULL, 186),
    ('bible', 'dishon', 'Dishon', 'Bible', 'm', NULL, 187),
    ('bible', 'hemden', 'Hemden', 'Bible', 'm', NULL, 188),
    ('bible', 'eshben', 'Eshben', 'Bible', 'm', NULL, 189),
    ('bible', 'ithran', 'Ithran', 'Bible', 'm', NULL, 190),
    ('bible', 'cheran', 'Cheran', 'Bible', 'm', NULL, 191),
    ('bible', 'zibeon', 'Zibeon', 'Bible', 'm', NULL, 192),
    ('bible', 'ajah', 'Ajah', 'Bible', 'm', NULL, 193),
    ('bible', 'seir', 'Seir', 'Bible', 'm', NULL, 194),
    ('bible', 'timna', 'Timna', 'Bible', 'm', NULL, 195),
    ('bible', 'lotan', 'Lotan', 'Bible', 'm', NULL, 196),
    ('bible', 'stobal', 'Stobal', 'Bible', 'm', NULL, 197),
    ('bible', 'ezer', 'Ezer', 'Bible', 'm', NULL, 198),
    ('bible', 'dishan', 'Dishan', 'Bible', 'm', NULL, 199),
    ('bible', 'uz-2', 'Uz', 'Bible', 'm', NULL, 200),
    ('bible', 'aran', 'Aran', 'Bible', 'm', NULL, 201),
    ('bible', 'bilhan', 'Bilhan', 'Bible', 'm', NULL, 202),
    ('bible', 'zaavan', 'Zaavan', 'Bible', 'm', NULL, 203),
    ('bible', 'akan', 'Akan', 'Bible', 'm', NULL, 204),
    ('bible', 'alvan', 'Alvan', 'Bible', 'm', NULL, 205),
    ('bible', 'manahath', 'Manahath', 'Bible', 'm', NULL, 206),
    ('bible', 'ebal', 'Ebal', 'Bible', 'm', NULL, 207),
    ('bible', 'shepho', 'Shepho', 'Bible', 'm', NULL, 208),
    ('bible', 'onam', 'Onam', 'Bible', 'm', NULL, 209),
    ('bible', 'hori', 'Hori', 'Bible', 'm', NULL, 210),
    ('bible', 'hemam', 'Hemam', 'Bible', 'm', NULL, 211),
    ('bible', 'zarah', 'Zarah', 'Bible', 'f', NULL, 212),
    ('bible', 'shanmah', 'Shanmah', 'Bible', 'f', NULL, 213),
    ('bible', 'zipporah', 'Zipporah', 'Bible', 'f', NULL, 214),
    ('bible', 'mizzah', 'Mizzah', 'Bible', 'm', NULL, 215),
    ('bible', 'follian-falach', 'Follian (Falach)', 'Bible', 'm', NULL, 216),
    ('bible', 'eithriall', 'Eithriall', 'Bible', 'm', NULL, 217),
    ('bible', 'irial-faidh', 'King Irial Faidh of Ireland', 'Bible', 'm', NULL, 218),
    ('bible', 'tamar-tephi', 'Princess Tamar Tephi of Judah', 'Bible', 'f', NULL, 219),
    ('bible', 'mattaniah', 'King Mattaniah (Zedekiah) of Judah', 'Bible', 'm', NULL, 220),
    ('bible', 'josiah', 'King Josiah of Judah', 'Bible', 'm', NULL, 221),
    ('bible', 'hammutal', 'Hammutal, daughter of Jeremiah', 'Bible', 'f', NULL, 222),
    ('bible', 'eochaid-i-heremon-ireland', 'Eochaid I (Heremon) Ireland', 'Bible', 'm', NULL, 223),
    ('bible', 'jeremiah', 'Jeremiah the Prophet', 'Bible', 'm', NULL, 224),
    ('bible', 'hilkiah', 'Hilkiah', 'Bible', 'm', NULL, 225),
    ('bible', 'gemariah', 'Gemariah', 'Bible', 'f', NULL, 226),
    ('bible', 'elasah', 'Elasah', 'Bible', 'f', NULL, 227),
    ('bible', 'shaphan', 'Shaphan', 'Bible', 'm', NULL, 228),
    ('bible', 'ahitub', 'Ahitub', 'Bible', 'm', NULL, 229),
    ('bible', 'amariah', 'Amariah', 'Bible', 'm', NULL, 230),
    ('bible', 'holdiah', 'Holdiah', 'Bible', 'f', NULL, 231),
    ('bible', 'ezra', 'Ezra', 'Bible', 'm', NULL, 232),
    ('bible', 'hanameel', 'Hanameel', 'Bible', 'm', NULL, 233),
    ('bible', 'shallum', 'Shallum', 'Bible', 'm', NULL, 234),
    ('bible', 'zadok', 'Zadok', 'Bible', 'm', NULL, 235),
    ('bible', 'azariah', 'Azariah', 'Bible', 'm', NULL, 236),
    ('bible', 'meraioth', 'Meraioth', 'Bible', 'm', NULL, 237),
    ('bible', 'zerahiah', 'Zerahiah', 'Bible', 'm', NULL, 238),
    ('bible', 'uzzi', 'Uzzi', 'Bible', 'm', NULL, 239),
    ('bible', 'bukki', 'Bukki', 'Bible', 'm', NULL, 240),
    ('bible', 'abishuah', 'Abishuah', 'Bible', 'm', NULL, 241),
    ('bible', 'phineas', 'Phineas', 'Bible', 'm', NULL, 242),
    ('bible', 'eleazer', 'Eleazer', 'Bible', 'm', NULL, 243),
    ('bible', 'aaron', 'Aaron', 'Bible', 'm', NULL, 244),
    ('bible', 'amram', 'Amram', 'Bible', 'm', NULL, 245),
    ('bible', 'kohath', 'Kohath', 'Bible', 'm', NULL, 246),
    ('bible', 'levi', 'Levi', 'Bible', 'm', NULL, 247),
    ('bible', 'joiadah', 'Joiadah', 'Bible', 'm', NULL, 248),
    ('bible', 'eliashib', 'Eliashib', 'Bible', 'm', NULL, 249),
    ('bible', 'joachim', 'Joachim', 'Bible', 'm', NULL, 250),
    ('bible', 'joshuah', 'Joshuah', 'Bible', 'm', NULL, 251),
    ('bible', 'josedech', 'Josedech', 'Bible', 'm', NULL, 252),
    ('bible', 'seriah', 'Seriah', 'Bible', 'm', NULL, 253),
    ('bible', 'jochebed', 'Jochebed', 'Bible', 'f', NULL, 254),
    ('bible', 'merari', 'Merari', 'Bible', 'm', NULL, 255),
    ('bible', 'libni', 'Libni', 'Bible', 'm', NULL, 256),
    ('bible', 'shimi', 'Shimi', 'Bible', 'm', NULL, 257),
    ('bible', 'mahali', 'Mahali', 'Bible', 'm', NULL, 258),
    ('bible', 'mushi', 'Mushi', 'Bible', 'm', NULL, 259),
    ('bible', 'moses', 'Moses', 'Bible', 'm', NULL, 260),
    ('bible', 'mirham', 'Mirham', 'Bible', 'f', NULL, 261),
    ('bible', 'elisheba', 'Elisheba', 'Bible', 'f', NULL, 262),
    ('bible', 'jehudisah', 'Jehudisah', 'Bible', 'f', NULL, 263),
    ('bible', 'jether', 'Jether', 'Bible', 'm', NULL, 264),
    ('bible', 'mered', 'Mered', 'Bible', 'm', NULL, 265),
    ('bible', 'ephar', 'Ephar', 'Bible', 'm', NULL, 266),
    ('bible', 'jalon', 'Jalon', 'Bible', 'm', NULL, 267),
    ('bible', 'mariam', 'Mariam', 'Bible', 'f', NULL, 268),
    ('bible', 'shammai', 'Shammai', 'Bible', 'm', NULL, 269),
    ('bible', 'ishbah', 'Ishbah', 'Bible', 'm', NULL, 270),
    ('bible', 'jerad', 'Jerad', 'Bible', 'm', NULL, 271),
    ('bible', 'heber', 'Heber', 'Bible', 'm', NULL, 272),
    ('bible', 'jekuthiel', 'Jekuthiel', 'Bible', 'm', NULL, 273),
    ('bible', 'eshteemca', 'Eshteemca', 'Bible', 'm', NULL, 274),
    ('bible', 'gedor', 'Gedor', 'Bible', 'm', NULL, 275),
    ('bible', 'socho', 'Socho', 'Bible', 'm', NULL, 276),
    ('bible', 'zanoah', 'Zanoah', 'Bible', 'm', NULL, 277),
    ('bible', 'reuben', 'Reuben', 'Bible', 'm', NULL, 278),
    ('bible', 'gershon', 'Gershon', 'Bible', 'm', NULL, 279),
    ('bible', 'libnah', 'Libnah', 'Bible', 'f', NULL, 280),
    ('bible', 'shallum-2', 'Shallum', 'Bible', 'm', NULL, 281),
    ('bible', 'mulek', 'Mulek', 'Bible', 'm', NULL, 282),
    ('bible', 'azaniah', 'Azaniah', 'Bible', 'm', NULL, 283),
    ('bible', 'johanan', 'Johanan', 'Bible', 'm', NULL, 284),
    ('bible', 'jehoiakim', 'Jehoiakim', 'Bible', 'm', NULL, 285),
    ('bible', 'jeconiah', 'Jeconiah', 'Bible', 'm', NULL, 286),
    ('bible', 'zedekiah', 'Zedekiah', 'Bible', 'm', NULL, 287),
    ('bible', 'assir', 'Assir', 'Bible', 'm', NULL, 288),
    ('bible', 'malchiram', 'Malchiram', 'Bible', 'm', NULL, 289),
    ('bible', 'pedaiah', 'Pedaiah', 'Bible', 'm', NULL, 290),
    ('bible', 'shenazar', 'Shenazar', 'Bible', 'm', NULL, 291),
    ('bible', 'jacamiah', 'Jacamiah', 'Bible', 'm', NULL, 292),
    ('bible', 'hoshama', 'Hoshama', 'Bible', 'm', NULL, 293),
    ('bible', 'nedabiah', 'Nedabiah', 'Bible', 'm', NULL, 294),
    ('bible', 'zerubbabel', 'Zerubbabel', 'Bible', 'm', NULL, 295),
    ('bible', 'shimei', 'Shimei', 'Bible', 'm', NULL, 296),
    ('bible', 'meshullam', 'Meshullam', 'Bible', 'm', NULL, 297),
    ('bible', 'hananiah', 'Hananiah', 'Bible', 'm', NULL, 298),
    ('bible', 'saeloith', 'Saeloith', 'Bible', 'f', NULL, 299),
    ('bible', 'rephaiah', 'Rephaiah', 'Bible', 'm', NULL, 300),
    ('bible', 'miriam', 'Miriam', 'Bible', 'm', NULL, 301),
    ('bible', 'salathiel', 'Salathiel', 'Bible', 'm', NULL, 302),
    ('bible', 'gershom', 'Gershom', 'Bible', 'm', NULL, 303),
    ('bible', 'hanoch-2', 'Hanoch', 'Bible', 'm', NULL, 304),
    ('bible', 'phallu', 'Phallu', 'Bible', 'm', NULL, 305),
    ('bible', 'hezron', 'Hezron', 'Bible', 'm', NULL, 306),
    ('bible', 'carmi', 'Carmi', 'Bible', 'm', NULL, 307),
    ('bible', 'ohad', 'Ohad', 'Bible', 'm', NULL, 308),
    ('bible', 'jachin', 'Jachin', 'Bible', 'm', NULL, 309),
    ('bible', 'zohar', 'Zohar', 'Bible', 'm', NULL, 310),
    ('bible', 'shaul', 'Shaul', 'Bible', 'm', NULL, 311),
    ('bible', 'jemeul', 'Jemeul', 'Bible', 'm', NULL, 312),
    ('bible', 'jamin', 'Jamin', 'Bible', 'm', NULL, 313),
    ('bible', 'shimea', 'Shimea', 'Bible', 'm', NULL, 314),
    ('bible', 'simeon', 'Simeon', 'Bible', 'm', NULL, 315),
    ('bible', 'jehoram', 'King Jehoram (Joram) of Judah', 'Bible', 'm', NULL, 316),
    ('bible', 'ahaziah', 'Ahaziah', 'Bible', 'm', NULL, 317),
    ('bible', 'athaliah', 'Athaliah', 'Bible', 'f', NULL, 318),
    ('bible', 'bathsheba', 'Bathsheba', 'Bible', 'f', NULL, 319),
    ('bible', 'garcia-ii', 'King García II of Navarre', 'Bible', 'm', NULL, 320),
    ('bible', 'chimene-ximena', 'Chimene (Ximena)', 'Bible', 'f', NULL, 321),
    ('bible', 'sancho-iii', 'King Sancho III of Navarre', 'Bible', 'm', NULL, 322),
    ('bible', 'munia-ninia', 'Munia (Ninia)', 'Bible', 'f', NULL, 323),
    ('bible', 'sancho-ii', 'Sancho II', 'Bible', 'm', NULL, 324),
    ('bible', 'urraca', 'Urraca', 'Bible', 'f', NULL, 325),
    ('bible', 'sancho-i', 'Sancho I', 'Bible', 'm', NULL, 326),
    ('bible', 'theuda-toda', 'Theuda (Toda)', 'Bible', 'f', NULL, 327),
    ('bible', 'ram', 'Ram', 'Bible', 'm', NULL, 328),
    ('bible', 'amminadab', 'Amminadab', 'Bible', 'm', NULL, 329),
    ('bible', 'morianton', 'Morianton', 'Bible', 'm', NULL, 330),
    ('bible', 'rahab-rachab', 'Rahab (Rachab)', 'Bible', 'f', NULL, 331),
    ('bible', 'salmon', 'Salmon', 'Bible', 'm', NULL, 332),
    ('bible', 'shelah', 'Shelah', 'Bible', 'm', NULL, 333),
    ('bible', 'ruth', 'Ruth of Moab', 'Bible', 'f', NULL, 334),
    ('bible', 'onan', 'Onan', 'Bible', 'm', NULL, 335),
    ('bible', 'boas', 'Boas', 'Bible', 'm', NULL, 336),
    ('bible', 'obed', 'Obed', 'Bible', 'm', NULL, 337),
    ('bible', 'riplakish', 'Riplakish', 'Bible', 'm', NULL, 338),
    ('bible', 'jesse', 'Jesse', 'Bible', 'm', NULL, 339),
    ('bible', 'pharez', 'Pharez', 'Bible', 'm', NULL, 340),
    ('bible', 'hezron-2', 'Hezron', 'Bible', 'm', NULL, 341),
    ('bible', 'vingener', 'Vingener', 'Bible', 'm', NULL, 342),
    ('bible', 'tror-thor', 'Tror (Thor)', 'Bible', 'm', NULL, 343),
    ('bible', 'priam-daughter', 'Daughter of Priam', 'Bible', 'f', NULL, 344),
    ('bible', 'priam', 'King Priam of Troy', 'Bible', 'm', NULL, 345),
    ('bible', 'lamoedon', 'Lamoedon', 'Bible', 'm', NULL, 346),
    ('bible', 'ilus', 'Ilus', 'Bible', 'm', NULL, 347),
    ('bible', 'tros', 'King Tros of Troy', 'Bible', 'm', NULL, 348),
    ('bible', 'erichthonius', 'Erichthonius', 'Bible', 'm', NULL, 349),
    ('bible', 'darda', 'Darda', 'Bible', 'm', NULL, 350),
    ('bible', 'zarah-2', 'Zarah', 'Bible', 'm', NULL, 351),
    ('bible', 'tamar', 'Tamar', 'Bible', 'f', NULL, 352),
    ('bible', 'hamul', 'Hamul', 'Bible', 'm', NULL, 353),
    ('bible', 'memnon', 'Memnon', 'Bible', 'm', NULL, 354),
    ('bible', 'silvius', 'Silvius', 'Bible', 'm', NULL, 355),
    ('bible', 'aeneas', 'Aeneas', 'Bible', 'm', NULL, 356),
    ('bible', 'capps', 'Capps', 'Bible', 'm', NULL, 357),
    ('bible', 'assaracus', 'Assaracus', 'Bible', 'm', NULL, 358),
    ('bible', 'shuah-2', 'Shuah', 'Bible', 'f', NULL, 359),
    ('bible', 'rehoboam-roboam', 'Rehoboam (Roboam)', 'Bible', 'm', NULL, 360),
    ('bible', 'nathan', 'Nathan', 'Bible', 'm', NULL, 361),
    ('bible', 'abia', 'Abia', 'Bible', 'm', NULL, 362),
    ('bible', 'david', 'King David of Judah and Israel', 'Bible', 'm', NULL, 363),
    ('bible', 'asa', 'King Asa of Judah', 'Bible', 'm', NULL, 364),
    ('bible', 'shabod', 'Shabod', 'Bible', 'm', NULL, 365),
    ('bible', 'josaphat', 'Josaphat', 'Bible', 'm', NULL, 366),
    ('bible', 'nabah', 'Princess Nabah', 'Bible', 'f', NULL, 367),
    ('bible', 'dinah', 'Dinah', 'Bible', 'f', NULL, 368),
    ('bible', 'joash', 'King Joash of Judah', 'Bible', 'm', NULL, 369),
    ('bible', 'amaziah', 'Amaziah', 'Bible', 'm', NULL, 370),
    ('bible', 'solomon', 'King Solomon of Judah', 'Bible', 'm', NULL, 371),
    ('bible', 'azuarius', 'Azuarius', 'Bible', 'm', NULL, 372),
    ('bible', 'nashon-naasson', 'Nashon (Naasson)', 'Bible', 'm', NULL, 373),
    ('bible', 'er', 'Er', 'Bible', 'm', NULL, 374),
    ('bible', 'judah-judas', 'Judah (Judas)', 'Bible', 'm', NULL, 375),
    ('bible', 'brutus', 'Brutus of Britain', 'Bible', 'm', NULL, 376),
    ('bible', 'anchises', 'Anchises', 'Bible', 'm', NULL, 377),
    ('bible', 'tola', 'Tola', 'Bible', 'm', NULL, 378),
    ('bible', 'shimron', 'Shimron', 'Bible', 'm', NULL, 379),
    ('bible', 'phuvah', 'Phuvah', 'Bible', 'm', NULL, 380),
    ('bible', 'job', 'Job', 'Bible', 'm', NULL, 381),
    ('bible', 'issachar', 'Issachar', 'Bible', 'm', NULL, 382),
    ('bible', 'jahleel', 'Jahleel', 'Bible', 'm', NULL, 383),
    ('bible', 'sered', 'Sered', 'Bible', 'm', NULL, 384),
    ('bible', 'elon', 'Elon', 'Bible', 'm', NULL, 385),
    ('bible', 'zebulun', 'Zebulun', 'Bible', 'm', NULL, 386),
    ('bible', 'uzziah-azariah', 'Uzziah (Azariah)', 'Bible', 'm', NULL, 387),
    ('bible', 'jotham', 'King Jotham of Judah', 'Bible', 'm', NULL, 388),
    ('bible', 'ahaz', 'Ahaz', 'Bible', 'm', NULL, 389),
    ('bible', 'hezekiah', 'Hezekiah', 'Bible', 'm', NULL, 390),
    ('bible', 'manasseh', 'Manasseh', 'Bible', 'm', NULL, 391),
    ('bible', 'milcah-2', 'Milcah', 'Bible', 'f', NULL, 392),
    ('bible', 'hoglah', 'Hoglah', 'Bible', 'f', NULL, 393),
    ('bible', 'noah-2', 'Noah', 'Bible', 'f', NULL, 394),
    ('bible', 'zelophehad', 'Zelophehad', 'Bible', 'm', NULL, 395),
    ('bible', 'hepher', 'Hepher', 'Bible', 'm', NULL, 396),
    ('bible', 'bashan', 'Bashan', 'Bible', 'm', NULL, 397),
    ('bible', 'gilead', 'Gilead', 'Bible', 'm', NULL, 398),
    ('bible', 'machir', 'MacHir', 'Bible', 'm', NULL, 399),
    ('bible', 'shemida', 'Shemida', 'Bible', 'm', NULL, 400),
    ('bible', 'hepher-2', 'Hepher', 'Bible', 'm', NULL, 401),
    ('bible', 'shechem', 'Shechem', 'Bible', 'm', NULL, 402),
    ('bible', 'asriel', 'Asriel', 'Bible', 'm', NULL, 403),
    ('bible', 'helek', 'Helek', 'Bible', 'm', NULL, 404),
    ('bible', 'abiezer', 'Abiezer', 'Bible', 'm', NULL, 405),
    ('bible', 'ephraim', 'Ephraim', 'Bible', 'm', NULL, 406),
    ('bible', 'manasseh-2', 'Manasseh', 'Bible', 'm', NULL, 407),
    ('bible', 'asenath', 'Asenath', 'Bible', 'f', NULL, 408),
    ('bible', 'joseph', 'Joseph', 'Bible', 'm', NULL, 409),
    ('bible', 'shillem', 'Shillem', 'Bible', 'm', NULL, 410),
    ('bible', 'jezer', 'Jezer', 'Bible', 'm', NULL, 411),
    ('bible', 'guni', 'Guni', 'Bible', 'm', NULL, 412),
    ('bible', 'jahzeel', 'Jahzeel', 'Bible', 'm', NULL, 413),
    ('bible', 'naphtali', 'Naphtali', 'Bible', 'm', NULL, 414),
    ('bible', 'hushim', 'Hushim', 'Bible', 'm', NULL, 415),
    ('bible', 'dan', 'Dan', 'Bible', 'm', NULL, 416),
    ('bible', 'shule', 'Shule', 'Bible', 'm', NULL, 417),
    ('bible', 'heth-2', 'Heth', 'Bible', 'm', NULL, 418),
    ('bible', 'shez', 'Shez', 'Bible', 'm', NULL, 419),
    ('bible', 'malchiel', 'Malchiel', 'Bible', 'm', NULL, 420),
    ('bible', 'heber-2', 'Heber', 'Bible', 'm', NULL, 421),
    ('bible', 'amon', 'King Amon of Judah', 'Bible', 'm', NULL, 422),
    ('bible', 'joseph-2', 'Joseph', 'Bible', 'm', NULL, 423),
    ('bible', 'mattathias', 'Mattathias', 'Bible', 'm', NULL, 424),
    ('bible', 'simon-daughter', 'Daughter of Simon the Just', 'Bible', 'f', NULL, 425),
    ('bible', 'semei', 'Semei', 'Bible', 'm', NULL, 426),
    ('bible', 'joseph-3', 'Joseph', 'Bible', 'm', NULL, 427),
    ('bible', 'juda', 'Juda', 'Bible', 'm', NULL, 428),
    ('bible', 'joanna', 'Joanna', 'Bible', 'm', NULL, 429),
    ('bible', 'rhesa', 'Rhesa', 'Bible', 'm', NULL, 430),
    ('bible', 'zorobabel', 'Zorobabel', 'Bible', 'm', NULL, 431),
    ('bible', 'salathiel-2', 'Salathiel', 'Bible', 'm', NULL, 432),
    ('bible', 'neri', 'Neri', 'Bible', 'm', NULL, 433),
    ('bible', 'melchi', 'Melchi', 'Bible', 'm', NULL, 434),
    ('bible', 'addi', 'Addi', 'Bible', 'm', NULL, 435),
    ('bible', 'cosam', 'Cosam', 'Bible', 'm', NULL, 436),
    ('bible', 'elmodam', 'Elmodam', 'Bible', 'm', NULL, 437),
    ('bible', 'er-2', 'Er', 'Bible', 'm', NULL, 438),
    ('bible', 'jose', 'Jose', 'Bible', 'm', NULL, 439),
    ('bible', 'eliezer', 'Eliezer', 'Bible', 'm', NULL, 440),
    ('bible', 'jorim', 'Jorim', 'Bible', 'm', NULL, 441),
    ('bible', 'jesus', 'Jesus Christ', 'Bible', 'm', NULL, 442),
    ('bible', 'levi-2', 'Levi', 'Bible', 'm', NULL, 443),
    ('bible', 'simeon-2', 'Simeon', 'Bible', 'm', NULL, 444),
    ('bible', 'juda-2', 'Juda', 'Bible', 'm', NULL, 445),
    ('bible', 'joseph-4', 'Joseph', 'Bible', 'm', NULL, 446),
    ('bible', 'eliakim', 'Eliakim', 'Bible', 'm', NULL, 447),
    ('bible', 'melea', 'Melea', 'Bible', 'm', NULL, 448),
    ('bible', 'menan', 'Menan', 'Bible', 'm', NULL, 449),
    ('bible', 'mattatha', 'Mattatha', 'Bible', 'm', NULL, 450),
    ('bible', 'amalech', 'Amalech', 'Bible', 'm', NULL, 451),
    ('bible', 'beli', 'King Beli the Great of the Britons', 'Bible', 'm', NULL, 452),
    ('bible', 'anna', 'Anna, cousin of Joseph', 'Bible', 'f', NULL, 453),
    ('bible', 'matthat', 'Matthat', 'Bible', 'm', NULL, 454),
    ('bible', 'melchi-2', 'Melchi', 'Bible', 'm', NULL, 455),
    ('bible', 'janna', 'Janna', 'Bible', 'm', NULL, 456),
    ('bible', 'bran', 'Bran the Blessed', 'Bible', 'm', NULL, 457),
    ('bible', 'penardin', 'Penardin', 'Bible', 'm', NULL, 458),
    ('bible', 'llyr', 'Llyr Lediaith (King Lear)', 'Bible', 'f', NULL, 459),
    ('bible', 'azor', 'Azor', 'Bible', 'm', NULL, 460),
    ('bible', 'mahlah', 'Mahlah', 'Bible', 'f', NULL, 461),
    ('bible', 'aodh-glas', 'Aodh Glas', 'Bible', 'm', NULL, 462),
    ('bible', 'manogan', 'Manogan', 'Bible', 'm', NULL, 463),
    ('bible', 'lud-britons', 'King Lud of the Britons', 'Bible', 'm', NULL, 464),
    ('bible', 'sadoc', 'Sadoc', 'Bible', 'm', NULL, 465),
    ('bible', 'eleazar', 'Eleazar', 'Bible', 'm', NULL, 466),
    ('bible', 'achim', 'Achim', 'Bible', 'm', NULL, 467),
    ('bible', 'eliud', 'Eliud', 'Bible', 'm', NULL, 468),
    ('bible', 'heli', 'Heli', 'Bible', 'm', NULL, 469),
    ('bible', 'jacob-2', 'Jacob', 'Bible', 'm', NULL, 470),
    ('bible', 'matthan', 'Matthan', 'Bible', 'm', NULL, 471),
    ('bible', 'abiud', 'Abiud', 'Bible', 'm', NULL, 472),
    ('bible', 'salathiel-3', 'Salathiel', 'Bible', 'm', NULL, 473),
    ('bible', 'jechonias', 'Jechonias', 'Bible', 'm', NULL, 474),
    ('bible', 'josias', 'Josias', 'Bible', 'm', NULL, 475),
    ('bible', 'amon-2', 'Amon', 'Bible', 'm', NULL, 476),
    ('bible', 'manasses', 'Manasses', 'Bible', 'm', NULL, 477),
    ('bible', 'ezekias', 'Ezekias', 'Bible', 'm', NULL, 478),
    ('bible', 'achaz', 'Achaz', 'Bible', 'm', NULL, 479),
    ('bible', 'joatham', 'Joatham', 'Bible', 'm', NULL, 480),
    ('bible', 'ozias', 'Ozias', 'Bible', 'm', NULL, 481),
    ('bible', 'mattathias-2', 'Mattathias', 'Bible', 'm', NULL, 482),
    ('bible', 'maath', 'Maath', 'Bible', 'm', NULL, 483),
    ('bible', 'nagga', 'Nagga', 'Bible', 'm', NULL, 484),
    ('bible', 'esli', 'Esli', 'Bible', 'm', NULL, 485),
    ('bible', 'omer', 'Omer', 'Bible', 'm', NULL, 486),
    ('bible', 'benjaman', 'Benjaman', 'Bible', 'm', NULL, 487),
    ('bible', 'emer', 'Emer', 'Bible', 'm', NULL, 488),
    ('bible', 'kib', 'Kib', 'Bible', 'm', NULL, 489),
    ('bible', 'elon-2', 'Elon', 'Bible', 'm', NULL, 490),
    ('bible', 'orihah', 'Orihah', 'Bible', 'm', NULL, 491),
    ('bible', 'ezbon', 'Ezbon', 'Bible', 'm', NULL, 492),
    ('bible', 'zorobabel-2', 'Zorobabel', 'Bible', 'm', NULL, 493),
    ('bible', 'shuni', 'Shuni', 'Bible', 'm', NULL, 494),
    ('bible', 'arodi', 'Arodi', 'Bible', 'm', NULL, 495),
    ('bible', 'haggi', 'Haggi', 'Bible', 'm', NULL, 496),
    ('bible', 'eri', 'Eri', 'Bible', 'm', NULL, 497),
    ('bible', 'ziphion', 'Ziphion', 'Bible', 'm', NULL, 498),
    ('bible', 'gad', 'Gad', 'Bible', 'm', NULL, 499),
    ('bible', 'sigurd-i', 'King Sigurd I of Norway', 'Bible', 'm', NULL, 500),
    ('bible', 'tirzah', 'Tirzah', 'Bible', 'f', NULL, 501),
    ('bible', 'elizabeth', 'Elizabeth, cousin of Mary', 'Bible', 'f', NULL, 502),
    ('bible', 'coriantum', 'Coriantum', 'Bible', 'm', NULL, 503),
    ('bible', 'com', 'Com', 'Bible', 'm', NULL, 504),
    ('bible', 'isui', 'Isui', 'Bible', 'm', NULL, 505),
    ('bible', 'ishuah', 'Ishuah', 'Bible', 'm', NULL, 506),
    ('bible', 'enos-2', 'Enos', 'Bible', 'm', NULL, 507),
    ('bible', 'beriah', 'Beriah', 'Bible', 'm', NULL, 508),
    ('bible', 'ashbel', 'Ashbel', 'Bible', 'm', NULL, 509),
    ('bible', 'jarom', 'Jarom', 'Bible', 'm', NULL, 510),
    ('bible', 'omni', 'Omni', 'Bible', 'm', NULL, 511),
    ('bible', 'chemish', 'Chemish', 'Bible', 'm', NULL, 512),
    ('bible', 'amaron', 'Amaron', 'Bible', 'm', NULL, 513),
    ('bible', 'mohonria-moriancuma', 'Mohonria Moriancuma', 'Bible', 'm', NULL, 514),
    ('bible', 'becher', 'Becher', 'Bible', 'm', NULL, 515),
    ('bible', 'ard', 'Ard', 'Bible', 'm', NULL, 516),
    ('bible', 'naaman', 'Naaman', 'Bible', 'm', NULL, 517),
    ('bible', 'huppim', 'Huppim', 'Bible', 'm', NULL, 518),
    ('bible', 'naum', 'Naum', 'Bible', 'm', NULL, 519),
    ('bible', 'amos', 'Amos', 'Bible', 'm', NULL, 520),
    ('bible', 'jonan', 'Jonan', 'Bible', 'm', NULL, 521),
    ('bible', 'muppim', 'Muppim', 'Bible', 'm', NULL, 522),
    ('bible', 'eli', 'Eli', 'Bible', 'm', NULL, 523),
    ('bible', 'gera', 'Gera', 'Bible', 'm', NULL, 524),
    ('bible', 'lehi', 'Lehi', 'Bible', 'm', NULL, 525),
    ('bible', 'iddo', 'Iddo', 'Bible', 'm', NULL, 526),
    ('bible', 'jacob-3', 'Jacob', 'Bible', 'm', NULL, 527),
    ('bible', 'joeph', 'Joeph', 'Bible', 'm', NULL, 528),
    ('bible', 'nephi', 'Nephi', 'Bible', 'm', NULL, 529),
    ('bible', 'sam', 'Sam', 'Bible', 'm', NULL, 530),
    ('bible', 'lemul', 'Lemul', 'Bible', 'm', NULL, 531),
    ('bible', 'laman', 'Laman', 'Bible', 'm', NULL, 532),
    ('bible', 'sariah', 'Sariah', 'Bible', 'f', NULL, 533),
    ('bible', 'belah', 'Belah', 'Bible', 'm', NULL, 534),
    ('bible', 'rosh', 'Rosh', 'Bible', 'm', NULL, 535),
    ('bible', 'sarah', 'Sarah', 'Bible', 'm', NULL, 536),
    ('bible', 'jimnah', 'Jimnah', 'Bible', 'm', NULL, 537),
    ('bible', 'asher', 'Asher', 'Bible', 'm', NULL, 538),
    ('bible', 'zachariah', 'Zachariah', 'Bible', 'm', NULL, 539),
    ('bible', 'john-baptist', 'John the Baptist', 'Bible', 'm', NULL, 540),
    ('bible', 'levi-3', 'Levi', 'Bible', 'm', NULL, 541),
    ('bible', 'joseph-5', 'Joseph', 'Bible', 'm', NULL, 542),
    ('bible', 'joseph-6', 'Joseph', 'Bible', 'm', NULL, 543),
    ('bible', 'areli', 'Areli', 'Bible', 'm', NULL, 544),
    ('bible', 'eliakim-2', 'Eliakim', 'Bible', 'm', NULL, 545),
    ('bible', 'mary', 'Mary', 'Bible', 'f', NULL, 546),
    ('bible', 'matthat-2', 'Matthat', 'Bible', 'm', NULL, 547),
    ('bible', 'kim', 'Kim', 'Bible', 'm', NULL, 548),
    ('bible', 'levi-4', 'Levi', 'Bible', 'm', NULL, 549),
    ('bible', 'corom', 'Corom', 'Bible', 'm', NULL, 550),
    ('bible', 'kish', 'Kish', 'Bible', 'm', NULL, 551),
    ('bible', 'lib', 'Lib', 'Bible', 'm', NULL, 552),
    ('bible', 'heth-3', 'Heth', 'Bible', 'm', NULL, 553),
    ('bible', 'aaron-2', 'Aaron', 'Bible', 'm', NULL, 554),
    ('bible', 'amnigaddah', 'Amnigaddah', 'Bible', 'm', NULL, 555),
    ('bible', 'coriantam', 'Coriantam', 'Bible', 'm', NULL, 556),
    ('bible', 'shiblon', 'Shiblon', 'Bible', 'm', NULL, 557),
    ('bible', 'seth-2', 'Seth', 'Bible', 'm', NULL, 558),
    ('bible', 'anah-2', 'Anah', 'Bible', 'm', NULL, 559),
    ('bible', 'ethem', 'Ethem', 'Bible', 'm', NULL, 560),
    ('bible', 'moron', 'Moron', 'Bible', 'm', NULL, 561),
    ('bible', 'coriantor', 'Coriantor', 'Bible', 'm', NULL, 562),
    ('bible', 'ether', 'Ether', 'Bible', 'm', NULL, 563),
    ('bible', 'com-2', 'Com', 'Bible', 'm', NULL, 564),
    ('bible', 'pagag', 'Pagag', 'Bible', 'm', NULL, 565),
    ('bible', 'jacon', 'Jacon', 'Bible', 'm', NULL, 566),
    ('bible', 'father-of-jared', 'Father of Jared', 'Bible', 'm', NULL, 567),
    ('bible', 'corianumr', 'Corianumr', 'Bible', 'm', NULL, 568),
    ('bible', 'a-daughter-of-jared', 'A Daughter of Jared', 'Bible', 'f', NULL, 569),
    ('bible', 'jared-2', 'Jared', 'Bible', 'm', NULL, 570),
    ('bible', 'gilgah', 'Gilgah', 'Bible', 'm', NULL, 571),
    ('bible', 'mahah', 'Mahah', 'Bible', 'm', NULL, 572),
    ('bible', 'a-son-of-alish', 'A Son of Alish', 'Bible', 'm', NULL, 573),
    ('bible', 'jared-3', 'Jared', 'Bible', 'm', NULL, 574),
    ('bible', 'esrom', 'Esrom', 'Bible', 'm', NULL, 575),
    ('bible', 'nimrah', 'Nimrah', 'Bible', 'm', NULL, 576),
    ('bible', 'akish', 'Akish', 'Bible', 'm', NULL, 577),
    ('bible', 'corihor', 'Corihor', 'Bible', 'm', NULL, 578),
    ('bible', 'noah-3', 'Noah', 'Bible', 'm', NULL, 579),
    ('bible', 'cohor', 'Cohor', 'Bible', 'm', NULL, 580),
    ('bible', 'cohor-2', 'Cohor', 'Bible', 'm', NULL, 581),
    ('bible', 'nimrod-2', 'Nimrod', 'Bible', 'm', NULL, 582);

-- ── Families (317, each followed by its members) ───────────────────────────────────────────────
-- bible-f1: Mizraim → Ludim, Anamim, Lehabim, Nephtuihim, Pethusim, Caphtorim, Casluhim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f1', 'mizraim', 'parent', 0),
    ('bible', 'bible-f1', 'ludim', 'child', 1),
    ('bible', 'bible-f1', 'anamim', 'child', 2),
    ('bible', 'bible-f1', 'lehabim', 'child', 3),
    ('bible', 'bible-f1', 'nephtuihim', 'child', 4),
    ('bible', 'bible-f1', 'pethusim', 'child', 5),
    ('bible', 'bible-f1', 'caphtorim', 'child', 6),
    ('bible', 'bible-f1', 'casluhim', 'child', 7);
-- bible-f2: Ham + Egyptus → Cush, Phut, Canaan, Mizraim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f2', 'ham', 'parent', 8),
    ('bible', 'bible-f2', 'egyptus', 'parent', 9),
    ('bible', 'bible-f2', 'cush', 'child', 10),
    ('bible', 'bible-f2', 'phut', 'child', 11),
    ('bible', 'bible-f2', 'canaan', 'child', 12),
    ('bible', 'bible-f2', 'mizraim', 'child', 13);
-- bible-f3: Cush → Raamah, Sabtah, Havilah, Sabtecha, Seba, Nimrod
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f3', 'cush', 'parent', 14),
    ('bible', 'bible-f3', 'raamah', 'child', 15),
    ('bible', 'bible-f3', 'sabtah', 'child', 16),
    ('bible', 'bible-f3', 'havilah', 'child', 17),
    ('bible', 'bible-f3', 'sabtecha', 'child', 18),
    ('bible', 'bible-f3', 'seba', 'child', 19),
    ('bible', 'bible-f3', 'nimrod', 'child', 20);
-- bible-f4: Raamah → Sheba, Dedan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f4', 'raamah', 'parent', 21),
    ('bible', 'bible-f4', 'sheba', 'child', 22),
    ('bible', 'bible-f4', 'dedan', 'child', 23);
-- bible-f5: Canaan → Sidon, Heth, Jebusite, Amorite, Girgassite, Hivite, Arkite, Sirite, Arvadite, Zemarite, Hamathite
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f5', 'canaan', 'parent', 24),
    ('bible', 'bible-f5', 'sidon', 'child', 25),
    ('bible', 'bible-f5', 'heth', 'child', 26),
    ('bible', 'bible-f5', 'jebusite', 'child', 27),
    ('bible', 'bible-f5', 'amorite', 'child', 28),
    ('bible', 'bible-f5', 'girgassite', 'child', 29),
    ('bible', 'bible-f5', 'hivite', 'child', 30),
    ('bible', 'bible-f5', 'arkite', 'child', 31),
    ('bible', 'bible-f5', 'sirite', 'child', 32),
    ('bible', 'bible-f5', 'arvadite', 'child', 33),
    ('bible', 'bible-f5', 'zemarite', 'child', 34),
    ('bible', 'bible-f5', 'hamathite', 'child', 35);
-- bible-f6: Nahor + Reumah → Tebah, Gaham, Thahash, Maachah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f6', 'nahor-2', 'parent', 36),
    ('bible', 'bible-f6', 'reumah', 'parent', 37),
    ('bible', 'bible-f6', 'tebah', 'child', 38),
    ('bible', 'bible-f6', 'gaham', 'child', 39),
    ('bible', 'bible-f6', 'thahash', 'child', 40),
    ('bible', 'bible-f6', 'maachah', 'child', 41);
-- bible-f7: Jacob (Israel) + Leah → Levi, Simeon, Judah (Judas), Zebulun, Reuben, Dinah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f7', 'jacob', 'parent', 42),
    ('bible', 'bible-f7', 'leah', 'parent', 43),
    ('bible', 'bible-f7', 'levi', 'child', 44),
    ('bible', 'bible-f7', 'simeon', 'child', 45),
    ('bible', 'bible-f7', 'judah-judas', 'child', 46),
    ('bible', 'bible-f7', 'zebulun', 'child', 47),
    ('bible', 'bible-f7', 'reuben', 'child', 48),
    ('bible', 'bible-f7', 'dinah', 'child', 49);
-- bible-f8: Leah (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f8', 'leah', 'parent', 50);
-- bible-f9: Laban → Leah, Rachal
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f9', 'laban', 'parent', 51),
    ('bible', 'bible-f9', 'leah', 'child', 52),
    ('bible', 'bible-f9', 'rachal', 'child', 53);
-- bible-f10: Jacob (Israel) + Rachal → Joseph, Benjaman
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f10', 'jacob', 'parent', 54),
    ('bible', 'bible-f10', 'rachal', 'parent', 55),
    ('bible', 'bible-f10', 'joseph', 'child', 56),
    ('bible', 'bible-f10', 'benjaman', 'child', 57);
-- bible-f11: Jacob (Israel) + Bilhah → Dan, Naphtali
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f11', 'jacob', 'parent', 58),
    ('bible', 'bible-f11', 'bilhah', 'parent', 59),
    ('bible', 'bible-f11', 'dan', 'child', 60),
    ('bible', 'bible-f11', 'naphtali', 'child', 61);
-- bible-f12: Jacob (Israel) + Zalpah → Gad, Asher
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f12', 'jacob', 'parent', 62),
    ('bible', 'bible-f12', 'zalpah', 'parent', 63),
    ('bible', 'bible-f12', 'gad', 'child', 64),
    ('bible', 'bible-f12', 'asher', 'child', 65);
-- bible-f13: Isaac + Rebekah → Jacob (Israel), Esau
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f13', FALSE, 12);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f13', 'isaac', 'parent', 66),
    ('bible', 'bible-f13', 'rebekah', 'parent', 67),
    ('bible', 'bible-f13', 'jacob', 'child', 68),
    ('bible', 'bible-f13', 'esau', 'child', 69);
-- bible-f14: Abraham (Abram) + Sarai (Sarah) → Isaac
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f14', FALSE, 13);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f14', 'abraham-abram', 'parent', 70),
    ('bible', 'bible-f14', 'sarai', 'parent', 71),
    ('bible', 'bible-f14', 'isaac', 'child', 72);
-- bible-f15: Bethuel → Rebekah, Laban
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f15', FALSE, 14);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f15', 'bethuel', 'parent', 73),
    ('bible', 'bible-f15', 'rebekah', 'child', 74),
    ('bible', 'bible-f15', 'laban', 'child', 75);
-- bible-f16: Abraham (Abram) + Hagar → Ishmael
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f16', FALSE, 15);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f16', 'abraham-abram', 'parent', 76),
    ('bible', 'bible-f16', 'hagar', 'parent', 77),
    ('bible', 'bible-f16', 'ishmael', 'child', 78);
-- bible-f17: Abraham (Abram) + Keturah → Zemran, Jokshon, Madan, Ishbak, Shuah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f17', FALSE, 16);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f17', 'abraham-abram', 'parent', 79),
    ('bible', 'bible-f17', 'keturah', 'parent', 80),
    ('bible', 'bible-f17', 'zemran', 'child', 81),
    ('bible', 'bible-f17', 'jokshon', 'child', 82),
    ('bible', 'bible-f17', 'madan', 'child', 83),
    ('bible', 'bible-f17', 'ishbak', 'child', 84),
    ('bible', 'bible-f17', 'shuah', 'child', 85);
-- bible-f18: Terah → Abraham (Abram), Haran, Nahor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f18', FALSE, 17);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f18', 'terah', 'parent', 86),
    ('bible', 'bible-f18', 'abraham-abram', 'child', 87),
    ('bible', 'bible-f18', 'haran', 'child', 88),
    ('bible', 'bible-f18', 'nahor-2', 'child', 89);
-- bible-f19: Nahor → Terah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f19', FALSE, 18);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f19', 'nahor', 'parent', 90),
    ('bible', 'bible-f19', 'terah', 'child', 91);
-- bible-f20: Serug → Nahor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f20', FALSE, 19);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f20', 'serug', 'parent', 92),
    ('bible', 'bible-f20', 'nahor', 'child', 93);
-- bible-f21: Reu → Serug
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f21', FALSE, 20);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f21', 'reu', 'parent', 94),
    ('bible', 'bible-f21', 'serug', 'child', 95);
-- bible-f22: Peleg → Reu
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f22', FALSE, 21);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f22', 'peleg', 'parent', 96),
    ('bible', 'bible-f22', 'reu', 'child', 97);
-- bible-f23: Eber → Jokan, Peleg
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f23', FALSE, 22);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f23', 'eber', 'parent', 98),
    ('bible', 'bible-f23', 'jokan', 'child', 99),
    ('bible', 'bible-f23', 'peleg', 'child', 100);
-- bible-f24: Salah → Eber
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f24', FALSE, 23);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f24', 'salah', 'parent', 101),
    ('bible', 'bible-f24', 'eber', 'child', 102);
-- bible-f25: Arphaxad → Salah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f25', FALSE, 24);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f25', 'arphaxad', 'parent', 103),
    ('bible', 'bible-f25', 'salah', 'child', 104);
-- bible-f26: Shem → Arphaxad, Aram, Asshur, Lud, Elam
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f26', FALSE, 25);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f26', 'shem', 'parent', 105),
    ('bible', 'bible-f26', 'arphaxad', 'child', 106),
    ('bible', 'bible-f26', 'aram', 'child', 107),
    ('bible', 'bible-f26', 'asshur', 'child', 108),
    ('bible', 'bible-f26', 'lud', 'child', 109),
    ('bible', 'bible-f26', 'elam', 'child', 110);
-- bible-f27: Noah + Titea → Shem, Ham, Japheth
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f27', FALSE, 26);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f27', 'noah', 'parent', 111),
    ('bible', 'bible-f27', 'titea', 'parent', 112),
    ('bible', 'bible-f27', 'shem', 'child', 113),
    ('bible', 'bible-f27', 'ham', 'child', 114),
    ('bible', 'bible-f27', 'japheth', 'child', 115);
-- bible-f28: Lamech → Noah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f28', FALSE, 27);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f28', 'lamech', 'parent', 116),
    ('bible', 'bible-f28', 'noah', 'child', 117);
-- bible-f29: Methuselah → Lamech
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f29', FALSE, 28);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f29', 'methuselah', 'parent', 118),
    ('bible', 'bible-f29', 'lamech', 'child', 119);
-- bible-f30: Enoch → Methuselah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f30', FALSE, 29);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f30', 'enoch', 'parent', 120),
    ('bible', 'bible-f30', 'methuselah', 'child', 121);
-- bible-f31: Jared → Enoch
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f31', FALSE, 30);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f31', 'jared', 'parent', 122),
    ('bible', 'bible-f31', 'enoch', 'child', 123);
-- bible-f32: Mahalaleel → Jared
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f32', FALSE, 31);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f32', 'mahalaleel', 'parent', 124),
    ('bible', 'bible-f32', 'jared', 'child', 125);
-- bible-f33: Cainan → Mahalaleel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f33', FALSE, 32);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f33', 'cainan', 'parent', 126),
    ('bible', 'bible-f33', 'mahalaleel', 'child', 127);
-- bible-f34: Enos → Cainan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f34', FALSE, 33);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f34', 'enos', 'parent', 128),
    ('bible', 'bible-f34', 'cainan', 'child', 129);
-- bible-f35: Seth → Enos
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f35', FALSE, 34);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f35', 'seth', 'parent', 130),
    ('bible', 'bible-f35', 'enos', 'child', 131);
-- bible-f36: Adam + Eve → Cain, Abel, Seth
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f36', FALSE, 35);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f36', 'adam', 'parent', 132),
    ('bible', 'bible-f36', 'eve', 'parent', 133),
    ('bible', 'bible-f36', 'cain', 'child', 134),
    ('bible', 'bible-f36', 'abel', 'child', 135),
    ('bible', 'bible-f36', 'seth', 'child', 136);
-- bible-f37: Japheth → Meshech, Magog, Madai, Tubul, Gomor, Tiras, Javan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f37', FALSE, 36);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f37', 'japheth', 'parent', 137),
    ('bible', 'bible-f37', 'meshech', 'child', 138),
    ('bible', 'bible-f37', 'magog', 'child', 139),
    ('bible', 'bible-f37', 'madai', 'child', 140),
    ('bible', 'bible-f37', 'tubul', 'child', 141),
    ('bible', 'bible-f37', 'gomor', 'child', 142),
    ('bible', 'bible-f37', 'tiras', 'child', 143),
    ('bible', 'bible-f37', 'javan', 'child', 144);
-- bible-f38: Tait (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f38', FALSE, 37);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f38', 'tait', 'parent', 145);
-- bible-f39: Oghaman → Tait
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f39', FALSE, 38);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f39', 'oghaman', 'parent', 146),
    ('bible', 'bible-f39', 'tait', 'child', 147);
-- bible-f40: Beouman → Oghaman
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f40', FALSE, 39);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f40', 'beouman', 'parent', 148),
    ('bible', 'bible-f40', 'oghaman', 'child', 149);
-- bible-f41: Heber Scut (Scott) → Beouman
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f41', FALSE, 40);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f41', 'heber-scut-scott', 'parent', 150),
    ('bible', 'bible-f41', 'beouman', 'child', 151);
-- bible-f42: Sruth → Heber Scut (Scott)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f42', FALSE, 41);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f42', 'sruth', 'parent', 152),
    ('bible', 'bible-f42', 'heber-scut-scott', 'child', 153);
-- bible-f43: Asruth (Easruth) → Sruth
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f43', FALSE, 42);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f43', 'asruth-easruth', 'parent', 154),
    ('bible', 'bible-f43', 'sruth', 'child', 155);
-- bible-f44: Gaodhal Glas → Asruth (Easruth)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f44', FALSE, 43);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f44', 'gaodhal-glas', 'parent', 156),
    ('bible', 'bible-f44', 'asruth-easruth', 'child', 157);
-- bible-f45: Niul + Scota → Gaodhal Glas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f45', FALSE, 44);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f45', 'niul', 'parent', 158),
    ('bible', 'bible-f45', 'scota', 'parent', 159),
    ('bible', 'bible-f45', 'gaodhal-glas', 'child', 160);
-- bible-f46: Niul (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f46', FALSE, 45);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f46', 'niul', 'parent', 161);
-- bible-f47: King Phoeniusa Farsaidh of Scythia → Nenall, Niul
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f47', FALSE, 46);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f47', 'phoeniusa-farsaidh', 'parent', 162),
    ('bible', 'bible-f47', 'nenall', 'child', 163),
    ('bible', 'bible-f47', 'niul', 'child', 164);
-- bible-f48: Boath → King Phoeniusa Farsaidh of Scythia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f48', FALSE, 47);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f48', 'boath', 'parent', 165),
    ('bible', 'bible-f48', 'phoeniusa-farsaidh', 'child', 166);
-- bible-f49: Magog → Boath
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f49', FALSE, 48);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f49', 'magog', 'parent', 167),
    ('bible', 'bible-f49', 'boath', 'child', 168);
-- bible-f50: (parents unknown) → Scota
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f50', FALSE, 49);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f50', 'scota', 'child', 169);
-- bible-f51: Nahor + Milcah → Bethuel, Huz, Buz, Kemuel, Chesed, Hazo, Pildesh, Jidlaph
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f51', FALSE, 50);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f51', 'nahor-2', 'parent', 170),
    ('bible', 'bible-f51', 'milcah', 'parent', 171),
    ('bible', 'bible-f51', 'bethuel', 'child', 172),
    ('bible', 'bible-f51', 'huz', 'child', 173),
    ('bible', 'bible-f51', 'buz', 'child', 174),
    ('bible', 'bible-f51', 'kemuel', 'child', 175),
    ('bible', 'bible-f51', 'chesed', 'child', 176),
    ('bible', 'bible-f51', 'hazo', 'child', 177),
    ('bible', 'bible-f51', 'pildesh', 'child', 178),
    ('bible', 'bible-f51', 'jidlaph', 'child', 179);
-- bible-f52: Esau + Adah (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f52', FALSE, 51);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f52', 'esau', 'parent', 180),
    ('bible', 'bible-f52', 'adah', 'parent', 181);
-- bible-f53: Lamech + Zilah → Trbal-Cain, Naamah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f53', FALSE, 52);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f53', 'lamech-2', 'parent', 182),
    ('bible', 'bible-f53', 'zilah', 'parent', 183),
    ('bible', 'bible-f53', 'trbal-cain', 'child', 184),
    ('bible', 'bible-f53', 'naamah', 'child', 185);
-- bible-f54: Enoch → Irad
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f54', FALSE, 53);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f54', 'enoch-2', 'parent', 186),
    ('bible', 'bible-f54', 'irad', 'child', 187);
-- bible-f55: Cain → Enoch
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f55', FALSE, 54);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f55', 'cain', 'parent', 188),
    ('bible', 'bible-f55', 'enoch-2', 'child', 189);
-- bible-f56: Irad → Mahujael
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f56', FALSE, 55);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f56', 'irad', 'parent', 190),
    ('bible', 'bible-f56', 'mahujael', 'child', 191);
-- bible-f57: Mahujael → Methusael
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f57', FALSE, 56);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f57', 'mahujael', 'parent', 192),
    ('bible', 'bible-f57', 'methusael', 'child', 193);
-- bible-f58: Methusael → Lamech
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f58', FALSE, 57);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f58', 'methusael', 'parent', 194),
    ('bible', 'bible-f58', 'lamech-2', 'child', 195);
-- bible-f59: Lamech + Adah → Jabal, Jubal
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f59', FALSE, 58);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f59', 'lamech-2', 'parent', 196),
    ('bible', 'bible-f59', 'adah-2', 'parent', 197),
    ('bible', 'bible-f59', 'jabal', 'child', 198),
    ('bible', 'bible-f59', 'jubal', 'child', 199);
-- bible-f60: Gomor → Ashkeraz, Riphath, Togarmar
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f60', FALSE, 59);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f60', 'gomor', 'parent', 200),
    ('bible', 'bible-f60', 'ashkeraz', 'child', 201),
    ('bible', 'bible-f60', 'riphath', 'child', 202),
    ('bible', 'bible-f60', 'togarmar', 'child', 203);
-- bible-f61: Javan → Tarshish, Elisaah, Kittim, Dodanim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f61', FALSE, 60);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f61', 'javan', 'parent', 204),
    ('bible', 'bible-f61', 'tarshish', 'child', 205),
    ('bible', 'bible-f61', 'elisaah', 'child', 206),
    ('bible', 'bible-f61', 'kittim', 'child', 207),
    ('bible', 'bible-f61', 'dodanim', 'child', 208);
-- bible-f62: Ashkeraz (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f62', FALSE, 61);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f62', 'ashkeraz', 'parent', 209);
-- bible-f63: Casluhim → Philstem
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f63', FALSE, 62);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f63', 'casluhim', 'parent', 210),
    ('bible', 'bible-f63', 'philstem', 'child', 211);
-- bible-f64: Aram → Hul, Mash, Uz, Gether
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f64', FALSE, 63);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f64', 'aram', 'parent', 212),
    ('bible', 'bible-f64', 'hul', 'child', 213),
    ('bible', 'bible-f64', 'mash', 'child', 214),
    ('bible', 'bible-f64', 'uz', 'child', 215),
    ('bible', 'bible-f64', 'gether', 'child', 216);
-- bible-f65: Jokan → Almodad, Sheleph, Hazarmaveth, Jerah, Hadoram, Uzal, Diklah, Obal, Abimael, Sheba, Ophir, Havilah, Jobab
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f65', FALSE, 64);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f65', 'jokan', 'parent', 217),
    ('bible', 'bible-f65', 'almodad', 'child', 218),
    ('bible', 'bible-f65', 'sheleph', 'child', 219),
    ('bible', 'bible-f65', 'hazarmaveth', 'child', 220),
    ('bible', 'bible-f65', 'jerah', 'child', 221),
    ('bible', 'bible-f65', 'hadoram', 'child', 222),
    ('bible', 'bible-f65', 'uzal', 'child', 223),
    ('bible', 'bible-f65', 'diklah', 'child', 224),
    ('bible', 'bible-f65', 'obal', 'child', 225),
    ('bible', 'bible-f65', 'abimael', 'child', 226),
    ('bible', 'bible-f65', 'sheba-2', 'child', 227),
    ('bible', 'bible-f65', 'ophir', 'child', 228),
    ('bible', 'bible-f65', 'havilah-2', 'child', 229),
    ('bible', 'bible-f65', 'jobab', 'child', 230);
-- bible-f66: Haran → Sarai (Sarah), Milcah, Lot, Iscah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f66', FALSE, 65);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f66', 'haran', 'parent', 231),
    ('bible', 'bible-f66', 'sarai', 'child', 232),
    ('bible', 'bible-f66', 'milcah', 'child', 233),
    ('bible', 'bible-f66', 'lot', 'child', 234),
    ('bible', 'bible-f66', 'iscah', 'child', 235);
-- bible-f67: Lot + Elder daughter of Lot → Moab
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f67', FALSE, 66);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f67', 'lot', 'parent', 236),
    ('bible', 'bible-f67', 'lot-elder-daughter', 'parent', 237),
    ('bible', 'bible-f67', 'moab', 'child', 238);
-- bible-f68: Lot + Younger daughter of Lot → Benammi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f68', FALSE, 67);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f68', 'lot', 'parent', 239),
    ('bible', 'bible-f68', 'lot-younger-daughter', 'parent', 240),
    ('bible', 'bible-f68', 'benammi', 'child', 241);
-- bible-f69: Lot → Elder daughter of Lot, Younger daughter of Lot
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f69', FALSE, 68);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f69', 'lot', 'parent', 242),
    ('bible', 'bible-f69', 'lot-elder-daughter', 'child', 243),
    ('bible', 'bible-f69', 'lot-younger-daughter', 'child', 244);
-- bible-f70: Kemuel → Aram
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f70', FALSE, 69);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f70', 'kemuel', 'parent', 245),
    ('bible', 'bible-f70', 'aram-2', 'child', 246);
-- bible-f71: Esau + Bashemath → Reuel (Jethro)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f71', FALSE, 70);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f71', 'esau', 'parent', 247),
    ('bible', 'bible-f71', 'bashemath', 'parent', 248),
    ('bible', 'bible-f71', 'reuel-jethro', 'child', 249);
-- bible-f72: Follian (Falach) (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f72', FALSE, 71);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f72', 'follian-falach', 'parent', 250);
-- bible-f73: Esau + Judith (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f73', FALSE, 72);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f73', 'esau', 'parent', 251),
    ('bible', 'bible-f73', 'judith', 'parent', 252);
-- bible-f74: Anah → Aholitamah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f74', FALSE, 73);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f74', 'anah', 'parent', 253),
    ('bible', 'bible-f74', 'aholitamah', 'child', 254);
-- bible-f75: Ishmael → Massa, Nebajoth, Hadar, Kendar, Tema, Adbeel, Jetur, Mibsam, Nephish, Mishma, Kedemah, Dumah, Bashemath
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f75', FALSE, 74);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f75', 'ishmael', 'parent', 255),
    ('bible', 'bible-f75', 'massa', 'child', 256),
    ('bible', 'bible-f75', 'nebajoth', 'child', 257),
    ('bible', 'bible-f75', 'hadar', 'child', 258),
    ('bible', 'bible-f75', 'kendar', 'child', 259),
    ('bible', 'bible-f75', 'tema', 'child', 260),
    ('bible', 'bible-f75', 'adbeel', 'child', 261),
    ('bible', 'bible-f75', 'jetur', 'child', 262),
    ('bible', 'bible-f75', 'mibsam', 'child', 263),
    ('bible', 'bible-f75', 'nephish', 'child', 264),
    ('bible', 'bible-f75', 'mishma', 'child', 265),
    ('bible', 'bible-f75', 'kedemah', 'child', 266),
    ('bible', 'bible-f75', 'dumah', 'child', 267),
    ('bible', 'bible-f75', 'bashemath', 'child', 268);
-- bible-f76: Madan → Ephah, Epher, Hanoch, Abida, Eldaah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f76', FALSE, 75);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f76', 'madan', 'parent', 269),
    ('bible', 'bible-f76', 'ephah', 'child', 270),
    ('bible', 'bible-f76', 'epher', 'child', 271),
    ('bible', 'bible-f76', 'hanoch', 'child', 272),
    ('bible', 'bible-f76', 'abida', 'child', 273),
    ('bible', 'bible-f76', 'eldaah', 'child', 274);
-- bible-f77: Dedan (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f77', FALSE, 76);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f77', 'dedan-2', 'parent', 275);
-- bible-f78: Jokshon → Sheba, Dedan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f78', FALSE, 77);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f78', 'jokshon', 'parent', 276),
    ('bible', 'bible-f78', 'sheba-3', 'child', 277),
    ('bible', 'bible-f78', 'dedan-2', 'child', 278);
-- bible-f79: Esau + Aholitamah → Aeush, Jaalam, Korah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f79', FALSE, 78);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f79', 'esau', 'parent', 279),
    ('bible', 'bible-f79', 'aholitamah', 'parent', 280),
    ('bible', 'bible-f79', 'aeush', 'child', 281),
    ('bible', 'bible-f79', 'jaalam', 'child', 282),
    ('bible', 'bible-f79', 'korah', 'child', 283);
-- bible-f80: Reuel (Jethro) → Nahath, Zarah, Shanmah, Zipporah, Mizzah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f80', FALSE, 79);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f80', 'reuel-jethro', 'parent', 284),
    ('bible', 'bible-f80', 'nahath', 'child', 285),
    ('bible', 'bible-f80', 'zarah', 'child', 286),
    ('bible', 'bible-f80', 'shanmah', 'child', 287),
    ('bible', 'bible-f80', 'zipporah', 'child', 288),
    ('bible', 'bible-f80', 'mizzah', 'child', 289);
-- bible-f81: Zibeon → Anah, Ajah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f81', FALSE, 80);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f81', 'zibeon', 'parent', 290),
    ('bible', 'bible-f81', 'anah', 'child', 291),
    ('bible', 'bible-f81', 'ajah', 'child', 292);
-- bible-f82: Dishon → Hemden, Eshben, Ithran, Cheran
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f82', FALSE, 81);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f82', 'dishon', 'parent', 293),
    ('bible', 'bible-f82', 'hemden', 'child', 294),
    ('bible', 'bible-f82', 'eshben', 'child', 295),
    ('bible', 'bible-f82', 'ithran', 'child', 296),
    ('bible', 'bible-f82', 'cheran', 'child', 297);
-- bible-f83: Seir → Timna, Lotan, Stobal, Zibeon, Ezer, Dishan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f83', FALSE, 82);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f83', 'seir', 'parent', 298),
    ('bible', 'bible-f83', 'timna', 'child', 299),
    ('bible', 'bible-f83', 'lotan', 'child', 300),
    ('bible', 'bible-f83', 'stobal', 'child', 301),
    ('bible', 'bible-f83', 'zibeon', 'child', 302),
    ('bible', 'bible-f83', 'ezer', 'child', 303),
    ('bible', 'bible-f83', 'dishan', 'child', 304);
-- bible-f84: Lotan → Hori, Hemam
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f84', FALSE, 83);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f84', 'lotan', 'parent', 305),
    ('bible', 'bible-f84', 'hori', 'child', 306),
    ('bible', 'bible-f84', 'hemam', 'child', 307);
-- bible-f85: Stobal → Alvan, Manahath, Ebal, Shepho, Onam
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f85', FALSE, 84);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f85', 'stobal', 'parent', 308),
    ('bible', 'bible-f85', 'alvan', 'child', 309),
    ('bible', 'bible-f85', 'manahath', 'child', 310),
    ('bible', 'bible-f85', 'ebal', 'child', 311),
    ('bible', 'bible-f85', 'shepho', 'child', 312),
    ('bible', 'bible-f85', 'onam', 'child', 313);
-- bible-f86: Ezer → Bilhan, Zaavan, Akan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f86', FALSE, 85);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f86', 'ezer', 'parent', 314),
    ('bible', 'bible-f86', 'bilhan', 'child', 315),
    ('bible', 'bible-f86', 'zaavan', 'child', 316),
    ('bible', 'bible-f86', 'akan', 'child', 317);
-- bible-f87: Dishan → Uz, Aran
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f87', FALSE, 86);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f87', 'dishan', 'parent', 318),
    ('bible', 'bible-f87', 'uz-2', 'child', 319),
    ('bible', 'bible-f87', 'aran', 'child', 320);
-- bible-f88: Eithriall → Follian (Falach)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f88', FALSE, 87);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f88', 'eithriall', 'parent', 321),
    ('bible', 'bible-f88', 'follian-falach', 'child', 322);
-- bible-f89: King Irial Faidh of Ireland → Eithriall
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f89', FALSE, 88);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f89', 'irial-faidh', 'parent', 323),
    ('bible', 'bible-f89', 'eithriall', 'child', 324);
-- bible-f90: Eochaid I (Heremon) Ireland + Princess Tamar Tephi of Judah → King Irial Faidh of Ireland
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f90', FALSE, 89);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f90', 'eochaid-i-heremon-ireland', 'parent', 325),
    ('bible', 'bible-f90', 'tamar-tephi', 'parent', 326),
    ('bible', 'bible-f90', 'irial-faidh', 'child', 327);
-- bible-f91: King Mattaniah (Zedekiah) of Judah → Mulek, Princess Tamar Tephi of Judah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f91', FALSE, 90);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f91', 'mattaniah', 'parent', 328),
    ('bible', 'bible-f91', 'mulek', 'child', 329),
    ('bible', 'bible-f91', 'tamar-tephi', 'child', 330);
-- bible-f92: King Josiah of Judah + Hammutal, daughter of Jeremiah → King Mattaniah (Zedekiah) of Judah, Shallum
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f92', FALSE, 91);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f92', 'josiah', 'parent', 331),
    ('bible', 'bible-f92', 'hammutal', 'parent', 332),
    ('bible', 'bible-f92', 'mattaniah', 'child', 333),
    ('bible', 'bible-f92', 'shallum-2', 'child', 334);
-- bible-f93: King Josiah of Judah → Johanan, Jehoiakim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f93', FALSE, 92);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f93', 'josiah', 'parent', 335),
    ('bible', 'bible-f93', 'johanan', 'child', 336),
    ('bible', 'bible-f93', 'jehoiakim', 'child', 337);
-- bible-f94: Jeremiah the Prophet + Libnah → Hammutal, daughter of Jeremiah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f94', FALSE, 93);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f94', 'jeremiah', 'parent', 338),
    ('bible', 'bible-f94', 'libnah', 'parent', 339),
    ('bible', 'bible-f94', 'hammutal', 'child', 340);
-- bible-f95: Hilkiah → Jeremiah the Prophet, Shaphan, Azaniah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f95', FALSE, 94);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f95', 'hilkiah', 'parent', 341),
    ('bible', 'bible-f95', 'jeremiah', 'child', 342),
    ('bible', 'bible-f95', 'shaphan', 'child', 343),
    ('bible', 'bible-f95', 'azaniah', 'child', 344);
-- bible-f96: Shallum → Hilkiah, Hanameel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f96', FALSE, 95);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f96', 'shallum', 'parent', 345),
    ('bible', 'bible-f96', 'hilkiah', 'child', 346),
    ('bible', 'bible-f96', 'hanameel', 'child', 347);
-- bible-f97: Shaphan + Gemariah → Elasah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f97', FALSE, 96);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f97', 'shaphan', 'parent', 348),
    ('bible', 'bible-f97', 'gemariah', 'parent', 349),
    ('bible', 'bible-f97', 'elasah', 'child', 350);
-- bible-f98: Ahitub → Zadok
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f98', FALSE, 97);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f98', 'ahitub', 'parent', 351),
    ('bible', 'bible-f98', 'zadok', 'child', 352);
-- bible-f99: Amariah → Ahitub
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f99', FALSE, 98);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f99', 'amariah', 'parent', 353),
    ('bible', 'bible-f99', 'ahitub', 'child', 354);
-- bible-f100: Azariah → Amariah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f100', FALSE, 99);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f100', 'azariah', 'parent', 355),
    ('bible', 'bible-f100', 'amariah', 'child', 356);
-- bible-f101: Ezra + Holdiah → Jether, Mered, Ephar, Jalon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f101', FALSE, 100);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f101', 'ezra', 'parent', 357),
    ('bible', 'bible-f101', 'holdiah', 'parent', 358),
    ('bible', 'bible-f101', 'jether', 'child', 359),
    ('bible', 'bible-f101', 'mered', 'child', 360),
    ('bible', 'bible-f101', 'ephar', 'child', 361),
    ('bible', 'bible-f101', 'jalon', 'child', 362);
-- bible-f102: Ezra + Jehudisah → Miriam, Shammai, Jerad, Heber, Ishbah, Jekuthiel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f102', FALSE, 101);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f102', 'ezra', 'parent', 363),
    ('bible', 'bible-f102', 'jehudisah', 'parent', 364),
    ('bible', 'bible-f102', 'miriam', 'child', 365),
    ('bible', 'bible-f102', 'shammai', 'child', 366),
    ('bible', 'bible-f102', 'jerad', 'child', 367),
    ('bible', 'bible-f102', 'heber', 'child', 368),
    ('bible', 'bible-f102', 'ishbah', 'child', 369),
    ('bible', 'bible-f102', 'jekuthiel', 'child', 370);
-- bible-f103: Seriah → Josedech, Ezra
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f103', FALSE, 102);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f103', 'seriah', 'parent', 371),
    ('bible', 'bible-f103', 'josedech', 'child', 372),
    ('bible', 'bible-f103', 'ezra', 'child', 373);
-- bible-f104: Zadok → Shallum
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f104', FALSE, 103);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f104', 'zadok', 'parent', 374),
    ('bible', 'bible-f104', 'shallum', 'child', 375);
-- bible-f105: Meraioth → Azariah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f105', FALSE, 104);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f105', 'meraioth', 'parent', 376),
    ('bible', 'bible-f105', 'azariah', 'child', 377);
-- bible-f106: Zerahiah → Meraioth
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f106', FALSE, 105);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f106', 'zerahiah', 'parent', 378),
    ('bible', 'bible-f106', 'meraioth', 'child', 379);
-- bible-f107: Uzzi → Zerahiah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f107', FALSE, 106);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f107', 'uzzi', 'parent', 380),
    ('bible', 'bible-f107', 'zerahiah', 'child', 381);
-- bible-f108: Bukki → Uzzi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f108', FALSE, 107);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f108', 'bukki', 'parent', 382),
    ('bible', 'bible-f108', 'uzzi', 'child', 383);
-- bible-f109: Abishuah → Bukki
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f109', FALSE, 108);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f109', 'abishuah', 'parent', 384),
    ('bible', 'bible-f109', 'bukki', 'child', 385);
-- bible-f110: Phineas → Abishuah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f110', FALSE, 109);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f110', 'phineas', 'parent', 386),
    ('bible', 'bible-f110', 'abishuah', 'child', 387);
-- bible-f111: Eleazer → Phineas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f111', FALSE, 110);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f111', 'eleazer', 'parent', 388),
    ('bible', 'bible-f111', 'phineas', 'child', 389);
-- bible-f112: Aaron + Elisheba → Eleazer
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f112', FALSE, 111);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f112', 'aaron', 'parent', 390),
    ('bible', 'bible-f112', 'elisheba', 'parent', 391),
    ('bible', 'bible-f112', 'eleazer', 'child', 392);
-- bible-f113: Amram + Jochebed → Aaron, Mirham, Moses
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f113', FALSE, 112);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f113', 'amram', 'parent', 393),
    ('bible', 'bible-f113', 'jochebed', 'parent', 394),
    ('bible', 'bible-f113', 'aaron', 'child', 395),
    ('bible', 'bible-f113', 'mirham', 'child', 396),
    ('bible', 'bible-f113', 'moses', 'child', 397);
-- bible-f114: Kohath → Amram
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f114', FALSE, 113);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f114', 'kohath', 'parent', 398),
    ('bible', 'bible-f114', 'amram', 'child', 399);
-- bible-f115: Levi → Gershon, Kohath, Jochebed, Merari
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f115', FALSE, 114);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f115', 'levi', 'parent', 400),
    ('bible', 'bible-f115', 'gershon', 'child', 401),
    ('bible', 'bible-f115', 'kohath', 'child', 402),
    ('bible', 'bible-f115', 'jochebed', 'child', 403),
    ('bible', 'bible-f115', 'merari', 'child', 404);
-- bible-f116: Joiadah (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f116', FALSE, 115);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f116', 'joiadah', 'parent', 405);
-- bible-f117: Eliashib → Joiadah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f117', FALSE, 116);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f117', 'eliashib', 'parent', 406),
    ('bible', 'bible-f117', 'joiadah', 'child', 407);
-- bible-f118: Joachim → Eliashib
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f118', FALSE, 117);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f118', 'joachim', 'parent', 408),
    ('bible', 'bible-f118', 'eliashib', 'child', 409);
-- bible-f119: Joshuah → Joachim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f119', FALSE, 118);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f119', 'joshuah', 'parent', 410),
    ('bible', 'bible-f119', 'joachim', 'child', 411);
-- bible-f120: Josedech → Joshuah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f120', FALSE, 119);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f120', 'josedech', 'parent', 412),
    ('bible', 'bible-f120', 'joshuah', 'child', 413);
-- bible-f121: Azaniah → Seriah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f121', FALSE, 120);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f121', 'azaniah', 'parent', 414),
    ('bible', 'bible-f121', 'seriah', 'child', 415);
-- bible-f122: Merari → Mahali, Mushi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f122', FALSE, 121);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f122', 'merari', 'parent', 416),
    ('bible', 'bible-f122', 'mahali', 'child', 417),
    ('bible', 'bible-f122', 'mushi', 'child', 418);
-- bible-f123: Gershon → Libni, Shimi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f123', FALSE, 122);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f123', 'gershon', 'parent', 419),
    ('bible', 'bible-f123', 'libni', 'child', 420),
    ('bible', 'bible-f123', 'shimi', 'child', 421);
-- bible-f124: Moses + Zipporah → Gershom
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f124', FALSE, 123);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f124', 'moses', 'parent', 422),
    ('bible', 'bible-f124', 'zipporah', 'parent', 423),
    ('bible', 'bible-f124', 'gershom', 'child', 424);
-- bible-f125: Ishbah → Eshteemca
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f125', FALSE, 124);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f125', 'ishbah', 'parent', 425),
    ('bible', 'bible-f125', 'eshteemca', 'child', 426);
-- bible-f126: Jerad → Gedor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f126', FALSE, 125);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f126', 'jerad', 'parent', 427),
    ('bible', 'bible-f126', 'gedor', 'child', 428);
-- bible-f127: Heber → Socho
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f127', FALSE, 126);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f127', 'heber', 'parent', 429),
    ('bible', 'bible-f127', 'socho', 'child', 430);
-- bible-f128: Jekuthiel → Zanoah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f128', FALSE, 127);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f128', 'jekuthiel', 'parent', 431),
    ('bible', 'bible-f128', 'zanoah', 'child', 432);
-- bible-f129: Reuben → Hanoch, Phallu, Hezron, Carmi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f129', FALSE, 128);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f129', 'reuben', 'parent', 433),
    ('bible', 'bible-f129', 'hanoch-2', 'child', 434),
    ('bible', 'bible-f129', 'phallu', 'child', 435),
    ('bible', 'bible-f129', 'hezron', 'child', 436),
    ('bible', 'bible-f129', 'carmi', 'child', 437);
-- bible-f130: Jehoiakim → Jeconiah, Zedekiah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f130', FALSE, 129);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f130', 'jehoiakim', 'parent', 438),
    ('bible', 'bible-f130', 'jeconiah', 'child', 439),
    ('bible', 'bible-f130', 'zedekiah', 'child', 440);
-- bible-f131: Jeconiah → Assir, Salathiel, Malchiram, Pedaiah, Shenazar, Jacamiah, Hoshama, Nedabiah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f131', FALSE, 130);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f131', 'jeconiah', 'parent', 441),
    ('bible', 'bible-f131', 'assir', 'child', 442),
    ('bible', 'bible-f131', 'salathiel', 'child', 443),
    ('bible', 'bible-f131', 'malchiram', 'child', 444),
    ('bible', 'bible-f131', 'pedaiah', 'child', 445),
    ('bible', 'bible-f131', 'shenazar', 'child', 446),
    ('bible', 'bible-f131', 'jacamiah', 'child', 447),
    ('bible', 'bible-f131', 'hoshama', 'child', 448),
    ('bible', 'bible-f131', 'nedabiah', 'child', 449);
-- bible-f132: Pedaiah → Zerubbabel, Shimei
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f132', FALSE, 131);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f132', 'pedaiah', 'parent', 450),
    ('bible', 'bible-f132', 'zerubbabel', 'child', 451),
    ('bible', 'bible-f132', 'shimei', 'child', 452);
-- bible-f133: Zerubbabel → Meshullam, Hananiah, Saeloith
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f133', FALSE, 132);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f133', 'zerubbabel', 'parent', 453),
    ('bible', 'bible-f133', 'meshullam', 'child', 454),
    ('bible', 'bible-f133', 'hananiah', 'child', 455),
    ('bible', 'bible-f133', 'saeloith', 'child', 456);
-- bible-f134: Meshullam (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f134', FALSE, 133);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f134', 'meshullam', 'parent', 457);
-- bible-f135: Hananiah (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f135', FALSE, 134);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f135', 'hananiah', 'parent', 458);
-- bible-f136: Rephaiah + Saeloith (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f136', FALSE, 135);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f136', 'rephaiah', 'parent', 459),
    ('bible', 'bible-f136', 'saeloith', 'parent', 460);
-- bible-f137: Simeon → Jemeul, Jamin, Ohad, Jachin, Zohar
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f137', FALSE, 136);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f137', 'simeon', 'parent', 461),
    ('bible', 'bible-f137', 'jemeul', 'child', 462),
    ('bible', 'bible-f137', 'jamin', 'child', 463),
    ('bible', 'bible-f137', 'ohad', 'child', 464),
    ('bible', 'bible-f137', 'jachin', 'child', 465),
    ('bible', 'bible-f137', 'zohar', 'child', 466);
-- bible-f138: Simeon → Shaul, Jachin, Jamin, Jemeul, Ohad, Zohar
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f138', FALSE, 137);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f138', 'simeon', 'parent', 467),
    ('bible', 'bible-f138', 'shaul', 'child', 468),
    ('bible', 'bible-f138', 'jachin', 'child', 469),
    ('bible', 'bible-f138', 'jamin', 'child', 470),
    ('bible', 'bible-f138', 'jemeul', 'child', 471),
    ('bible', 'bible-f138', 'ohad', 'child', 472),
    ('bible', 'bible-f138', 'zohar', 'child', 473);
-- bible-f139: King García II of Navarre + Chimene (Ximena) → King Sancho III of Navarre
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f139', FALSE, 138);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f139', 'garcia-ii', 'parent', 474),
    ('bible', 'bible-f139', 'chimene-ximena', 'parent', 475),
    ('bible', 'bible-f139', 'sancho-iii', 'child', 476);
-- bible-f140: Sancho II + Urraca → King García II of Navarre
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f140', FALSE, 139);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f140', 'sancho-ii', 'parent', 477),
    ('bible', 'bible-f140', 'urraca', 'parent', 478),
    ('bible', 'bible-f140', 'garcia-ii', 'child', 479);
-- bible-f141: King Sancho III of Navarre + Munia (Ninia) (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f141', FALSE, 140);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f141', 'sancho-iii', 'parent', 480),
    ('bible', 'bible-f141', 'munia-ninia', 'parent', 481);
-- bible-f142: Sancho I + Theuda (Toda) → Sancho II
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f142', FALSE, 141);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f142', 'sancho-i', 'parent', 482),
    ('bible', 'bible-f142', 'theuda-toda', 'parent', 483),
    ('bible', 'bible-f142', 'sancho-ii', 'child', 484);
-- bible-f143: (parents unknown) → Urraca
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f143', FALSE, 142);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f143', 'urraca', 'child', 485);
-- bible-f144: Azuarius → Theuda (Toda)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f144', FALSE, 143);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f144', 'azuarius', 'parent', 486),
    ('bible', 'bible-f144', 'theuda-toda', 'child', 487);
-- bible-f145: Ram → Amminadab
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f145', FALSE, 144);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f145', 'ram', 'parent', 488),
    ('bible', 'bible-f145', 'amminadab', 'child', 489);
-- bible-f146: Hezron → Ram
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f146', FALSE, 145);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f146', 'hezron-2', 'parent', 490),
    ('bible', 'bible-f146', 'ram', 'child', 491);
-- bible-f147: Amminadab → Nashon (Naasson)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f147', FALSE, 146);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f147', 'amminadab', 'parent', 492),
    ('bible', 'bible-f147', 'nashon-naasson', 'child', 493);
-- bible-f148: Jesse → King David of Judah and Israel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f148', FALSE, 147);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f148', 'jesse', 'parent', 494),
    ('bible', 'bible-f148', 'david', 'child', 495);
-- bible-f149: Salmon + Rahab (Rachab) → Boas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f149', FALSE, 148);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f149', 'salmon', 'parent', 496),
    ('bible', 'bible-f149', 'rahab-rachab', 'parent', 497),
    ('bible', 'bible-f149', 'boas', 'child', 498);
-- bible-f150: Nashon (Naasson) → Salmon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f150', FALSE, 149);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f150', 'nashon-naasson', 'parent', 499),
    ('bible', 'bible-f150', 'salmon', 'child', 500);
-- bible-f151: Judah (Judas) + Shuah → Er, Shelah, Onan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f151', FALSE, 150);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f151', 'judah-judas', 'parent', 501),
    ('bible', 'bible-f151', 'shuah-2', 'parent', 502),
    ('bible', 'bible-f151', 'er', 'child', 503),
    ('bible', 'bible-f151', 'shelah', 'child', 504),
    ('bible', 'bible-f151', 'onan', 'child', 505);
-- bible-f152: Boas + Ruth of Moab → Obed
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f152', FALSE, 151);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f152', 'boas', 'parent', 506),
    ('bible', 'bible-f152', 'ruth', 'parent', 507),
    ('bible', 'bible-f152', 'obed', 'child', 508);
-- bible-f153: Obed → Jesse
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f153', FALSE, 152);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f153', 'obed', 'parent', 509),
    ('bible', 'bible-f153', 'jesse', 'child', 510);
-- bible-f154: Pharez → Hezron, Hamul
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f154', FALSE, 153);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f154', 'pharez', 'parent', 511),
    ('bible', 'bible-f154', 'hezron-2', 'child', 512),
    ('bible', 'bible-f154', 'hamul', 'child', 513);
-- bible-f155: Judah (Judas) + Tamar → Pharez, Zarah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f155', FALSE, 154);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f155', 'judah-judas', 'parent', 514),
    ('bible', 'bible-f155', 'tamar', 'parent', 515),
    ('bible', 'bible-f155', 'pharez', 'child', 516),
    ('bible', 'bible-f155', 'zarah-2', 'child', 517);
-- bible-f156: Vingener (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f156', FALSE, 155);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f156', 'vingener', 'parent', 518);
-- bible-f157: Tror (Thor) → Vingener
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f157', FALSE, 156);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f157', 'tror-thor', 'parent', 519),
    ('bible', 'bible-f157', 'vingener', 'child', 520);
-- bible-f158: Memnon + Daughter of Priam → Tror (Thor)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f158', FALSE, 157);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f158', 'memnon', 'parent', 521),
    ('bible', 'bible-f158', 'priam-daughter', 'parent', 522),
    ('bible', 'bible-f158', 'tror-thor', 'child', 523);
-- bible-f159: King Priam of Troy → Daughter of Priam
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f159', FALSE, 158);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f159', 'priam', 'parent', 524),
    ('bible', 'bible-f159', 'priam-daughter', 'child', 525);
-- bible-f160: Lamoedon → King Priam of Troy
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f160', FALSE, 159);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f160', 'lamoedon', 'parent', 526),
    ('bible', 'bible-f160', 'priam', 'child', 527);
-- bible-f161: Ilus → Lamoedon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f161', FALSE, 160);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f161', 'ilus', 'parent', 528),
    ('bible', 'bible-f161', 'lamoedon', 'child', 529);
-- bible-f162: King Tros of Troy → Assaracus, Ilus
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f162', FALSE, 161);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f162', 'tros', 'parent', 530),
    ('bible', 'bible-f162', 'assaracus', 'child', 531),
    ('bible', 'bible-f162', 'ilus', 'child', 532);
-- bible-f163: Erichthonius → King Tros of Troy
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f163', FALSE, 162);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f163', 'erichthonius', 'parent', 533),
    ('bible', 'bible-f163', 'tros', 'child', 534);
-- bible-f164: Darda → Erichthonius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f164', FALSE, 163);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f164', 'darda', 'parent', 535),
    ('bible', 'bible-f164', 'erichthonius', 'child', 536);
-- bible-f165: Zarah → Darda
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f165', FALSE, 164);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f165', 'zarah-2', 'parent', 537),
    ('bible', 'bible-f165', 'darda', 'child', 538);
-- bible-f166: Er + Tamar (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f166', FALSE, 165);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f166', 'er', 'parent', 539),
    ('bible', 'bible-f166', 'tamar', 'parent', 540);
-- bible-f167: Silvius → Brutus of Britain
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f167', FALSE, 166);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f167', 'silvius', 'parent', 541),
    ('bible', 'bible-f167', 'brutus', 'child', 542);
-- bible-f168: Aeneas → Silvius
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f168', FALSE, 167);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f168', 'aeneas', 'parent', 543),
    ('bible', 'bible-f168', 'silvius', 'child', 544);
-- bible-f169: Anchises → Aeneas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f169', FALSE, 168);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f169', 'anchises', 'parent', 545),
    ('bible', 'bible-f169', 'aeneas', 'child', 546);
-- bible-f170: Capps → Anchises
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f170', FALSE, 169);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f170', 'capps', 'parent', 547),
    ('bible', 'bible-f170', 'anchises', 'child', 548);
-- bible-f171: Assaracus → Azuarius, Capps
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f171', FALSE, 170);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f171', 'assaracus', 'parent', 549),
    ('bible', 'bible-f171', 'azuarius', 'child', 550),
    ('bible', 'bible-f171', 'capps', 'child', 551);
-- bible-f172: Brutus of Britain (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f172', FALSE, 171);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f172', 'brutus', 'parent', 552);
-- bible-f173: Issachar → Tola, Shimron, Phuvah, Job
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f173', FALSE, 172);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f173', 'issachar', 'parent', 553),
    ('bible', 'bible-f173', 'tola', 'child', 554),
    ('bible', 'bible-f173', 'shimron', 'child', 555),
    ('bible', 'bible-f173', 'phuvah', 'child', 556),
    ('bible', 'bible-f173', 'job', 'child', 557);
-- bible-f174: Zebulun → Sered, Elon, Jahleel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f174', FALSE, 173);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f174', 'zebulun', 'parent', 558),
    ('bible', 'bible-f174', 'sered', 'child', 559),
    ('bible', 'bible-f174', 'elon', 'child', 560),
    ('bible', 'bible-f174', 'jahleel', 'child', 561);
-- bible-f175: King Joash of Judah → Amaziah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f175', FALSE, 174);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f175', 'joash', 'parent', 562),
    ('bible', 'bible-f175', 'amaziah', 'child', 563);
-- bible-f176: Ahaziah + Athaliah → King Joash of Judah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f176', FALSE, 175);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f176', 'ahaziah', 'parent', 564),
    ('bible', 'bible-f176', 'athaliah', 'parent', 565),
    ('bible', 'bible-f176', 'joash', 'child', 566);
-- bible-f177: Amaziah → Uzziah (Azariah)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f177', FALSE, 176);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f177', 'amaziah', 'parent', 567),
    ('bible', 'bible-f177', 'uzziah-azariah', 'child', 568);
-- bible-f178: King Solomon of Judah + Princess Nabah → Rehoboam (Roboam)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f178', FALSE, 177);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f178', 'solomon', 'parent', 569),
    ('bible', 'bible-f178', 'nabah', 'parent', 570),
    ('bible', 'bible-f178', 'rehoboam-roboam', 'child', 571);
-- bible-f179: King David of Judah and Israel + Bathsheba → Shimea, Shabod, Nathan, King Solomon of Judah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f179', FALSE, 178);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f179', 'david', 'parent', 572),
    ('bible', 'bible-f179', 'bathsheba', 'parent', 573),
    ('bible', 'bible-f179', 'shimea', 'child', 574),
    ('bible', 'bible-f179', 'shabod', 'child', 575),
    ('bible', 'bible-f179', 'nathan', 'child', 576),
    ('bible', 'bible-f179', 'solomon', 'child', 577);
-- bible-f180: Rehoboam (Roboam) → Abia
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f180', FALSE, 179);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f180', 'rehoboam-roboam', 'parent', 578),
    ('bible', 'bible-f180', 'abia', 'child', 579);
-- bible-f181: Nathan → Mattatha
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f181', FALSE, 180);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f181', 'nathan', 'parent', 580),
    ('bible', 'bible-f181', 'mattatha', 'child', 581);
-- bible-f182: Abia → King Asa of Judah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f182', FALSE, 181);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f182', 'abia', 'parent', 582),
    ('bible', 'bible-f182', 'asa', 'child', 583);
-- bible-f183: King Asa of Judah → Josaphat
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f183', FALSE, 182);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f183', 'asa', 'parent', 584),
    ('bible', 'bible-f183', 'josaphat', 'child', 585);
-- bible-f184: Josaphat → King Jehoram (Joram) of Judah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f184', FALSE, 183);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f184', 'josaphat', 'parent', 586),
    ('bible', 'bible-f184', 'jehoram', 'child', 587);
-- bible-f185: King Jehoram (Joram) of Judah → Ozias, Ahaziah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f185', FALSE, 184);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f185', 'jehoram', 'parent', 588),
    ('bible', 'bible-f185', 'ozias', 'child', 589),
    ('bible', 'bible-f185', 'ahaziah', 'child', 590);
-- bible-f186: Uzziah (Azariah) → King Jotham of Judah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f186', FALSE, 185);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f186', 'uzziah-azariah', 'parent', 591),
    ('bible', 'bible-f186', 'jotham', 'child', 592);
-- bible-f187: King Jotham of Judah → Ahaz
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f187', FALSE, 186);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f187', 'jotham', 'parent', 593),
    ('bible', 'bible-f187', 'ahaz', 'child', 594);
-- bible-f188: Ahaz → Hezekiah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f188', FALSE, 187);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f188', 'ahaz', 'parent', 595),
    ('bible', 'bible-f188', 'hezekiah', 'child', 596);
-- bible-f189: Hezekiah → Manasseh
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f189', FALSE, 188);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f189', 'hezekiah', 'parent', 597),
    ('bible', 'bible-f189', 'manasseh', 'child', 598);
-- bible-f190: Manasseh → King Amon of Judah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f190', FALSE, 189);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f190', 'manasseh', 'parent', 599),
    ('bible', 'bible-f190', 'amon', 'child', 600);
-- bible-f191: Aodh Glas (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f191', FALSE, 190);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f191', 'aodh-glas', 'parent', 601);
-- bible-f192: (parents unknown) → Aodh Glas
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f192', FALSE, 191);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f192', 'aodh-glas', 'child', 602);
-- bible-f193: King Amon of Judah → King Josiah of Judah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f193', FALSE, 192);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f193', 'amon', 'parent', 603),
    ('bible', 'bible-f193', 'josiah', 'child', 604);
-- bible-f194: Joseph → Janna
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f194', FALSE, 193);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f194', 'joseph-2', 'parent', 605),
    ('bible', 'bible-f194', 'janna', 'child', 606);
-- bible-f195: Mattathias + Daughter of Simon the Just → Joseph
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f195', FALSE, 194);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f195', 'mattathias', 'parent', 607),
    ('bible', 'bible-f195', 'simon-daughter', 'parent', 608),
    ('bible', 'bible-f195', 'joseph-2', 'child', 609);
-- bible-f196: Amos → Mattathias
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f196', FALSE, 195);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f196', 'amos', 'parent', 610),
    ('bible', 'bible-f196', 'mattathias', 'child', 611);
-- bible-f197: Semei → Mattathias
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f197', FALSE, 196);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f197', 'semei', 'parent', 612),
    ('bible', 'bible-f197', 'mattathias-2', 'child', 613);
-- bible-f198: Joseph → Semei
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f198', FALSE, 197);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f198', 'joseph-3', 'parent', 614),
    ('bible', 'bible-f198', 'semei', 'child', 615);
-- bible-f199: Juda → Joseph
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f199', FALSE, 198);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f199', 'juda', 'parent', 616),
    ('bible', 'bible-f199', 'joseph-3', 'child', 617);
-- bible-f200: Joanna → Juda
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f200', FALSE, 199);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f200', 'joanna', 'parent', 618),
    ('bible', 'bible-f200', 'juda', 'child', 619);
-- bible-f201: Rhesa → Joanna
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f201', FALSE, 200);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f201', 'rhesa', 'parent', 620),
    ('bible', 'bible-f201', 'joanna', 'child', 621);
-- bible-f202: Zorobabel → Rhesa
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f202', FALSE, 201);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f202', 'zorobabel', 'parent', 622),
    ('bible', 'bible-f202', 'rhesa', 'child', 623);
-- bible-f203: Salathiel → Zorobabel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f203', FALSE, 202);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f203', 'salathiel-2', 'parent', 624),
    ('bible', 'bible-f203', 'zorobabel', 'child', 625);
-- bible-f204: Neri → Salathiel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f204', FALSE, 203);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f204', 'neri', 'parent', 626),
    ('bible', 'bible-f204', 'salathiel-2', 'child', 627);
-- bible-f205: Melchi → Neri
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f205', FALSE, 204);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f205', 'melchi', 'parent', 628),
    ('bible', 'bible-f205', 'neri', 'child', 629);
-- bible-f206: Addi → Melchi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f206', FALSE, 205);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f206', 'addi', 'parent', 630),
    ('bible', 'bible-f206', 'melchi', 'child', 631);
-- bible-f207: Cosam → Addi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f207', FALSE, 206);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f207', 'cosam', 'parent', 632),
    ('bible', 'bible-f207', 'addi', 'child', 633);
-- bible-f208: Elmodam → Cosam
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f208', FALSE, 207);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f208', 'elmodam', 'parent', 634),
    ('bible', 'bible-f208', 'cosam', 'child', 635);
-- bible-f209: Er → Elmodam
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f209', FALSE, 208);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f209', 'er-2', 'parent', 636),
    ('bible', 'bible-f209', 'elmodam', 'child', 637);
-- bible-f210: Jose → Er
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f210', FALSE, 209);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f210', 'jose', 'parent', 638),
    ('bible', 'bible-f210', 'er-2', 'child', 639);
-- bible-f211: Eliezer → Jose
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f211', FALSE, 210);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f211', 'eliezer', 'parent', 640),
    ('bible', 'bible-f211', 'jose', 'child', 641);
-- bible-f212: Jorim → Eliezer
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f212', FALSE, 211);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f212', 'jorim', 'parent', 642),
    ('bible', 'bible-f212', 'eliezer', 'child', 643);
-- bible-f213: Matthat → Jorim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f213', FALSE, 212);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f213', 'matthat-2', 'parent', 644),
    ('bible', 'bible-f213', 'jorim', 'child', 645);
-- bible-f214: Joseph + Mary → Jesus Christ
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f214', FALSE, 213);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f214', 'joseph-5', 'parent', 646),
    ('bible', 'bible-f214', 'mary', 'parent', 647),
    ('bible', 'bible-f214', 'jesus', 'child', 648);
-- bible-f215: Levi → Matthat
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f215', FALSE, 214);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f215', 'levi-2', 'parent', 649),
    ('bible', 'bible-f215', 'matthat-2', 'child', 650);
-- bible-f216: Simeon → Levi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f216', FALSE, 215);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f216', 'simeon-2', 'parent', 651),
    ('bible', 'bible-f216', 'levi-2', 'child', 652);
-- bible-f217: Juda → Simeon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f217', FALSE, 216);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f217', 'juda-2', 'parent', 653),
    ('bible', 'bible-f217', 'simeon-2', 'child', 654);
-- bible-f218: Joseph → Juda
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f218', FALSE, 217);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f218', 'joseph-4', 'parent', 655),
    ('bible', 'bible-f218', 'juda-2', 'child', 656);
-- bible-f219: Jonan → Joseph
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f219', FALSE, 218);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f219', 'jonan', 'parent', 657),
    ('bible', 'bible-f219', 'joseph-4', 'child', 658);
-- bible-f220: Eliakim → Jonan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f220', FALSE, 219);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f220', 'eliakim', 'parent', 659),
    ('bible', 'bible-f220', 'jonan', 'child', 660);
-- bible-f221: Melea → Eliakim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f221', FALSE, 220);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f221', 'melea', 'parent', 661),
    ('bible', 'bible-f221', 'eliakim', 'child', 662);
-- bible-f222: Menan → Melea
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f222', FALSE, 221);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f222', 'menan', 'parent', 663),
    ('bible', 'bible-f222', 'melea', 'child', 664);
-- bible-f223: Mattatha → Menan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f223', FALSE, 222);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f223', 'mattatha', 'parent', 665),
    ('bible', 'bible-f223', 'menan', 'child', 666);
-- bible-f224: Amalech (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f224', FALSE, 223);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f224', 'amalech', 'parent', 667);
-- bible-f225: King Beli the Great of the Britons → King Lud of the Britons, Amalech
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f225', FALSE, 224);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f225', 'beli', 'parent', 668),
    ('bible', 'bible-f225', 'lud-britons', 'child', 669),
    ('bible', 'bible-f225', 'amalech', 'child', 670);
-- bible-f226: Manogan + Anna, cousin of Joseph → Penardin, King Beli the Great of the Britons
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f226', FALSE, 225);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f226', 'manogan', 'parent', 671),
    ('bible', 'bible-f226', 'anna', 'parent', 672),
    ('bible', 'bible-f226', 'penardin', 'child', 673),
    ('bible', 'bible-f226', 'beli', 'child', 674);
-- bible-f227: Joseph → Anna, cousin of Joseph
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f227', FALSE, 226);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f227', 'joseph-6', 'parent', 675),
    ('bible', 'bible-f227', 'anna', 'child', 676);
-- bible-f228: Matthat → Heli, Joseph
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f228', FALSE, 227);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f228', 'matthat', 'parent', 677),
    ('bible', 'bible-f228', 'heli', 'child', 678),
    ('bible', 'bible-f228', 'joseph-6', 'child', 679);
-- bible-f229: Levi → Matthat
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f229', FALSE, 228);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f229', 'levi-3', 'parent', 680),
    ('bible', 'bible-f229', 'matthat', 'child', 681);
-- bible-f230: Melchi → Levi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f230', FALSE, 229);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f230', 'melchi-2', 'parent', 682),
    ('bible', 'bible-f230', 'levi-3', 'child', 683);
-- bible-f231: Janna → Melchi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f231', FALSE, 230);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f231', 'janna', 'parent', 684),
    ('bible', 'bible-f231', 'melchi-2', 'child', 685);
-- bible-f232: Bran the Blessed (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f232', FALSE, 231);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f232', 'bran', 'parent', 686);
-- bible-f233: Penardin + Llyr Lediaith (King Lear) → Bran the Blessed
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f233', FALSE, 232);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f233', 'penardin', 'parent', 687),
    ('bible', 'bible-f233', 'llyr', 'parent', 688),
    ('bible', 'bible-f233', 'bran', 'child', 689);
-- bible-f234: Azor → Sadoc
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f234', FALSE, 233);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f234', 'azor', 'parent', 690),
    ('bible', 'bible-f234', 'sadoc', 'child', 691);
-- bible-f235: Eliakim → Azor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f235', FALSE, 234);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f235', 'eliakim-2', 'parent', 692),
    ('bible', 'bible-f235', 'azor', 'child', 693);
-- bible-f236: King Lud of the Britons (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f236', FALSE, 235);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f236', 'lud-britons', 'parent', 694);
-- bible-f237: Sadoc → Achim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f237', FALSE, 236);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f237', 'sadoc', 'parent', 695),
    ('bible', 'bible-f237', 'achim', 'child', 696);
-- bible-f238: Eleazar → Matthan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f238', FALSE, 237);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f238', 'eleazar', 'parent', 697),
    ('bible', 'bible-f238', 'matthan', 'child', 698);
-- bible-f239: Eliud → Eleazar
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f239', FALSE, 238);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f239', 'eliud', 'parent', 699),
    ('bible', 'bible-f239', 'eleazar', 'child', 700);
-- bible-f240: Achim → Eliud
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f240', FALSE, 239);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f240', 'achim', 'parent', 701),
    ('bible', 'bible-f240', 'eliud', 'child', 702);
-- bible-f241: Heli → Joseph
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f241', FALSE, 240);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f241', 'heli', 'parent', 703),
    ('bible', 'bible-f241', 'joseph-5', 'child', 704);
-- bible-f242: Jacob → Mary
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f242', FALSE, 241);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f242', 'jacob-2', 'parent', 705),
    ('bible', 'bible-f242', 'mary', 'child', 706);
-- bible-f243: Matthan → Elizabeth, cousin of Mary, Jacob
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f243', FALSE, 242);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f243', 'matthan', 'parent', 707),
    ('bible', 'bible-f243', 'elizabeth', 'child', 708),
    ('bible', 'bible-f243', 'jacob-2', 'child', 709);
-- bible-f244: Abiud → Eliakim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f244', FALSE, 243);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f244', 'abiud', 'parent', 710),
    ('bible', 'bible-f244', 'eliakim-2', 'child', 711);
-- bible-f245: Zorobabel → Abiud
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f245', FALSE, 244);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f245', 'zorobabel-2', 'parent', 712),
    ('bible', 'bible-f245', 'abiud', 'child', 713);
-- bible-f246: Salathiel → Zorobabel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f246', FALSE, 245);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f246', 'salathiel-3', 'parent', 714),
    ('bible', 'bible-f246', 'zorobabel-2', 'child', 715);
-- bible-f247: Jechonias → Salathiel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f247', FALSE, 246);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f247', 'jechonias', 'parent', 716),
    ('bible', 'bible-f247', 'salathiel-3', 'child', 717);
-- bible-f248: Josias → Jechonias
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f248', FALSE, 247);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f248', 'josias', 'parent', 718),
    ('bible', 'bible-f248', 'jechonias', 'child', 719);
-- bible-f249: Amon → Josias
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f249', FALSE, 248);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f249', 'amon-2', 'parent', 720),
    ('bible', 'bible-f249', 'josias', 'child', 721);
-- bible-f250: Manasses → Amon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f250', FALSE, 249);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f250', 'manasses', 'parent', 722),
    ('bible', 'bible-f250', 'amon-2', 'child', 723);
-- bible-f251: Ezekias → Manasses
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f251', FALSE, 250);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f251', 'ezekias', 'parent', 724),
    ('bible', 'bible-f251', 'manasses', 'child', 725);
-- bible-f252: Achaz → Ezekias
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f252', FALSE, 251);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f252', 'achaz', 'parent', 726),
    ('bible', 'bible-f252', 'ezekias', 'child', 727);
-- bible-f253: Joatham → Achaz
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f253', FALSE, 252);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f253', 'joatham', 'parent', 728),
    ('bible', 'bible-f253', 'achaz', 'child', 729);
-- bible-f254: Ozias → Joatham
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f254', FALSE, 253);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f254', 'ozias', 'parent', 730),
    ('bible', 'bible-f254', 'joatham', 'child', 731);
-- bible-f255: Mattathias → Maath
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f255', FALSE, 254);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f255', 'mattathias-2', 'parent', 732),
    ('bible', 'bible-f255', 'maath', 'child', 733);
-- bible-f256: Maath → Nagga
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f256', FALSE, 255);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f256', 'maath', 'parent', 734),
    ('bible', 'bible-f256', 'nagga', 'child', 735);
-- bible-f257: Nagga → Esli
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f257', FALSE, 256);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f257', 'nagga', 'parent', 736),
    ('bible', 'bible-f257', 'esli', 'child', 737);
-- bible-f258: Esli → Naum
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f258', FALSE, 257);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f258', 'esli', 'parent', 738),
    ('bible', 'bible-f258', 'naum', 'child', 739);
-- bible-f259: Elon → Adah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f259', FALSE, 258);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f259', 'elon-2', 'parent', 740),
    ('bible', 'bible-f259', 'adah', 'child', 741);
-- bible-f260: Naum → Amos
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f260', FALSE, 259);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f260', 'naum', 'parent', 742),
    ('bible', 'bible-f260', 'amos', 'child', 743);
-- bible-f261: King Sigurd I of Norway (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f261', FALSE, 260);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f261', 'sigurd-i', 'parent', 744);
-- bible-f262: Zachariah + Elizabeth, cousin of Mary → John the Baptist
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f262', FALSE, 261);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f262', 'zachariah', 'parent', 745),
    ('bible', 'bible-f262', 'elizabeth', 'parent', 746),
    ('bible', 'bible-f262', 'john-baptist', 'child', 747);
-- bible-f263: Iddo → Zachariah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f263', FALSE, 262);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f263', 'iddo', 'parent', 748),
    ('bible', 'bible-f263', 'zachariah', 'child', 749);
-- bible-f264: Gad → Ziphion, Eri, Haggi, Arodi, Shuni, Areli, Ezbon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f264', FALSE, 263);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f264', 'gad', 'parent', 750),
    ('bible', 'bible-f264', 'ziphion', 'child', 751),
    ('bible', 'bible-f264', 'eri', 'child', 752),
    ('bible', 'bible-f264', 'haggi', 'child', 753),
    ('bible', 'bible-f264', 'arodi', 'child', 754),
    ('bible', 'bible-f264', 'shuni', 'child', 755),
    ('bible', 'bible-f264', 'areli', 'child', 756),
    ('bible', 'bible-f264', 'ezbon', 'child', 757);
-- bible-f265: Asher → Jimnah, Sarah, Ishuah, Isui, Beriah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f265', FALSE, 264);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f265', 'asher', 'parent', 758),
    ('bible', 'bible-f265', 'jimnah', 'child', 759),
    ('bible', 'bible-f265', 'sarah', 'child', 760),
    ('bible', 'bible-f265', 'ishuah', 'child', 761),
    ('bible', 'bible-f265', 'isui', 'child', 762),
    ('bible', 'bible-f265', 'beriah', 'child', 763);
-- bible-f266: Beriah → Heber, Malchiel
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f266', FALSE, 265);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f266', 'beriah', 'parent', 764),
    ('bible', 'bible-f266', 'heber-2', 'child', 765),
    ('bible', 'bible-f266', 'malchiel', 'child', 766);
-- bible-f267: Dan → Hushim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f267', FALSE, 266);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f267', 'dan', 'parent', 767),
    ('bible', 'bible-f267', 'hushim', 'child', 768);
-- bible-f268: Naphtali → Jahzeel, Guni, Jezer, Shillem
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f268', FALSE, 267);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f268', 'naphtali', 'parent', 769),
    ('bible', 'bible-f268', 'jahzeel', 'child', 770),
    ('bible', 'bible-f268', 'guni', 'child', 771),
    ('bible', 'bible-f268', 'jezer', 'child', 772),
    ('bible', 'bible-f268', 'shillem', 'child', 773);
-- bible-f269: Joseph + Asenath → Manasseh, Ephraim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f269', FALSE, 268);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f269', 'joseph', 'parent', 774),
    ('bible', 'bible-f269', 'asenath', 'parent', 775),
    ('bible', 'bible-f269', 'manasseh-2', 'child', 776),
    ('bible', 'bible-f269', 'ephraim', 'child', 777);
-- bible-f270: Manasseh → Abiezer, Helek, Asriel, Shechem, Hepher, Shemida, MacHir
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f270', FALSE, 269);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f270', 'manasseh-2', 'parent', 778),
    ('bible', 'bible-f270', 'abiezer', 'child', 779),
    ('bible', 'bible-f270', 'helek', 'child', 780),
    ('bible', 'bible-f270', 'asriel', 'child', 781),
    ('bible', 'bible-f270', 'shechem', 'child', 782),
    ('bible', 'bible-f270', 'hepher-2', 'child', 783),
    ('bible', 'bible-f270', 'shemida', 'child', 784),
    ('bible', 'bible-f270', 'machir', 'child', 785);
-- bible-f271: MacHir → Gilead, Bashan
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f271', FALSE, 270);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f271', 'machir', 'parent', 786),
    ('bible', 'bible-f271', 'gilead', 'child', 787),
    ('bible', 'bible-f271', 'bashan', 'child', 788);
-- bible-f272: Gilead → Hepher
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f272', FALSE, 271);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f272', 'gilead', 'parent', 789),
    ('bible', 'bible-f272', 'hepher', 'child', 790);
-- bible-f273: Hepher → Zelophehad
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f273', FALSE, 272);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f273', 'hepher', 'parent', 791),
    ('bible', 'bible-f273', 'zelophehad', 'child', 792);
-- bible-f274: Zelophehad → Mahlah, Noah, Hoglah, Milcah, Tirzah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f274', FALSE, 273);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f274', 'zelophehad', 'parent', 793),
    ('bible', 'bible-f274', 'mahlah', 'child', 794),
    ('bible', 'bible-f274', 'noah-2', 'child', 795),
    ('bible', 'bible-f274', 'hoglah', 'child', 796),
    ('bible', 'bible-f274', 'milcah-2', 'child', 797),
    ('bible', 'bible-f274', 'tirzah', 'child', 798);
-- bible-f275: Benjaman → Belah, Rosh, Ashbel, Huppim, Naaman, Ard, Becher, Gera, Eli, Muppim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f275', FALSE, 274);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f275', 'benjaman', 'parent', 799),
    ('bible', 'bible-f275', 'belah', 'child', 800),
    ('bible', 'bible-f275', 'rosh', 'child', 801),
    ('bible', 'bible-f275', 'ashbel', 'child', 802),
    ('bible', 'bible-f275', 'huppim', 'child', 803),
    ('bible', 'bible-f275', 'naaman', 'child', 804),
    ('bible', 'bible-f275', 'ard', 'child', 805),
    ('bible', 'bible-f275', 'becher', 'child', 806),
    ('bible', 'bible-f275', 'gera', 'child', 807),
    ('bible', 'bible-f275', 'eli', 'child', 808),
    ('bible', 'bible-f275', 'muppim', 'child', 809);
-- bible-f276: Lehi + Sariah → Laman, Lemul, Sam, Nephi, Joeph, Jacob
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f276', FALSE, 275);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f276', 'lehi', 'parent', 810),
    ('bible', 'bible-f276', 'sariah', 'parent', 811),
    ('bible', 'bible-f276', 'laman', 'child', 812),
    ('bible', 'bible-f276', 'lemul', 'child', 813),
    ('bible', 'bible-f276', 'sam', 'child', 814),
    ('bible', 'bible-f276', 'nephi', 'child', 815),
    ('bible', 'bible-f276', 'joeph', 'child', 816),
    ('bible', 'bible-f276', 'jacob-3', 'child', 817);
-- bible-f277: Jacob → Enos
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f277', FALSE, 276);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f277', 'jacob-3', 'parent', 818),
    ('bible', 'bible-f277', 'enos-2', 'child', 819);
-- bible-f278: Enos → Jarom
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f278', FALSE, 277);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f278', 'enos-2', 'parent', 820),
    ('bible', 'bible-f278', 'jarom', 'child', 821);
-- bible-f279: Jarom → Omni
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f279', FALSE, 278);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f279', 'jarom', 'parent', 822),
    ('bible', 'bible-f279', 'omni', 'child', 823);
-- bible-f280: Omni → Chemish, Amaron
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f280', FALSE, 279);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f280', 'omni', 'parent', 824),
    ('bible', 'bible-f280', 'chemish', 'child', 825),
    ('bible', 'bible-f280', 'amaron', 'child', 826);
-- bible-f281: Mohonria Moriancuma → Pagag
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f281', FALSE, 280);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f281', 'mohonria-moriancuma', 'parent', 827),
    ('bible', 'bible-f281', 'pagag', 'child', 828);
-- bible-f282: Father of Jared → Mohonria Moriancuma, Jared
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f282', FALSE, 281);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f282', 'father-of-jared', 'parent', 829),
    ('bible', 'bible-f282', 'mohonria-moriancuma', 'child', 830),
    ('bible', 'bible-f282', 'jared-2', 'child', 831);
-- bible-f283: Orihah → Kib
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f283', FALSE, 282);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f283', 'orihah', 'parent', 832),
    ('bible', 'bible-f283', 'kib', 'child', 833);
-- bible-f284: Jared → Gilgah, Jacon, Orihah, Mahah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f284', FALSE, 283);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f284', 'jared-2', 'parent', 834),
    ('bible', 'bible-f284', 'gilgah', 'child', 835),
    ('bible', 'bible-f284', 'jacon', 'child', 836),
    ('bible', 'bible-f284', 'orihah', 'child', 837),
    ('bible', 'bible-f284', 'mahah', 'child', 838);
-- bible-f285: Kib → Corihor, Shule
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f285', FALSE, 284);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f285', 'kib', 'parent', 839),
    ('bible', 'bible-f285', 'corihor', 'child', 840),
    ('bible', 'bible-f285', 'shule', 'child', 841);
-- bible-f286: Shule → Omer
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f286', FALSE, 285);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f286', 'shule', 'parent', 842),
    ('bible', 'bible-f286', 'omer', 'child', 843);
-- bible-f287: Omer → Emer, Esrom, Corianumr, Jared
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f287', FALSE, 286);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f287', 'omer', 'parent', 844),
    ('bible', 'bible-f287', 'emer', 'child', 845),
    ('bible', 'bible-f287', 'esrom', 'child', 846),
    ('bible', 'bible-f287', 'corianumr', 'child', 847),
    ('bible', 'bible-f287', 'jared-3', 'child', 848);
-- bible-f288: Emer → Coriantum
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f288', FALSE, 287);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f288', 'emer', 'parent', 849),
    ('bible', 'bible-f288', 'coriantum', 'child', 850);
-- bible-f289: Coriantum → Com
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f289', FALSE, 288);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f289', 'coriantum', 'parent', 851),
    ('bible', 'bible-f289', 'com', 'child', 852);
-- bible-f290: Com → Heth
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f290', FALSE, 289);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f290', 'com', 'parent', 853),
    ('bible', 'bible-f290', 'heth-2', 'child', 854);
-- bible-f291: Heth → Shez
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f291', FALSE, 290);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f291', 'heth-2', 'parent', 855),
    ('bible', 'bible-f291', 'shez', 'child', 856);
-- bible-f292: Shez → Riplakish
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f292', FALSE, 291);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f292', 'shez', 'parent', 857),
    ('bible', 'bible-f292', 'riplakish', 'child', 858);
-- bible-f293: Riplakish → Morianton
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f293', FALSE, 292);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f293', 'riplakish', 'parent', 859),
    ('bible', 'bible-f293', 'morianton', 'child', 860);
-- bible-f294: Morianton → Kim
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f294', FALSE, 293);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f294', 'morianton', 'parent', 861),
    ('bible', 'bible-f294', 'kim', 'child', 862);
-- bible-f295: Kim → Levi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f295', FALSE, 294);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f295', 'kim', 'parent', 863),
    ('bible', 'bible-f295', 'levi-4', 'child', 864);
-- bible-f296: Levi → Corom
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f296', FALSE, 295);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f296', 'levi-4', 'parent', 865),
    ('bible', 'bible-f296', 'corom', 'child', 866);
-- bible-f297: Corom → Kish
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f297', FALSE, 296);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f297', 'corom', 'parent', 867),
    ('bible', 'bible-f297', 'kish', 'child', 868);
-- bible-f298: Kish → Lib
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f298', FALSE, 297);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f298', 'kish', 'parent', 869),
    ('bible', 'bible-f298', 'lib', 'child', 870);
-- bible-f299: Lib → Heth
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f299', FALSE, 298);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f299', 'lib', 'parent', 871),
    ('bible', 'bible-f299', 'heth-3', 'child', 872);
-- bible-f300: Heth → Aaron
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f300', FALSE, 299);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f300', 'heth-3', 'parent', 873),
    ('bible', 'bible-f300', 'aaron-2', 'child', 874);
-- bible-f301: Aaron → Amnigaddah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f301', FALSE, 300);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f301', 'aaron-2', 'parent', 875),
    ('bible', 'bible-f301', 'amnigaddah', 'child', 876);
-- bible-f302: Amnigaddah → Coriantam
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f302', FALSE, 301);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f302', 'amnigaddah', 'parent', 877),
    ('bible', 'bible-f302', 'coriantam', 'child', 878);
-- bible-f303: Coriantam → Com
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f303', FALSE, 302);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f303', 'coriantam', 'parent', 879),
    ('bible', 'bible-f303', 'com-2', 'child', 880);
-- bible-f304: Shiblon → Seth
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f304', FALSE, 303);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f304', 'shiblon', 'parent', 881),
    ('bible', 'bible-f304', 'seth-2', 'child', 882);
-- bible-f305: Com → Shiblon
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f305', FALSE, 304);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f305', 'com-2', 'parent', 883),
    ('bible', 'bible-f305', 'shiblon', 'child', 884);
-- bible-f306: Seth → Anah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f306', FALSE, 305);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f306', 'seth-2', 'parent', 885),
    ('bible', 'bible-f306', 'anah-2', 'child', 886);
-- bible-f307: Anah → Ethem
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f307', FALSE, 306);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f307', 'anah-2', 'parent', 887),
    ('bible', 'bible-f307', 'ethem', 'child', 888);
-- bible-f308: Ethem → Moron
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f308', FALSE, 307);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f308', 'ethem', 'parent', 889),
    ('bible', 'bible-f308', 'moron', 'child', 890);
-- bible-f309: Moron → Coriantor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f309', FALSE, 308);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f309', 'moron', 'parent', 891),
    ('bible', 'bible-f309', 'coriantor', 'child', 892);
-- bible-f310: Coriantor → Ether
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f310', FALSE, 309);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f310', 'coriantor', 'parent', 893),
    ('bible', 'bible-f310', 'ether', 'child', 894);
-- bible-f311: Akish + A Daughter of Jared → A Son of Alish, Nimrah
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f311', FALSE, 310);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f311', 'akish', 'parent', 895),
    ('bible', 'bible-f311', 'a-daughter-of-jared', 'parent', 896),
    ('bible', 'bible-f311', 'a-son-of-alish', 'child', 897),
    ('bible', 'bible-f311', 'nimrah', 'child', 898);
-- bible-f312: Jared → A Daughter of Jared
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f312', FALSE, 311);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f312', 'jared-3', 'parent', 899),
    ('bible', 'bible-f312', 'a-daughter-of-jared', 'child', 900);
-- bible-f313: Corihor → Noah, Cohor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f313', FALSE, 312);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f313', 'corihor', 'parent', 901),
    ('bible', 'bible-f313', 'noah-3', 'child', 902),
    ('bible', 'bible-f313', 'cohor', 'child', 903);
-- bible-f314: Noah → Cohor
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f314', FALSE, 313);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f314', 'noah-3', 'parent', 904),
    ('bible', 'bible-f314', 'cohor-2', 'child', 905);
-- bible-f315: Cohor → Nimrod
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f315', FALSE, 314);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f315', 'cohor-2', 'parent', 906),
    ('bible', 'bible-f315', 'nimrod-2', 'child', 907);
-- bible-f316: Anah → Dishon   [adoptive]
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f316', TRUE, 315);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f316', 'anah', 'parent', 908),
    ('bible', 'bible-f316', 'dishon', 'child', 909);
-- bible-f317: Mariam (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('bible', 'bible-f317', FALSE, 316);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('bible', 'bible-f317', 'mariam', 'parent', 910);


-- =================================================================================================
-- SAGA 16 of 17: BABYLONIAN GODS   [id: babylonian-gods, category: mythology]
-- Author:  Compiled by Juan Ignacio Pucheu
-- Medium:  GEDCOM genealogy (Babylonian+Gods.ged)
-- Canon:   As recorded in the GEDCOM file
-- Covers:  29 people and 9 families, imported from a public GEDCOM sample.
-- Rows:    1 houses, 29 people, 9 families, 40 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'babylonian-gods';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('babylonian-gods', 'mythology', 15, 'Babylonian Gods', 'Babylonian Gods', 'GEDCOM genealogy (Babylonian+Gods.ged)', 'Compiled by Juan Ignacio Pucheu', 'As recorded in the GEDCOM file', 'Mythology', '29 people and 9 families, imported from a public GEDCOM sample.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('babylonian-gods', 0, 'Imported from Babylonian+Gods.ged (UTF-8; PAF 5.2.18.0; file dated 22 Jul 2008) by scripts/gedcom-to-saga.mts.'),
    ('babylonian-gods', 1, 'Names are read in mythology mode: the deity''s name is the GEDCOM surname part, and descriptive text in the given-name part (e.g. "queen of the Gods") is dropped.'),
    ('babylonian-gods', 2, '1 display names were corrected from babylonian-gods.json, where the file put titles or epithets in the name (e.g. "(42 further names of Marduk)").'),
    ('babylonian-gods', 3, 'Everyone is in one house, "Babylonian pantheon": the file has no real surnames to group by.');

-- ── Houses (1) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('babylonian-gods', 'Babylonian pantheon', '#4aa8c8', 0);

-- ── People (29, grouped by house) ──────────────────────────────────────────────────────────────
-- Babylonian pantheon (29)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('babylonian-gods', 'primal-wasteland', 'Primal wasteland', 'Babylonian pantheon', 'm', NULL, 0),
    ('babylonian-gods', 'apsu', 'Apsû', 'Babylonian pantheon', 'm', NULL, 1),
    ('babylonian-gods', 'tiamat', 'Tiamat', 'Babylonian pantheon', 'f', NULL, 2),
    ('babylonian-gods', 'mummu', 'Mummu', 'Babylonian pantheon', 'm', NULL, 3),
    ('babylonian-gods', 'lahmu', 'Lahmu', 'Babylonian pantheon', 'm', NULL, 4),
    ('babylonian-gods', 'lahamu', 'Lahamu', 'Babylonian pantheon', 'f', NULL, 5),
    ('babylonian-gods', 'kingu', 'Kingu', 'Babylonian pantheon', 'm', NULL, 6),
    ('babylonian-gods', 'sky-arch', 'Sky arch', 'Babylonian pantheon', 'm', NULL, 7),
    ('babylonian-gods', 'world-of-men', 'World of men', 'Babylonian pantheon', 'm', NULL, 8),
    ('babylonian-gods', 'dust', 'Dust', 'Babylonian pantheon', 'f', NULL, 9),
    ('babylonian-gods', 'man', 'Man', 'Babylonian pantheon', 'm', NULL, 10),
    ('babylonian-gods', 'anshar', 'Anshar', 'Babylonian pantheon', 'm', NULL, 11),
    ('babylonian-gods', 'kishar', 'Kishar', 'Babylonian pantheon', 'f', NULL, 12),
    ('babylonian-gods', 'ea', 'Ea', 'Babylonian pantheon', 'm', NULL, 13),
    ('babylonian-gods', 'anu', 'Anu', 'Babylonian pantheon', 'm', NULL, 14),
    ('babylonian-gods', 'anatu', 'Anatu', 'Babylonian pantheon', 'f', NULL, 15),
    ('babylonian-gods', 'marduk', 'Marduk', 'Babylonian pantheon', 'm', NULL, 16),
    ('babylonian-gods', 'sarpanitum', 'Sarpanitum', 'Babylonian pantheon', 'f', NULL, 17),
    ('babylonian-gods', 'nabu', 'Nabu', 'Babylonian pantheon', 'm', NULL, 18),
    ('babylonian-gods', 'tashmetum', 'Tashmetum', 'Babylonian pantheon', 'f', NULL, 19),
    ('babylonian-gods', 'asaru', 'Asaru', 'Babylonian pantheon', 'm', NULL, 20),
    ('babylonian-gods', 'asarualim', 'Asarualim', 'Babylonian pantheon', 'm', NULL, 21),
    ('babylonian-gods', 'asarualimnunna', 'Asarualimnunna', 'Babylonian pantheon', 'm', NULL, 22),
    ('babylonian-gods', 'asaruludu', 'Asaruludu', 'Babylonian pantheon', 'm', NULL, 23),
    ('babylonian-gods', 'en-ki', 'En-Ki', 'Babylonian pantheon', 'm', NULL, 24),
    ('babylonian-gods', 'namru', 'Namru', 'Babylonian pantheon', 'f', NULL, 25),
    ('babylonian-gods', 'namtillaku', 'Namtillaku', 'Babylonian pantheon', 'f', NULL, 26),
    ('babylonian-gods', 'tutu', 'Tutu', 'Babylonian pantheon', 'm', NULL, 27),
    ('babylonian-gods', 'marduk-names', '(42 further names of Marduk)', 'Babylonian pantheon', 'm', NULL, 28);

-- ── Families (9, each followed by its members) ─────────────────────────────────────────────────
-- babylonian-gods-f1: Primal wasteland → Apsû, Tiamat, Mummu
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f1', 'primal-wasteland', 'parent', 0),
    ('babylonian-gods', 'babylonian-gods-f1', 'apsu', 'child', 1),
    ('babylonian-gods', 'babylonian-gods-f1', 'tiamat', 'child', 2),
    ('babylonian-gods', 'babylonian-gods-f1', 'mummu', 'child', 3);
-- babylonian-gods-f2: Apsû + Tiamat → Lahmu, Lahamu, Kingu, Sky arch, World of men
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f2', 'apsu', 'parent', 4),
    ('babylonian-gods', 'babylonian-gods-f2', 'tiamat', 'parent', 5),
    ('babylonian-gods', 'babylonian-gods-f2', 'lahmu', 'child', 6),
    ('babylonian-gods', 'babylonian-gods-f2', 'lahamu', 'child', 7),
    ('babylonian-gods', 'babylonian-gods-f2', 'kingu', 'child', 8),
    ('babylonian-gods', 'babylonian-gods-f2', 'sky-arch', 'child', 9),
    ('babylonian-gods', 'babylonian-gods-f2', 'world-of-men', 'child', 10);
-- babylonian-gods-f3: Kingu + Dust → Man
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f3', 'kingu', 'parent', 11),
    ('babylonian-gods', 'babylonian-gods-f3', 'dust', 'parent', 12),
    ('babylonian-gods', 'babylonian-gods-f3', 'man', 'child', 13);
-- babylonian-gods-f4: Lahmu + Lahamu → Anshar, Kishar
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f4', 'lahmu', 'parent', 14),
    ('babylonian-gods', 'babylonian-gods-f4', 'lahamu', 'parent', 15),
    ('babylonian-gods', 'babylonian-gods-f4', 'anshar', 'child', 16),
    ('babylonian-gods', 'babylonian-gods-f4', 'kishar', 'child', 17);
-- babylonian-gods-f5: Anshar + Kishar → Ea, Anu, Anatu
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f5', 'anshar', 'parent', 18),
    ('babylonian-gods', 'babylonian-gods-f5', 'kishar', 'parent', 19),
    ('babylonian-gods', 'babylonian-gods-f5', 'ea', 'child', 20),
    ('babylonian-gods', 'babylonian-gods-f5', 'anu', 'child', 21),
    ('babylonian-gods', 'babylonian-gods-f5', 'anatu', 'child', 22);
-- babylonian-gods-f6: Ea → Marduk
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f6', 'ea', 'parent', 23),
    ('babylonian-gods', 'babylonian-gods-f6', 'marduk', 'child', 24);
-- babylonian-gods-f7: Marduk + Sarpanitum → Nabu
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f7', 'marduk', 'parent', 25),
    ('babylonian-gods', 'babylonian-gods-f7', 'sarpanitum', 'parent', 26),
    ('babylonian-gods', 'babylonian-gods-f7', 'nabu', 'child', 27);
-- babylonian-gods-f8: Nabu + Tashmetum (no children)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f8', 'nabu', 'parent', 28),
    ('babylonian-gods', 'babylonian-gods-f8', 'tashmetum', 'parent', 29);
-- babylonian-gods-f9: Anu → Asaru, Asarualim, Asarualimnunna, Asaruludu, En-Ki, Namru, Namtillaku, Tutu, (42 further names of Marduk)
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('babylonian-gods', 'babylonian-gods-f9', 'anu', 'parent', 30),
    ('babylonian-gods', 'babylonian-gods-f9', 'asaru', 'child', 31),
    ('babylonian-gods', 'babylonian-gods-f9', 'asarualim', 'child', 32),
    ('babylonian-gods', 'babylonian-gods-f9', 'asarualimnunna', 'child', 33),
    ('babylonian-gods', 'babylonian-gods-f9', 'asaruludu', 'child', 34),
    ('babylonian-gods', 'babylonian-gods-f9', 'en-ki', 'child', 35),
    ('babylonian-gods', 'babylonian-gods-f9', 'namru', 'child', 36),
    ('babylonian-gods', 'babylonian-gods-f9', 'namtillaku', 'child', 37),
    ('babylonian-gods', 'babylonian-gods-f9', 'tutu', 'child', 38),
    ('babylonian-gods', 'babylonian-gods-f9', 'marduk-names', 'child', 39);


-- =================================================================================================
-- SAGA 17 of 17: NEHRU–GANDHI FAMILY   [id: nehru-gandhi, category: history]
-- Author:  Compiled by Juan Ignacio Pucheu
-- Medium:  GEDCOM genealogy (Nehru-Ghandi+Family.ged)
-- Canon:   As recorded in the GEDCOM file
-- Covers:  32 people and 12 families, imported from a public GEDCOM sample.
-- Rows:    7 houses, 32 people, 12 families, 43 members
-- =================================================================================================

-- ── Reset (removes this saga and, by cascade, all of its rows) ─────────────────────────────────
DELETE FROM saga WHERE id = 'nehru-gandhi';

-- ── Saga ───────────────────────────────────────────────────────────────────────────────────────
INSERT INTO saga (id, category, position, title, work, medium, author, canon, genre, covers) VALUES
    ('nehru-gandhi', 'history', 16, 'Nehru–Gandhi Family', 'Nehru–Gandhi Family', 'GEDCOM genealogy (Nehru-Ghandi+Family.ged)', 'Compiled by Juan Ignacio Pucheu', 'As recorded in the GEDCOM file', 'History', '32 people and 12 families, imported from a public GEDCOM sample.');

-- ── Notes (modelling choices and where sources disagree) ───────────────────────────────────────
INSERT INTO saga_note (saga_id, position, note) VALUES
    ('nehru-gandhi', 0, 'Imported from Nehru-Ghandi+Family.ged (UTF-8; PAF 5.2.18.0; file dated 10 Jul 2008) by scripts/gedcom-to-saga.mts.'),
    ('nehru-gandhi', 1, 'Display names are the person''s name only; a monarch is shown by their regnal name (e.g. King Henry VIII). Titles, title dates and life dates are not imported.'),
    ('nehru-gandhi', 2, '11 names were corrected from nehru-gandhi.json, where the file writes them badly (e.g. "Gangadhar Nehru"); the reasons are in that file.'),
    ('nehru-gandhi', 3, 'Houses are surnames; only the 7 largest keep their own colour, the rest are grouped as "Other families".'),
    ('nehru-gandhi', 4, 'Import warnings: Bansi Dhar Nehru: sex not recorded as M or F, shown as male; Harsha Hutheesing: sex not recorded as M or F, shown as male');

-- ── Houses (7) ─────────────────────────────────────────────────────────────────────────────────
INSERT INTO house (saga_id, name, color, position) VALUES
    ('nehru-gandhi', 'Nehru', '#c8102e', 0),
    ('nehru-gandhi', 'Gandhi', '#e0b23a', 1),
    ('nehru-gandhi', 'Pandit', '#3b6fb6', 2),
    ('nehru-gandhi', 'Hutheesing', '#3f9a4b', 3),
    ('nehru-gandhi', 'Kaul', '#8a5fd0', 4),
    ('nehru-gandhi', 'Maino', '#e07a2e', 5),
    ('nehru-gandhi', 'Anand', '#4aa8c8', 6);

-- ── People (32, grouped by house) ──────────────────────────────────────────────────────────────
-- Nehru (16)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('nehru-gandhi', 'gangadhar-nehru', 'Gangadhar Nehru', 'Nehru', 'm', '1827-00-00', 0),
    ('nehru-gandhi', 'bansi-dhar-nehru', 'Bansi Dhar Nehru', 'Nehru', 'm', NULL, 1),
    ('nehru-gandhi', 'nandlal-nehru', 'Nandlal Nehru', 'Nehru', 'm', '1845-00-00', 2),
    ('nehru-gandhi', 'motilal-nehru', 'Motilal Nehru', 'Nehru', 'm', '1861-05-06', 3),
    ('nehru-gandhi', 'shyamlal-nehru', 'Shyamlal Nehru', 'Nehru', 'm', NULL, 4),
    ('nehru-gandhi', 'uma-nehru', 'Uma Nehru', 'Nehru', 'f', '1884-03-08', 5),
    ('nehru-gandhi', 'shyam-kumari-nehru', 'Shyam Kumari Nehru', 'Nehru', 'f', '1904-00-00', 6),
    ('nehru-gandhi', 'arun-nehru', 'Arun Nehru', 'Nehru', 'm', '1944-04-24', 7),
    ('nehru-gandhi', 'brijlal-nehru', 'Brijlal Nehru', 'Nehru', 'm', '1884-05-05', 8),
    ('nehru-gandhi', 'rameshwari-raina', 'Rameshwari Raina', 'Nehru', 'f', '1886-00-00', 9),
    ('nehru-gandhi', 'braj-kumar-nehru', 'Braj Kumar Nehru', 'Nehru', 'm', '1909-09-04', 10),
    ('nehru-gandhi', 'swarup-rani', 'Swarup Rani', 'Nehru', 'f', '1868-00-00', 11),
    ('nehru-gandhi', 'jawaharlal-nehru', 'Jawaharlal Nehru', 'Nehru', 'm', '1889-11-14', 12),
    ('nehru-gandhi', 'vijaya-lakshmi-nehru', 'Vijaya Lakshmi Nehru', 'Nehru', 'f', '1900-00-00', 13),
    ('nehru-gandhi', 'krishna-nehru', 'Krishna Nehru', 'Nehru', 'f', '1907-00-00', 14),
    ('nehru-gandhi', 'indira-gandhi', 'Indira Gandhi', 'Nehru', 'f', '1917-11-19', 16);
-- Gandhi (6)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('nehru-gandhi', 'feroze-gandhi', 'Feroze Gandhi', 'Gandhi', 'm', '1912-08-12', 17),
    ('nehru-gandhi', 'rajiv-gandhi', 'Rajiv Gandhi', 'Gandhi', 'm', '1944-08-20', 18),
    ('nehru-gandhi', 'sanjay-gandhi', 'Sanjay Gandhi', 'Gandhi', 'm', '1946-12-14', 19),
    ('nehru-gandhi', 'rahul-gandhi', 'Rahul Gandhi', 'Gandhi', 'm', '1970-06-19', 21),
    ('nehru-gandhi', 'priyanka-gandhi', 'Priyanka Gandhi', 'Gandhi', 'f', '1972-01-12', 22),
    ('nehru-gandhi', 'feroze-varun-gandhi', 'Feroze Varun Gandhi', 'Gandhi', 'm', '1980-03-13', 24);
-- Pandit (4)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('nehru-gandhi', 'ranjit-sitaram-pandit', 'Ranjit Sitaram Pandit', 'Pandit', 'm', '1893-09-00', 25),
    ('nehru-gandhi', 'nayantara-sahgal', 'Nayantara Sahgal', 'Pandit', 'f', '1927-00-00', 26),
    ('nehru-gandhi', 'chandralekha-mehta', 'Chandralekha Mehta', 'Pandit', 'f', '1924-00-00', 27),
    ('nehru-gandhi', 'rita-dar', 'Rita Dar', 'Pandit', 'f', '1929-00-00', 28);
-- Hutheesing (3)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('nehru-gandhi', 'gunottam-hutheesing', 'Gunottam Hutheesing', 'Hutheesing', 'm', NULL, 29),
    ('nehru-gandhi', 'harsha-hutheesing', 'Harsha Hutheesing', 'Hutheesing', 'm', '1935-00-00', 30),
    ('nehru-gandhi', 'ajit-hutheesing', 'Ajit Hutheesing', 'Hutheesing', 'm', '1936-03-04', 31);
-- Kaul (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('nehru-gandhi', 'kamala-kaul', 'Kamala Kaul', 'Kaul', 'f', '1899-00-00', 15);
-- Maino (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('nehru-gandhi', 'sonia-maino', 'Sonia Maino', 'Maino', 'f', '1946-12-09', 20);
-- Anand (1)
INSERT INTO person (saga_id, id, name, house, sex, born, position) VALUES
    ('nehru-gandhi', 'maneka-anand', 'Maneka Anand', 'Anand', 'f', '1956-08-26', 23);

-- ── Families (12, each followed by its members) ────────────────────────────────────────────────
-- nehru-gandhi-f1: Gangadhar Nehru → Bansi Dhar Nehru, Nandlal Nehru, Motilal Nehru
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f1', FALSE, 0);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f1', 'gangadhar-nehru', 'parent', 0),
    ('nehru-gandhi', 'nehru-gandhi-f1', 'bansi-dhar-nehru', 'child', 1),
    ('nehru-gandhi', 'nehru-gandhi-f1', 'nandlal-nehru', 'child', 2),
    ('nehru-gandhi', 'nehru-gandhi-f1', 'motilal-nehru', 'child', 3);
-- nehru-gandhi-f2: Nandlal Nehru → Shyamlal Nehru, Brijlal Nehru
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f2', FALSE, 1);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f2', 'nandlal-nehru', 'parent', 4),
    ('nehru-gandhi', 'nehru-gandhi-f2', 'shyamlal-nehru', 'child', 5),
    ('nehru-gandhi', 'nehru-gandhi-f2', 'brijlal-nehru', 'child', 6);
-- nehru-gandhi-f3: Shyamlal Nehru + Uma Nehru → Shyam Kumari Nehru
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f3', FALSE, 2);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f3', 'shyamlal-nehru', 'parent', 7),
    ('nehru-gandhi', 'nehru-gandhi-f3', 'uma-nehru', 'parent', 8),
    ('nehru-gandhi', 'nehru-gandhi-f3', 'shyam-kumari-nehru', 'child', 9);
-- nehru-gandhi-f4: Shyam Kumari Nehru → Arun Nehru
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f4', FALSE, 3);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f4', 'shyam-kumari-nehru', 'parent', 10),
    ('nehru-gandhi', 'nehru-gandhi-f4', 'arun-nehru', 'child', 11);
-- nehru-gandhi-f5: Brijlal Nehru + Rameshwari Raina → Braj Kumar Nehru
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f5', FALSE, 4);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f5', 'brijlal-nehru', 'parent', 12),
    ('nehru-gandhi', 'nehru-gandhi-f5', 'rameshwari-raina', 'parent', 13),
    ('nehru-gandhi', 'nehru-gandhi-f5', 'braj-kumar-nehru', 'child', 14);
-- nehru-gandhi-f6: Motilal Nehru + Swarup Rani → Jawaharlal Nehru, Vijaya Lakshmi Nehru, Krishna Nehru
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f6', FALSE, 5);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f6', 'motilal-nehru', 'parent', 15),
    ('nehru-gandhi', 'nehru-gandhi-f6', 'swarup-rani', 'parent', 16),
    ('nehru-gandhi', 'nehru-gandhi-f6', 'jawaharlal-nehru', 'child', 17),
    ('nehru-gandhi', 'nehru-gandhi-f6', 'vijaya-lakshmi-nehru', 'child', 18),
    ('nehru-gandhi', 'nehru-gandhi-f6', 'krishna-nehru', 'child', 19);
-- nehru-gandhi-f7: Jawaharlal Nehru + Kamala Kaul → Indira Gandhi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f7', FALSE, 6);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f7', 'jawaharlal-nehru', 'parent', 20),
    ('nehru-gandhi', 'nehru-gandhi-f7', 'kamala-kaul', 'parent', 21),
    ('nehru-gandhi', 'nehru-gandhi-f7', 'indira-gandhi', 'child', 22);
-- nehru-gandhi-f8: Feroze Gandhi + Indira Gandhi → Rajiv Gandhi, Sanjay Gandhi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f8', FALSE, 7);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f8', 'feroze-gandhi', 'parent', 23),
    ('nehru-gandhi', 'nehru-gandhi-f8', 'indira-gandhi', 'parent', 24),
    ('nehru-gandhi', 'nehru-gandhi-f8', 'rajiv-gandhi', 'child', 25),
    ('nehru-gandhi', 'nehru-gandhi-f8', 'sanjay-gandhi', 'child', 26);
-- nehru-gandhi-f9: Rajiv Gandhi + Sonia Maino → Rahul Gandhi, Priyanka Gandhi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f9', FALSE, 8);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f9', 'rajiv-gandhi', 'parent', 27),
    ('nehru-gandhi', 'nehru-gandhi-f9', 'sonia-maino', 'parent', 28),
    ('nehru-gandhi', 'nehru-gandhi-f9', 'rahul-gandhi', 'child', 29),
    ('nehru-gandhi', 'nehru-gandhi-f9', 'priyanka-gandhi', 'child', 30);
-- nehru-gandhi-f10: Sanjay Gandhi + Maneka Anand → Feroze Varun Gandhi
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f10', FALSE, 9);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f10', 'sanjay-gandhi', 'parent', 31),
    ('nehru-gandhi', 'nehru-gandhi-f10', 'maneka-anand', 'parent', 32),
    ('nehru-gandhi', 'nehru-gandhi-f10', 'feroze-varun-gandhi', 'child', 33);
-- nehru-gandhi-f11: Ranjit Sitaram Pandit + Vijaya Lakshmi Nehru → Nayantara Sahgal, Chandralekha Mehta, Rita Dar
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f11', FALSE, 10);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f11', 'ranjit-sitaram-pandit', 'parent', 34),
    ('nehru-gandhi', 'nehru-gandhi-f11', 'vijaya-lakshmi-nehru', 'parent', 35),
    ('nehru-gandhi', 'nehru-gandhi-f11', 'nayantara-sahgal', 'child', 36),
    ('nehru-gandhi', 'nehru-gandhi-f11', 'chandralekha-mehta', 'child', 37),
    ('nehru-gandhi', 'nehru-gandhi-f11', 'rita-dar', 'child', 38);
-- nehru-gandhi-f12: Gunottam Hutheesing + Krishna Nehru → Harsha Hutheesing, Ajit Hutheesing
INSERT INTO family (saga_id, id, adoptive, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f12', FALSE, 11);
INSERT INTO family_member (saga_id, family_id, person_id, role, position) VALUES
    ('nehru-gandhi', 'nehru-gandhi-f12', 'gunottam-hutheesing', 'parent', 39),
    ('nehru-gandhi', 'nehru-gandhi-f12', 'krishna-nehru', 'parent', 40),
    ('nehru-gandhi', 'nehru-gandhi-f12', 'harsha-hutheesing', 'child', 41),
    ('nehru-gandhi', 'nehru-gandhi-f12', 'ajit-hutheesing', 'child', 42);


-- =================================================================================================
-- End of seed: 17 sagas.
-- =================================================================================================
COMMIT;
