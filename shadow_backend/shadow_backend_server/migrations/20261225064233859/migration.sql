BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "community_report" (
    "id" bigserial PRIMARY KEY,
    "reportTitle" text NOT NULL,
    "scamType" text NOT NULL,
    "description" text NOT NULL,
    "suspiciousContent" text,
    "platform" text NOT NULL,
    "language" text NOT NULL,
    "riskLevel" text NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "community_report_created_idx" ON "community_report" USING btree ("createdAt");
CREATE INDEX "community_report_type_idx" ON "community_report" USING btree ("scamType");


--
-- MIGRATION VERSION FOR shadow_backend
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('shadow_backend', '20261225064233859', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225064233859', "timestamp" = now();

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
