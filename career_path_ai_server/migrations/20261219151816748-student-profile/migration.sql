BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "student_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" text NOT NULL,
    "fullName" text NOT NULL,
    "college" text NOT NULL,
    "branch" text NOT NULL,
    "studyYear" text NOT NULL,
    "skills" text NOT NULL,
    "interests" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "student_profile_auth_user_id_idx" ON "student_profile" USING btree ("authUserId");


--
-- MIGRATION VERSION FOR career_path_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('career_path_ai', '20261219151816748-student-profile', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219151816748-student-profile', "timestamp" = now();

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
