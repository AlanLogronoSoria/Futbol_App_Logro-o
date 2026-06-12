import 'package:flutter/material.dart';
import '../../domain/entities/match_entity.dart';
import '../../../match_detail/presentation/pages/match_detail_page.dart';
import '../../../../shared/themes/app_theme.dart';

class MatchCard extends StatelessWidget {
  final MatchEntity match;

  const MatchCard({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final hasStarted = match.status != 'SCHEDULED' && match.status != 'TIMED';
    final scoreText = hasStarted
        ? '${match.homeScore ?? 0} - ${match.awayScore ?? 0}'
        : 'VS';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
        border: const Border(
          top: BorderSide(color: Color(0x33FFFFFF), width: 1),
          left: BorderSide(color: Color(0x33FFFFFF), width: 1),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0xCC02060C),
            blurRadius: 40,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MatchDetailPage(matchId: match.id),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: AppTheme.primary.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Text(
                        match.stage,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppTheme.primary,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildTeamInfo(match.homeTeamName, match.homeTeamLogo, true),
                    Column(
                      children: [
                        Text(
                          scoreText,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: hasStarted
                                ? AppTheme.onSurface
                                : AppTheme.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: hasStarted
                                ? AppTheme.error.withValues(alpha: 0.15)
                                : AppTheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            match.status,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                              color: hasStarted
                                  ? AppTheme.error
                                  : AppTheme.primaryFixedDim,
                            ),
                          ),
                        ),
                      ],
                    ),
                    _buildTeamInfo(match.awayTeamName, match.awayTeamLogo, false),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 14,
                      color: AppTheme.onSurfaceVariant.withValues(alpha: 0.6),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      match.stadium,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.onSurfaceVariant.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTeamInfo(String name, String logoUrl, bool isHome) {
    return Expanded(
      child: Column(
        children: [
          logoUrl.isNotEmpty
              ? Image.network(
                  logoUrl,
                  width: 48,
                  height: 48,
                  errorBuilder: (c, e, s) => Icon(
                    Icons.sports_soccer,
                    size: 48,
                    color: AppTheme.primary.withValues(alpha: 0.5),
                  ),
                )
              : Icon(
                  Icons.sports_soccer,
                  size: 48,
                  color: AppTheme.primary.withValues(alpha: 0.5),
                ),
          const SizedBox(height: 8),
          Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
