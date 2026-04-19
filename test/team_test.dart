import 'package:flutter_test/flutter_test.dart';
import 'package:scorey/models/team.dart';

void main() {
  test('Team maps data safely', () {
    final team = Team.fromMap(
      id: 'team_1',
      data: {'name': 'Team 1', 'score': 4, 'order': 1},
    );

    expect(team.id, 'team_1');
    expect(team.name, 'Team 1');
    expect(team.score, 4);
    expect(team.order, 1);
    expect(team.toMap(), {'name': 'Team 1', 'score': 4, 'order': 1});
  });
}
