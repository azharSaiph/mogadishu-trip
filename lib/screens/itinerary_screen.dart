import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../data/formatters.dart';
import '../models/trip_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_decorations.dart';
import '../widgets/activity_card.dart';
import '../widgets/app_message.dart';
import '../widgets/app_network_image.dart';
import '../widgets/fade_in.dart';
import '../widgets/floating_sparkle.dart';
import '../widgets/pressable_scale.dart';
import '../widgets/section_header.dart';
import '../widgets/summary_card.dart';

class ItineraryScreen extends StatefulWidget {
  const ItineraryScreen({super.key, this.initialDay = 0});

  final int initialDay;

  @override
  State<ItineraryScreen> createState() => _ItineraryScreenState();
}

class _ItineraryScreenState extends State<ItineraryScreen> {
  static const double _dayPillExtent = 106; // pill width + separator

  final ScrollController _dayScroll = ScrollController();
  final Set<String> _completed = {};

  late int _selectedDay;
  bool _recommendationDismissed = false;
  bool _recommendationAdded = false;

  List<TripDay> get _days => DummyData.trip.days;
  TripDay get _day => _days[_selectedDay];

  @override
  void initState() {
    super.initState();
    _selectedDay = widget.initialDay.clamp(0, DummyData.trip.days.length - 1).toInt();
  }

  @override
  void dispose() {
    _dayScroll.dispose();
    super.dispose();
  }

