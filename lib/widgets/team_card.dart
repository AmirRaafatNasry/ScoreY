import 'package:flutter/material.dart';
import 'package:scorey/models/team.dart';
import 'package:scorey/theme/app_spacing.dart';

class TeamCard extends StatelessWidget {
  const TeamCard({
    super.key,
    required this.team,
    required this.isAdmin,
    required this.rank,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRename,
    required this.onRemove,
  });

  final Team team;
  final bool isAdmin;
  final int rank;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRename;
  final VoidCallback onRemove;

  Color? _getPodiumColor() {
    switch (rank) {
      case 1:
        return const Color(0xFFFFD700);
      case 2:
        return const Color(0xFFC0C0C0);
      case 3:
        return const Color(0xFFCD7F32);
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final podiumColor = _getPodiumColor();
    const scoreContainerColor = Color(0x14000000);

    return Card(
      margin: Theme.of(context).cardTheme.margin,
      elevation: 1,
      color: podiumColor?.withValues(alpha: 0.12),
      child: isAdmin
          ? Padding(
              padding: AppSpacing.cardContent,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      team.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ScoreActionButton(
                        onPressed: onDecrement,
                        icon: Icons.remove,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Container(
                        constraints: const BoxConstraints(minWidth: 56),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                        decoration: const BoxDecoration(
                          color: scoreContainerColor,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        child: Text(
                          team.score.toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      _ScoreActionButton(
                        onPressed: onIncrement,
                        icon: Icons.add,
                      ),
                    ],
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  PopupMenuButton<String>(
                    iconSize: 20,
                    padding: const EdgeInsets.all(AppSpacing.xs),
                    splashRadius: 18,
                    icon: const Icon(Icons.more_vert),
                    onSelected: (value) {
                      if (value == 'edit') {
                        onRename();
                      } else if (value == 'delete') {
                        onRemove();
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit_outlined, size: 20),
                            SizedBox(width: AppSpacing.md),
                            Text('Edit'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                              size: 20,
                            ),
                            SizedBox(width: AppSpacing.md),
                            Text('Delete', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          : Padding(
              padding: AppSpacing.cardContent,
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.md),
                      child: Text(
                        team.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 56,
                    child: Text(
                      team.score.toString(),
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _ScoreActionButton extends StatelessWidget {
  const _ScoreActionButton({required this.onPressed, required this.icon});

  final VoidCallback onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: 32,
          height: 32,
          child: Icon(icon, size: 17, color: Colors.white),
        ),
      ),
    );
  }
}
