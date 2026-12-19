BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "pending_registration" (
    "id" bigserial PRIMARY KEY,
    "token" text NOT NULL,
    "accountRequestId" uuid NOT NULL,
    "email" text NOT NULL,
    "password" text NOT NULL,
    "name" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "pending_registration_token_unique_idx" ON "pending_registration" USING btree ("token");


--
-- MIGRATION VERSION FOR cuackdra
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('cuackdra', '20261217065859852', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261217065859852', "timestamp" = now();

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
