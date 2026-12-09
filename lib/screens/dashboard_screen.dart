import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/trip_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_decorations.dart';
import '../widgets/activity_card.dart';
import '../widgets/app_network_image.dart';
import '../widgets/destination_card.dart';
import '../widgets/fade_in.dart';
import '../widgets/fade_page_route.dart';
import '../widgets/pressable_scale.dart';
import '../widgets/section_header.dart';
import '../widgets/summary_card.dart';
import 'itinerary_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const double _heroHeight = 420;
  static const double _sheetOffset = 330;

  void _openItinerary(BuildContext context, {int day = 0}) {
    Navigator.of(context).push(
      FadePageRoute<void>(builder: (_) => ItineraryScreen(initialDay: day)),
    );
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Notifications',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                for (final note in DummyData.notifications)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: AppDecorations.card(radius: 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                note.title,
                                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                              ),
                            ),
                            Text(
                              note.time,
                              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          note.message,
                          style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final trip = DummyData.trip;
    final today = trip.days.first;
    final restaurantsToday = DummyData.bookings
        .where((b) => b.type == BookingType.restaurant && b.dateLabel == today.date)
        .length;
    final upNext = today.activities.skip(1).take(2).toList();

    return Scaffold(
      body: Stack(
        children: [
          // Hero photo stays put while the white sheet scrolls over it.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: _heroHeight,
            child: _Hero(trip: trip),
          ),
          ListView(
            padding: const EdgeInsets.only(bottom: 130),
            children: [
              const SizedBox(height: _sheetOffset),
              Container(
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                padding: const EdgeInsets.fromLTRB(20, 26, 20, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FadeSlideIn(
                      child: Text(
                        'Good morning',
                        style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
                      ),
                    ),
                    const SizedBox(height: 4),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 40),
                      child: Text(
                        '${DummyData.profile.firstName}, today is a relaxed day',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(height: 18),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 80),
                      child: Row(
                        children: [
                          Expanded(
                            child: SummaryCard(
                              icon: Icons.local_activity_outlined,
                              label: 'Activities',
                              value: '${today.activityCount} planned',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: SummaryCard(
                              icon: Icons.restaurant_outlined,
                              label: 'Restaurant',
                              value: '$restaurantsToday reservation${restaurantsToday == 1 ? '' : 's'}',
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: SummaryCard(
                              icon: Icons.schedule_rounded,
                              label: 'Free time',
                              value: DummyData.freeTimeToday,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 120),
                      child: SectionHeader(
                        title: "Today's itinerary",
                        actionLabel: 'View plan',
                        onAction: () => _openItinerary(context),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 160),
                      child: Container(
                        decoration: AppDecorations.card(radius: 24),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        child: Column(
                          children: [
                            for (var i = 0; i < today.activities.length; i++) ...[
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: ActivityCard(
                                  activity: today.activities[i],
                                  onTap: () => _openItinerary(context),
                                ),
                              ),
                              if (i < today.activities.length - 1)
                                const Divider(height: 1, color: AppColors.border),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 200),
                      child: const SectionHeader(
                        title: 'Up next',
                        subtitle: 'Breakfast and your next stops',
                      ),
                    ),
                    const SizedBox(height: 12),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 240),
                      child: SizedBox(
                        height: 190,
                        child: Row(
                          children: [
                            Expanded(
                              child: DestinationCard(
                                width: null,
                                height: 190,
                                title: today.activities.first.title,
                                subtitle: '${today.activities.first.startTime} · ${today.activities.first.location}',
                                imageUrl: today.activities.first.imageUrl,
                                onTap: () => _openItinerary(context),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DestinationCard(
                                width: null,
                                height: 190,
                                title: upNext.isNotEmpty ? upNext.first.title : 'Free time',
                                subtitle: upNext.isNotEmpty
                                    ? '${upNext.first.startTime} · ${upNext.first.location}'
                                    : 'Explore at your pace',
                                imageUrl: upNext.isNotEmpty ? upNext.first.imageUrl : DummyImages.cafe,
                                onTap: () => _openItinerary(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Top bar sits above the scrolling sheet.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Trip Mind AI',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'AI travel planner',
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    PressableScale(
                      onTap: () => _showNotifications(context),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: AppColors.shadow, blurRadius: 12, offset: Offset(0, 4)),
                          ],
                        ),
                        child: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        AppNetworkImage(url: trip.coverImageUrl, height: 420),
        // Solid scrim so the white title stays legible over bright photos.
        Container(color: Colors.black.withValues(alpha: 0.26)),
        Positioned(
          left: 24,
          right: 24,
          top: 190,
          child: FadeSlideIn(
            duration: const Duration(milliseconds: 600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trip.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 44,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -1,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  trip.destinationLine,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
                const SizedBox(height: 2),
                Text(
                  trip.dateRange,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const _AvatarStack(initials: ['HK', 'AY', 'MS']),
                    const SizedBox(width: 10),
                    Text(
                      '${trip.travelers} members',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AvatarStack extends StatelessWidget {
  const _AvatarStack({required this.initials});

  final List<String> initials;

  @override
  Widget build(BuildContext context) {
    const double size = 28;
    const double step = 18;
    final width = size + step * (initials.length - 1);

    return SizedBox(
      width: width,
      height: size,
      child: Stack(
        children: [
          for (var i = 0; i < initials.length; i++)
            Positioned(
              left: step * i,
              child: Container(
                width: size,
                height: size,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.accentSoft,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Text(
                  initials[i],
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.accent,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
