BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "benchmark_case_result" (
    "id" bigserial PRIMARY KEY,
    "runId" bigint NOT NULL,
    "caseCode" text NOT NULL,
    "scanType" text NOT NULL,
    "language" text NOT NULL,
    "inputText" text NOT NULL,
    "expectedRiskLevel" text NOT NULL,
    "actualRiskLevel" text,
    "expectedCategory" text NOT NULL,
    "actualCategory" text,
    "passed" boolean NOT NULL,
    "latencyMs" bigint NOT NULL,
    "errorMessage" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "benchmark_case_run_idx" ON "benchmark_case_result" USING btree ("runId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "benchmark_run" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "modelUsed" text NOT NULL,
    "status" text NOT NULL,
    "totalCases" bigint NOT NULL,
    "passedCases" bigint NOT NULL,
    "failedCases" bigint NOT NULL,
    "errorCases" bigint NOT NULL,
    "accuracy" double precision NOT NULL,
    "precision" double precision NOT NULL,
    "recall" double precision NOT NULL,
    "f1Score" double precision NOT NULL,
    "falsePositives" bigint NOT NULL,
    "falseNegatives" bigint NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "benchmark_run_started_idx" ON "benchmark_run" USING btree ("startedAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "benchmark_case_result"
    ADD CONSTRAINT "benchmark_case_result_fk_0"
    FOREIGN KEY("runId")
    REFERENCES "benchmark_run"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR shadow_backend
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('shadow_backend', '20261225062254564', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225062254564', "timestamp" = now();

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