  void _selectDay(int index) {
    if (index < 0 || index >= _days.length || index == _selectedDay) return;
    setState(() => _selectedDay = index);

    if (_dayScroll.hasClients) {
      final target = (index * _dayPillExtent)
          .clamp(0.0, _dayScroll.position.maxScrollExtent)
          .toDouble();
      _dayScroll.animateTo(
        target,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _toggleCompleted(String id) {
    setState(() {
      if (!_completed.remove(id)) _completed.add(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final day = _day;
    final activities = day.activities;
    final isLastDay = _selectedDay == _days.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: Text(DummyData.trip.destinationLine),
        actions: [
          IconButton(
            icon: const Icon(Icons.ios_share_outlined),
            tooltip: 'Share itinerary',
            onPressed: () => showAppMessage(context, 'Itinerary link copied (demo)'),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
        children: [
          const FadeSlideIn(
            child: Text(
              'Your itinerary',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600, letterSpacing: -0.6),
            ),
          ),
          const SizedBox(height: 4),
          FadeSlideIn(
            delay: const Duration(milliseconds: 40),
            child: Text(
              '${DummyData.trip.dateRange} · ${DummyData.trip.travelers} travelers',
              style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
          ),
          const SizedBox(height: 18),

          // Day selector
          FadeSlideIn(
            delay: const Duration(milliseconds: 80),
            child: SizedBox(
              height: 78,
              child: ListView.separated(
                controller: _dayScroll,
                scrollDirection: Axis.horizontal,
                itemCount: _days.length,
                separatorBuilder: (context, index) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  return _DayPill(
                    day: _days[index],
                    selected: index == _selectedDay,
                    onTap: () => _selectDay(index),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Summary cards
          FadeSlideIn(
            delay: const Duration(milliseconds: 120),
            child: Row(
              children: [
                Expanded(
                  child: SummaryCard(
                    icon: Icons.directions_walk_rounded,
                    label: 'Activities',
                    value: '${day.activityCount} times',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SummaryCard(
                    icon: Icons.route_rounded,
                    label: 'Walking',
                    value: '${day.walkingKm.toStringAsFixed(1)} km',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SummaryCard(
                    icon: Icons.account_balance_wallet_outlined,
                    label: 'Est. cost',
                    value: formatYen(day.totalCost),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // AI recommendation
          if (!_recommendationDismissed)
            FadeSlideIn(
              delay: const Duration(milliseconds: 160),
              child: _RecommendationCard(
                recommendation: DummyData.aiRecommendation,
                added: _recommendationAdded,
                onMaybeLater: () => setState(() => _recommendationDismissed = true),
                onAdd: () {
                  setState(() => _recommendationAdded = true);
                  showAppMessage(context, 'Cafe added to your itinerary (demo)');
                },
              ),
            ),
          if (!_recommendationDismissed) const SizedBox(height: 28),

          // Daily list
          FadeSlideIn(
            delay: const Duration(milliseconds: 200),
            child: Row(
              children: [
                Expanded(
                  child: SectionHeader(
                    title: 'Day ${day.number} · ${day.date}',
                    subtitle: day.aiTip,
                  ),
                ),
                const SizedBox(width: 8),
                _NavArrow(
                  icon: Icons.chevron_left_rounded,
                  enabled: _selectedDay > 0,
                  onTap: () => _selectDay(_selectedDay - 1),
                ),
                const SizedBox(width: 8),
                _NavArrow(
                  icon: Icons.chevron_right_rounded,
                  enabled: !isLastDay,
                  onTap: () => _selectDay(_selectedDay + 1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideIn(
            key: ValueKey('day-list-$_selectedDay'),
            delay: const Duration(milliseconds: 240),
            child: Container(
              decoration: AppDecorations.card(radius: 24),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Column(
                children: [
                  for (var i = 0; i < activities.length; i++) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                      child: ActivityCard(
                        activity: activities[i],
                        isDone: _completed.contains(activities[i].id),
                        onTap: () => _toggleCompleted(activities[i].id),
                      ),
                    ),
                    if (i < activities.length - 1)
                      const Padding(
                        padding: EdgeInsets.only(left: 72),
                        child: Divider(height: 1, color: AppColors.border),
                      ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              'Tap an activity to mark it complete',
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayPill extends StatelessWidget {
  const _DayPill({
    required this.day,
    required this.selected,
    required this.onTap,
  });

  final TripDay day;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
        width: 96,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? AppColors.ink : AppColors.border),
          boxShadow: selected
              ? const <BoxShadow>[]
              : const [BoxShadow(color: AppColors.shadow, blurRadius: 10, offset: Offset(0, 3))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 260),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : AppColors.textPrimary,
              ),
              child: Text('Day ${day.number}'),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 260),
              style: TextStyle(
                fontSize: 12,
                color: selected ? Colors.white70 : AppColors.textSecondary,
              ),
              child: Text(day.date),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavArrow extends StatelessWidget {
  const _NavArrow({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: enabled ? onTap : null,
      child: AnimatedOpacity(
        opacity: enabled ? 1 : 0.3,
        duration: const Duration(milliseconds: 200),
        child: Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: AppDecorations.card(radius: 17),
          child: Icon(icon, size: 20),
        ),
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  const _RecommendationCard({
    required this.recommendation,
    required this.added,
    required this.onMaybeLater,
    required this.onAdd,
  });

  final AiRecommendation recommendation;
  final bool added;
  final VoidCallback onMaybeLater;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppDecorations.card(radius: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppNetworkImage(
                url: recommendation.imageUrl,
                width: 84,
                height: 84,
                borderRadius: BorderRadius.circular(16),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const FloatingSparkle(size: 14, color: AppColors.accent),
                        const SizedBox(width: 6),
                        Text(
                          recommendation.title,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      recommendation.message,
                      style: const TextStyle(fontSize: 14, height: 1.35),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _ActionButton(
                  label: 'Maybe later',
                  filled: false,
                  onTap: onMaybeLater,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ActionButton(
                  label: added ? 'Added' : 'Add to itinerary',
                  filled: true,
                  onTap: added ? null : onAdd,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.filled,
    required this.onTap,
  });

  final String label;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: filled ? AppColors.ink : AppColors.surface,
          borderRadius: BorderRadius.circular(21),
          border: Border.all(color: filled ? AppColors.ink : AppColors.border),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: filled ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
