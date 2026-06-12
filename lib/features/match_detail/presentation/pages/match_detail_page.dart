import 'package:flutter/material.dart';
import '../../domain/entities/match_detail_entity.dart';
import '../../domain/usecases/get_match_detail.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/themes/app_theme.dart';
import '../../../../core/utils/date_formatters.dart';
import '../../../../main.dart';

class MatchDetailPage extends StatefulWidget {
  final int matchId;

  const MatchDetailPage({super.key, required this.matchId});

  @override
  State<MatchDetailPage> createState() => _MatchDetailPageState();
}

class _MatchDetailPageState extends State<MatchDetailPage> {
  late Future<MatchDetailEntity> _matchDetailFuture;

  @override
  void initState() {
    super.initState();
    _fetchMatchDetail();
  }

  void _fetchMatchDetail() {
    final getMatchDetailUseCase = sl<GetMatchDetailUseCase>();
    _matchDetailFuture = getMatchDetailUseCase(widget.matchId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Details'),
      ),
      body: FutureBuilder<MatchDetailEntity>(
        future: _matchDetailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget();
          } else if (snapshot.hasError) {
            return CustomErrorWidget(
              message: snapshot.error.toString(),
              onRetry: () {
                setState(() {
                  _fetchMatchDetail();
                });
              },
            );
          } else if (!snapshot.hasData) {
            return const Center(
              child: Text(
                'Data not available',
                style: TextStyle(color: AppTheme.onSurfaceVariant),
              ),
            );
          }

          final match = snapshot.data!;
          final hasStarted =
              match.status != 'SCHEDULED' && match.status != 'TIMED';

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildScoreCard(match, hasStarted),
                const SizedBox(height: 24),
                _buildInfoCard(match),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildScoreCard(MatchDetailEntity match, bool hasStarted) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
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
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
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
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                color: AppTheme.primary,
              ),
            ),
          ),
          if (match.group != null && match.group!.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              match.group!,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildTeamInfo(
                  match.homeTeamName, match.homeTeamLogo, true),
              Column(
                children: [
                  Text(
                    hasStarted
                        ? '${match.homeScore ?? 0} - ${match.awayScore ?? 0}'
                        : 'VS',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      color: hasStarted
                          ? AppTheme.onSurface
                          : AppTheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: hasStarted
                          ? AppTheme.error.withValues(alpha: 0.15)
                          : AppTheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      match.status,
                      style: TextStyle(
                        fontSize: 12,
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
              _buildTeamInfo(
                  match.awayTeamName, match.awayTeamLogo, false),
            ],
          ),
        ],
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
                  width: 64,
                  height: 64,
                  errorBuilder: (c, e, s) => Icon(
                    Icons.sports_soccer,
                    size: 64,
                    color: AppTheme.primary.withValues(alpha: 0.5),
                  ),
                )
              : Icon(
                  Icons.sports_soccer,
                  size: 64,
                  color: AppTheme.primary.withValues(alpha: 0.5),
                ),
          const SizedBox(height: 12),
          Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppTheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(MatchDetailEntity match) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Match Information',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppTheme.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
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
          child: Column(
            children: [
              _buildInfoRow(Icons.calendar_today, 'Date',
                  DateFormatters.formatToReadableDate(match.date)),
              _buildDivider(),
              _buildInfoRow(Icons.access_time, 'Time (Local)',
                  DateFormatters.formatToLocalTime(match.date)),
              _buildDivider(),
              _buildInfoRow(
                  Icons.location_on, 'Stadium', match.stadium),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primary, size: 20),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppTheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: AppTheme.outlineVariant.withValues(alpha: 0.4),
      height: 1,
    );
  }
}
