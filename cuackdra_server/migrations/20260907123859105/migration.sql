BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "care_tip" (
    "id" bigserial PRIMARY KEY,
    "tip" text NOT NULL,
    "productId" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "category" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "slug" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "category_slug_unique_idx" ON "category" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "news_article" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "excerpt" text NOT NULL,
    "category" text NOT NULL,
    "imageUrl" text NOT NULL,
    "date" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "product" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "descriptionShort" text NOT NULL,
    "descriptionFull" text NOT NULL,
    "series" text NOT NULL,
    "priceCents" bigint NOT NULL,
    "originalPriceCents" bigint,
    "ratingScore" double precision NOT NULL,
    "reviewCount" bigint NOT NULL,
    "cuackPoints" bigint NOT NULL,
    "imageUrl" text NOT NULL,
    "gallery" json NOT NULL,
    "badges" json NOT NULL,
    "tintColorHex" text,
    "serialNumber" bigint,
    "totalEdition" bigint,
    "published" boolean NOT NULL,
    "categoryId" bigint
);

-- Indexes
CREATE INDEX "product_category_idx" ON "product" USING btree ("categoryId");
CREATE INDEX "product_rating_idx" ON "product" USING btree ("ratingScore");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "product_feature" (
    "id" bigserial PRIMARY KEY,
    "label" text NOT NULL,
    "icon" text NOT NULL,
    "productId" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "product_spec" (
    "id" bigserial PRIMARY KEY,
    "label" text NOT NULL,
    "value" text NOT NULL,
    "productId" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "review" (
    "id" bigserial PRIMARY KEY,
    "author" text NOT NULL,
    "rating" double precision NOT NULL,
    "comment" text NOT NULL,
    "productId" bigint NOT NULL
);

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "care_tip"
    ADD CONSTRAINT "care_tip_fk_0"
    FOREIGN KEY("productId")
    REFERENCES "product"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "product"
    ADD CONSTRAINT "product_fk_0"
    FOREIGN KEY("categoryId")
    REFERENCES "category"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "product_feature"
    ADD CONSTRAINT "product_feature_fk_0"
    FOREIGN KEY("productId")
    REFERENCES "product"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "product_spec"
    ADD CONSTRAINT "product_spec_fk_0"
    FOREIGN KEY("productId")
    REFERENCES "product"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "review"
    ADD CONSTRAINT "review_fk_0"
    FOREIGN KEY("productId")
    REFERENCES "product"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR cuackdra
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('cuackdra', '20260907123859105', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260907123859105', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();


COMMIT;
