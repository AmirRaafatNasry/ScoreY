class Team {
  const Team({
    required this.id,
    required this.name,
    required this.score,
    required this.order,
  });

  final String id;
  final String name;
  final int score;
  final int order;

  factory Team.fromMap({
    required String id,
    required Map<String, dynamic> data,
  }) {
    return Team(
      id: id,
      name: (data['name'] as String?)?.trim().isNotEmpty == true
          ? data['name'] as String
          : 'Unnamed Team',
      score: (data['score'] as num?)?.toInt() ?? 0,
      order: (data['order'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'score': score, 'order': order};
  }
}
