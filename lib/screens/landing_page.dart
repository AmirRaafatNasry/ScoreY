import 'package:flutter/material.dart';
import 'package:scorey/data/team_repository.dart';
import 'package:scorey/models/team.dart';
import 'package:scorey/theme/app_spacing.dart';
import 'package:scorey/utils/dialog_helper.dart';
import 'package:scorey/widgets/admin_controls_card.dart';
import 'package:scorey/widgets/team_card.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final TeamRepository _repository = TeamRepository();
  late final Future<void> _seedFuture;
  bool _isAdmin = false;
  int _incrementStep = 1;
  int _decrementStep = 1;

  void _showMessage(String message) {
    if (!mounted) {
      return;
    }
    DialogHelper.showMessage(context, message);
  }

  Future<bool> _requireAdminPassword() {
    return DialogHelper.validatePassword(context);
  }

  @override
  void initState() {
    super.initState();
    _seedFuture = _repository.ensureDefaultTeams(count: 12);
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _toggleAdminAccess() async {
    if (_isAdmin) {
      setState(() => _isAdmin = false);
      return;
    }

    final isValid = await _requireAdminPassword();

    if (isValid) {
      setState(() => _isAdmin = true);
    }
  }

  Future<void> _handleAddTeam() async {
    final name = await DialogHelper.showTextInputDialog(context, label: 'Name');

    if (name == null) return;

    await _repository.addTeam(customName: name);
    _showMessage('Team added');
  }

  Future<void> _handleRenameTeam(Team team) async {
    final name = await DialogHelper.showTextInputDialog(
      context,
      label: 'Name',
      initialValue: team.name,
    );

    if (name == null || name.trim().isEmpty) return;

    await _repository.renameTeam(teamId: team.id, name: name);
    _showMessage('Team renamed');
  }

  Future<void> _handleRemoveTeam(Team team) async {
    if (!await _requireAdminPassword()) {
      return;
    }

    final confirmed = await DialogHelper.showConfirmationDialog(
      context,
      message: 'Are you sure you want to delete ${team.name}?',
    );

    if (!confirmed) return;

    await _repository.removeTeam(team.id);
    _showMessage('Team removed');
  }

  Future<void> _handleSortTeams() async {
    await _repository.sortTeamsByScoreDescending();
    _showMessage('Sorted by score');
  }

  Future<void> _handleChangeScoreStep() async {
    final result = await DialogHelper.showScoreStepDialog(
      context,
      initialIncrement: _incrementStep,
      initialDecrement: _decrementStep,
    );

    if (result == null) return;

    setState(() {
      _incrementStep = result.$1;
      _decrementStep = result.$2;
    });
    _showMessage('Score steps updated');
  }

  Future<void> _handleResetScores() async {
    if (!await _requireAdminPassword()) {
      return;
    }

    await _repository.resetAllScores();
    _showMessage('All scores reset to 0');
  }

  Widget _buildLoadingState() {
    return const Center(child: CircularProgressIndicator(color: Colors.black));
  }

  Widget _buildErrorState(String message) {
    return Center(child: Text(message));
  }

  void _showUndoSnackbar({
    required String teamId,
    required int previousScore,
    required String teamName,
  }) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Score updated for $teamName'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            _repository.setScore(teamId: teamId, score: previousScore);
          },
        ),
      ),
    );
  }

  Widget _buildTeamList(List<Team> teams) {
    return ListView.separated(
      padding: AppSpacing.listVertical,
      itemCount: teams.length,
      separatorBuilder: (context, index) {
        if (index == 2 && teams.length > 3) {
          return const Padding(
            padding: EdgeInsets.symmetric(
              vertical: AppSpacing.md,
              horizontal: AppSpacing.md,
            ),
            child: Row(
              children: [
                Icon(Icons.emoji_events, size: 16, color: Color(0x1A000000)),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Divider(
                    height: 1,
                    thickness: 1,
                    color: Color(0x1A000000),
                  ),
                ),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
      itemBuilder: (context, index) {
        final team = teams[index];
        return TeamCard(
          key: ValueKey(team.id),
          team: team,
          isAdmin: _isAdmin,
          rank: index + 1,
          onIncrement: () {
            final previousScore = team.score;
            _repository.incrementScore(teamId: team.id, delta: _incrementStep);
            _showUndoSnackbar(
              teamId: team.id,
              previousScore: previousScore,
              teamName: team.name,
            );
          },
          onDecrement: () {
            final previousScore = team.score;
            _repository.incrementScore(teamId: team.id, delta: -_decrementStep);
            _showUndoSnackbar(
              teamId: team.id,
              previousScore: previousScore,
              teamName: team.name,
            );
          },
          onRename: () => _handleRenameTeam(team),
          onRemove: () => _handleRemoveTeam(team),
        );
      },
    );
  }

  Widget _buildTeamsContent(List<Team> teams) {
    if (teams.isEmpty) {
      return _buildErrorState('No teams available');
    }

    return Column(
      children: [
        if (_isAdmin) ...[
          AdminControlsCard(
            totalTeams: teams.length,
            onAddTeam: _handleAddTeam,
            onResetScores: _handleResetScores,
            onChangeScoreStep: _handleChangeScoreStep,
            onSortTeams: _handleSortTeams,
          ),
          const SizedBox(height: AppSpacing.sectionGap),
        ],
        Expanded(child: _buildTeamList(teams)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 1,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        bottom: _isAdmin
            ? const PreferredSize(
                preferredSize: Size.fromHeight(1),
                child: Divider(height: 1, thickness: 1, color: Colors.white),
              )
            : null,
        title: const Padding(
          padding: EdgeInsets.only(left: AppSpacing.lg),
          child: Text(
            'ScoreY',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: TextButton(
              onPressed: _toggleAdminAccess,
              style: TextButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.sm,
                ),
              ),
              child: Text(_isAdmin ? 'Viewer' : 'Admin'),
            ),
          ),
        ],
      ),
      body: FutureBuilder<void>(
        future: _seedFuture,
        builder: (context, seedSnapshot) {
          if (seedSnapshot.connectionState == ConnectionState.waiting) {
            return _buildLoadingState();
          }

          if (seedSnapshot.hasError) {
            return _buildErrorState('Failed to initialize teams');
          }

          return StreamBuilder<List<Team>>(
            stream: _repository.streamTeams(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return _buildLoadingState();
              }

              if (snapshot.hasError) {
                return _buildErrorState('Failed to load teams');
              }

              final teams = snapshot.data ?? const <Team>[];
              return _buildTeamsContent(teams);
            },
          );
        },
      ),
    );
  }
}
