BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "student_resume" ADD COLUMN "address" text;
ALTER TABLE "student_resume" ADD COLUMN "tenthSchool" text;
ALTER TABLE "student_resume" ADD COLUMN "tenthBoard" text;
ALTER TABLE "student_resume" ADD COLUMN "tenthYear" text;
ALTER TABLE "student_resume" ADD COLUMN "tenthPercentage" text;
ALTER TABLE "student_resume" ADD COLUMN "intermediateCollege" text;
ALTER TABLE "student_resume" ADD COLUMN "intermediateGroup" text;
ALTER TABLE "student_resume" ADD COLUMN "intermediateBoard" text;
ALTER TABLE "student_resume" ADD COLUMN "intermediateYear" text;
ALTER TABLE "student_resume" ADD COLUMN "intermediatePercentage" text;
ALTER TABLE "student_resume" ADD COLUMN "btechCollege" text;
ALTER TABLE "student_resume" ADD COLUMN "btechUniversity" text;
ALTER TABLE "student_resume" ADD COLUMN "btechBranch" text;
ALTER TABLE "student_resume" ADD COLUMN "btechYear" text;
ALTER TABLE "student_resume" ADD COLUMN "btechCgpa" text;
ALTER TABLE "student_resume" ADD COLUMN "languages" text;
ALTER TABLE "student_resume" ADD COLUMN "hobbies" text;
ALTER TABLE "student_resume" ADD COLUMN "achievements" text;

--
-- MIGRATION VERSION FOR career_path_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('career_path_ai', '20261220090235524-professional-resume', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261220090235524-professional-resume', "timestamp" = now();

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
