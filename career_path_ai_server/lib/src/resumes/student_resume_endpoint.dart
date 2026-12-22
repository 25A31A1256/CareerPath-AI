
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class StudentResumeEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // Load the logged-in student's resume.
  Future<StudentResume?> getMyResume(Session session) async {
    final userId = session.authenticated!.userIdentifier;

    return StudentResume.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
  }

  // Save or update the logged-in student's complete resume.
  Future<StudentResume> saveMyResume(
    Session session,
    String fullName,
    String email,
    String phone,
    String location,
    String professionalSummary,
    String education,
    String skills,
    String projects,
    String experience,
    String certifications,
    String links,

    // Personal details
    String? address,

    // 10th / SSC
    String? tenthSchool,
    String? tenthBoard,
    String? tenthYear,
    String? tenthPercentage,

    // Intermediate
    String? intermediateCollege,
    String? intermediateGroup,
    String? intermediateBoard,
    String? intermediateYear,
    String? intermediatePercentage,

    // B.Tech
    String? btechCollege,
    String? btechUniversity,
    String? btechBranch,
    String? btechYear,
    String? btechCgpa,

    // Additional details
    String? languages,
    String? hobbies,
    String? achievements,
  ) async {
    final userId = session.authenticated!.userIdentifier;

    final resume = StudentResume(
      authUserId: userId,
      fullName: fullName,
      email: email,
      phone: phone,
      location: location,
      professionalSummary: professionalSummary,
      education: education,
      skills: skills,
      projects: projects,
      experience: experience,
      certifications: certifications,
      links: links,

      address: address,

      tenthSchool: tenthSchool,
      tenthBoard: tenthBoard,
      tenthYear: tenthYear,
      tenthPercentage: tenthPercentage,

      intermediateCollege: intermediateCollege,
      intermediateGroup: intermediateGroup,
      intermediateBoard: intermediateBoard,
      intermediateYear: intermediateYear,
      intermediatePercentage: intermediatePercentage,

      btechCollege: btechCollege,
      btechUniversity: btechUniversity,
      btechBranch: btechBranch,
      btechYear: btechYear,
      btechCgpa: btechCgpa,

      languages: languages,
      hobbies: hobbies,
      achievements: achievements,
    );

    final saved = await StudentResume.db.upsertRow(
      session,
      resume,
      conflictColumns: (t) => [t.authUserId],
    );

    if (saved == null) {
      throw StateError('Unable to save resume.');
    }

    return saved;
  }
}
