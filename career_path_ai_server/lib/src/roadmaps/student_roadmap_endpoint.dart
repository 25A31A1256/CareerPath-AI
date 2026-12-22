
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class StudentRoadmapEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // Load the logged-in student's roadmap.
  Future<StudentRoadmap?> getMyRoadmap(Session session) async {
    final userId = session.authenticated!.userIdentifier;

    return StudentRoadmap.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
  }

  // Save or update the student's learning progress.
  Future<StudentRoadmap> saveMyRoadmap(
    Session session,
    String targetCareer,
    String completedSteps,
  ) async {
    final userId = session.authenticated!.userIdentifier;

    final roadmap = StudentRoadmap(
      authUserId: userId,
      targetCareer: targetCareer,
      completedSteps: completedSteps,
      updatedAt: DateTime.now(),
    );

    final saved = await StudentRoadmap.db.upsertRow(
      session,
      roadmap,
      conflictColumns: (t) => [t.authUserId],
    );

    if (saved == null) {
      throw StateError('Unable to save learning roadmap.');
    }

    return saved;
  }
}
