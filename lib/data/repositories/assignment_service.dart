import 'package:cloud_firestore/cloud_firestore.dart';

class AssignmentService {
  final _db = FirebaseFirestore.instance;
  Future<void> assignWorkout({
    required String trainerId,
    required String athleteId,
    required String workoutId,
  }) async {
    await _db.doc('users/$athleteId/assignments/$workoutId').set({
      'workoutId': workoutId,
      'trainerId': trainerId,
    });
  }

  Future<void> unassignWorkout({
    required String athleteId,
    required String workoutId,
  }) async {
    await _db.doc('users/$athleteId/assignments/$workoutId').delete();
  }
}
