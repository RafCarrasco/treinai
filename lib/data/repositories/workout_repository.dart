import 'package:cloud_firestore/cloud_firestore.dart';

class WorkoutRepository {
  final _db = FirebaseFirestore.instance;

  Stream<List<Map<String, dynamic>>> workoutsForAthlete(
    String athleteId,
  ) async* {
    final assignSnap = _db.collection('users/$athleteId/assignments');
    await for (final a in assignSnap.snapshots()) {
      final ids = a.docs.map((d) => d.id).toList();
      if (ids.isEmpty) {
        yield [];
        continue;
      }
      final chunks = <List<String>>[];
      for (var i = 0; i < ids.length; i += 10) {
        chunks.add(ids.sublist(i, i + 10 > ids.length ? ids.length : i + 10));
      }
      final results = <Map<String, dynamic>>[];
      for (final c in chunks) {
        final q = await _db
            .collection('workouts')
            .where(FieldPath.documentId, whereIn: c)
            .get();
        results.addAll(q.docs.map((d) => {'id': d.id, ...d.data()}));
      }
      yield results;
    }
  }
}
