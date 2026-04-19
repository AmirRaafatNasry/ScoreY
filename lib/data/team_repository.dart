import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:scorey/models/team.dart';

class TeamRepository {
  TeamRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _teams =>
      _firestore.collection('teams');

  Stream<List<Team>> streamTeams() {
    return _teams
        .orderBy('order')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Team.fromMap(id: doc.id, data: doc.data()))
              .toList(),
        );
  }

  Future<void> ensureDefaultTeams({int count = 12}) async {
    final existing = await _teams.limit(1).get();
    if (existing.docs.isNotEmpty) {
      return;
    }

    final batch = _firestore.batch();
    for (var index = 1; index <= count; index++) {
      final ref = _teams.doc('team_$index');
      batch.set(ref, {'name': '$index', 'score': 0, 'order': index});
    }

    await batch.commit();
  }

  Future<void> incrementScore({
    required String teamId,
    required int delta,
  }) async {
    await _teams.doc(teamId).update({'score': FieldValue.increment(delta)});
  }

  Future<void> setScore({required String teamId, required int score}) async {
    await _teams.doc(teamId).update({'score': score});
  }

  Future<void> renameTeam({
    required String teamId,
    required String name,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      return;
    }

    await _teams.doc(teamId).update({'name': trimmed});
  }

  Future<void> addTeam({String? customName}) async {
    final lastTeam = await _teams
        .orderBy('order', descending: true)
        .limit(1)
        .get();
    final nextOrder = lastTeam.docs.isEmpty
        ? 1
        : ((lastTeam.docs.first.data()['order'] as num?)?.toInt() ?? 0) + 1;

    final name = (customName?.trim().isNotEmpty ?? false)
        ? customName!.trim()
        : 'Team $nextOrder';

    await _teams.add({'name': name, 'score': 0, 'order': nextOrder});
  }

  Future<void> removeTeam(String teamId) async {
    await _teams.doc(teamId).delete();
  }

  Future<void> sortTeamsByScoreDescending() async {
    final snapshot = await _teams.get();
    final docs = snapshot.docs.toList()
      ..sort((a, b) {
        final scoreA = (a.data()['score'] as num?)?.toInt() ?? 0;
        final scoreB = (b.data()['score'] as num?)?.toInt() ?? 0;
        if (scoreA != scoreB) {
          return scoreB.compareTo(scoreA);
        }

        final orderA = (a.data()['order'] as num?)?.toInt() ?? 0;
        final orderB = (b.data()['order'] as num?)?.toInt() ?? 0;
        return orderA.compareTo(orderB);
      });

    final batch = _firestore.batch();
    for (var index = 0; index < docs.length; index++) {
      batch.update(docs[index].reference, {'order': index + 1});
    }

    await batch.commit();
  }

  Future<void> resetAllScores() async {
    final snapshot = await _teams.get();
    final batch = _firestore.batch();

    for (final doc in snapshot.docs) {
      batch.update(doc.reference, {'score': 0});
    }

    await batch.commit();
  }
}
