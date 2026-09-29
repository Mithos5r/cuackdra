BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "cart" ADD COLUMN "anonymousId" text;
ALTER TABLE "cart" ALTER COLUMN "serverUserId" DROP NOT NULL;
CREATE UNIQUE INDEX "cart_anonymous_unique_idx" ON "cart" USING btree ("anonymousId");

--
-- MIGRATION VERSION FOR cuackdra
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('cuackdra', '20260911105852300', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260911105852300', "timestamp" = now();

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
    VALUES ('serverpod_auth_idp', '20260824182405944', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182405944', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260824182354731', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182354731', "timestamp" = now();


COMMIT;
