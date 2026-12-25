BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "scam_scan_record" (
    "id" bigserial PRIMARY KEY,
    "scanType" text NOT NULL,
    "inputText" text NOT NULL,
    "language" text NOT NULL,
    "riskLevel" text NOT NULL,
    "scamCategory" text NOT NULL,
    "indicators" json NOT NULL,
    "explanation" text NOT NULL,
    "safetyActions" json NOT NULL,
    "modelUsed" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "scam_scan_created_idx" ON "scam_scan_record" USING btree ("createdAt");


--
-- MIGRATION VERSION FOR shadow_backend
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('shadow_backend', '20261225050919242', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225050919242', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
