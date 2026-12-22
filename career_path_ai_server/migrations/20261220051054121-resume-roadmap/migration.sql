BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "student_resume" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "fullName" text NOT NULL,
    "email" text NOT NULL,
    "phone" text NOT NULL,
    "location" text NOT NULL,
    "professionalSummary" text NOT NULL,
    "education" text NOT NULL,
    "skills" text NOT NULL,
    "projects" text NOT NULL,
    "experience" text NOT NULL,
    "certifications" text NOT NULL,
    "links" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "student_resume_auth_user_id_idx" ON "student_resume" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "student_roadmap" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "targetCareer" text NOT NULL,
    "completedSteps" text NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "student_roadmap_auth_user_id_idx" ON "student_roadmap" USING btree ("authUserId");


--
-- MIGRATION VERSION FOR career_path_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('career_path_ai', '20261220051054121-resume-roadmap', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261220051054121-resume-roadmap', "timestamp" = now();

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
