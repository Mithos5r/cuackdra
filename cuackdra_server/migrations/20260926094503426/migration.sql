BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "curated_shelf" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "curated_shelf_slug_unique_idx" ON "curated_shelf" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "curated_shelf_item" (
    "id" bigserial PRIMARY KEY,
    "shelfId" bigint NOT NULL,
    "productId" bigint NOT NULL,
    "position" bigint NOT NULL
);

-- Indexes
CREATE INDEX "curated_shelf_item_position_idx" ON "curated_shelf_item" USING btree ("shelfId", "position");
CREATE UNIQUE INDEX "curated_shelf_item_unique_idx" ON "curated_shelf_item" USING btree ("shelfId", "productId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "news_article" ADD COLUMN "published" boolean NOT NULL DEFAULT true;
ALTER TABLE "news_article" ADD COLUMN "position" bigint;
CREATE INDEX "news_article_position_idx" ON "news_article" USING btree ("position");
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "curated_shelf_item"
    ADD CONSTRAINT "curated_shelf_item_fk_0"
    FOREIGN KEY("shelfId")
    REFERENCES "curated_shelf"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "curated_shelf_item"
    ADD CONSTRAINT "curated_shelf_item_fk_1"
    FOREIGN KEY("productId")
    REFERENCES "product"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR cuackdra
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('cuackdra', '20260926094503426', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260926094503426', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260910193913364-string-rate-limit-keys', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260910193913364-string-rate-limit-keys', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260824182354731', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182354731', "timestamp" = now();


COMMIT;
