BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "order" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "order" (
    "id" bigserial PRIMARY KEY,
    "serverUserId" bigint NOT NULL,
    "status" text NOT NULL,
    "totalCents" bigint NOT NULL,
    "eta" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL,
    "receiverName" text,
    "shippingAddress" text,
    "shippingPostalCode" text,
    "shippingCity" text,
    "shippingPhone" text,
    "paymentMethod" text,
    "billingSameAsShipping" boolean NOT NULL,
    "billingName" text,
    "billingTaxId" text,
    "billingPostalCode" text,
    "billingAddress" text
);

-- Indexes
CREATE INDEX "order_user_created_idx" ON "order" USING btree ("serverUserId", "createdAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "order"
    ADD CONSTRAINT "order_fk_0"
    FOREIGN KEY("serverUserId")
    REFERENCES "server_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION RESTORE FOREIGN KEY
--
ALTER TABLE ONLY "order_item"
    ADD CONSTRAINT "order_item_fk_0"
    FOREIGN KEY("orderId")
    REFERENCES "order"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- MIGRATION VERSION FOR cuackdra
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('cuackdra', '20260916123634237', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260916123634237', "timestamp" = now();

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
