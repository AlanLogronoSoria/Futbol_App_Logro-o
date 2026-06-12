import 'package:flutter/material.dart';
import '../../domain/entities/match_entity.dart';
import '../../domain/usecases/get_matches_by_date.dart';
import '../widgets/match_card.dart';
import '../widgets/date_picker_widget.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/empty_widget.dart';
import '../../../../shared/themes/app_theme.dart';
import '../../../../main.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late DateTime _selectedDate;
  late Future<List<MatchEntity>> _matchesFuture;
  int _selectedNavIndex = 0;

  @override
  void initState() {
    super.initState();
    _initDate();
    _fetchMatches();
  }

  void _initDate() {
    final now = DateTime.now();
    final start = DateTime(2026, 6, 11);
    final end = DateTime(2026, 7, 19);

    if (now.isAfter(start) && now.isBefore(end)) {
      _selectedDate = now;
    } else {
      _selectedDate = start;
    }
  }

  void _fetchMatches() {
    final getMatchesByDateUseCase = sl<GetMatchesByDateUseCase>();
    _matchesFuture = getMatchesByDateUseCase(_selectedDate);
  }

  void _onDateChanged(DateTime newDate) {
    setState(() {
      _selectedDate = newDate;
      _fetchMatches();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WORLD CUP 2026'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: DatePickerWidget(
              selectedDate: _selectedDate,
              onDateSelected: _onDateChanged,
            ),
          ),
          Expanded(
            child: FutureBuilder<List<MatchEntity>>(
              future: _matchesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const LoadingWidget();
                } else if (snapshot.hasError) {
                  return CustomErrorWidget(
                    message: _getErrorMessage(snapshot.error),
                    onRetry: () {
                      setState(() {
                        _fetchMatches();
                      });
                    },
                  );
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const EmptyWidget();
                }

                final matches = snapshot.data!;
                return ListView.builder(
                  padding: const EdgeInsets.only(bottom: 100),
                  itemCount: matches.length,
                  itemBuilder: (context, index) {
                    return MatchCard(match: matches[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerHighest.withValues(alpha: 0.9),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
        border: const Border(
          top: BorderSide(color: Color(0x1AFFFFFF)),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryContainer.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.sports_soccer, 'Matches', 0),
              _navItem(Icons.newspaper, 'News', 1),
              _navItem(Icons.leaderboard, 'Standings', 2),
              _navItem(Icons.groups, 'Teams', 3),
              _navItem(Icons.more_horiz, 'Menu', 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final isSelected = _selectedNavIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedNavIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? AppTheme.primary : AppTheme.onSurfaceVariant,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
                color:
                    isSelected ? AppTheme.primary : AppTheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getErrorMessage(Object? error) {
    return error.toString();
  }
}
