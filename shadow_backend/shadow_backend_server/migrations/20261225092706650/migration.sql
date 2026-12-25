BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "benchmark_run" ADD COLUMN "evaluatedCases" bigint NOT NULL DEFAULT 0;
ALTER TABLE "benchmark_run" ADD COLUMN "completionRate" double precision NOT NULL DEFAULT 0.0;

--
-- MIGRATION VERSION FOR shadow_backend
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('shadow_backend', '20261225092706650', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225092706650', "timestamp" = now();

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
