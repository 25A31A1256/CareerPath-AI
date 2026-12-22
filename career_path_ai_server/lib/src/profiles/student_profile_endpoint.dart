
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class StudentProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // Get the current student's profile.
  Future<StudentProfile?> getMyProfile(Session session) async {
    final userIdentifier =
        session.authenticated!.userIdentifier;

    return StudentProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userIdentifier),
    );
  }

  // Save or update the current student's profile.
  Future<StudentProfile> saveMyProfile(
    Session session,
    String fullName,
    String college,
    String branch,
    String studyYear,
    String skills,
    String interests,
  ) async {
    final userIdentifier =
        session.authenticated!.userIdentifier;

    final profile = StudentProfile(
      authUserId: userIdentifier,
      fullName: fullName,
      college: college,
      branch: branch,
      studyYear: studyYear,
      skills: skills,
      interests: interests,
    );

    final savedProfile = await StudentProfile.db.upsertRow(
      session,
      profile,
      conflictColumns: (t) => [t.authUserId],
    );

    if (savedProfile == null) {
      throw StateError('Unable to save student profile.');
    }

    return savedProfile;
  }
}
