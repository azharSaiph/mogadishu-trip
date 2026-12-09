import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../data/formatters.dart';
import '../theme/app_colors.dart';
import '../theme/app_decorations.dart';
import '../widgets/app_network_image.dart';
import '../widgets/fade_in.dart';
import '../widgets/fade_page_route.dart';
import '../widgets/floating_sparkle.dart';
import '../widgets/pressable_scale.dart';
import '../widgets/preference_chip.dart';
import 'itinerary_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const List<(String, IconData)> _steps = [
    ('Destination', Icons.place_outlined),
    ('Dates', Icons.calendar_today_outlined),
    ('Travelers', Icons.people_outline_rounded),
    ('Preferences', Icons.tune_rounded),
    ('Review', Icons.check_rounded),
  ];

  static const List<String> _suggestions = [
    'Tokyo, Japan',
    'Kyoto, Japan',
    'Osaka, Japan',
    'Hakone, Japan',
    'Nara, Japan',
  ];

  final TextEditingController _destinationController =
      TextEditingController(text: 'Tokyo, Japan');

  int _step = 0;
  DateTimeRange _range = DateTimeRange(
    start: DateTime(2026, 10, 10),
    end: DateTime(2026, 10, 17),
  );
  int _travelers = 4;
  final Set<String> _selectedPreferences = {'Food', 'Culture', 'Photography'};
  bool _creating = false;

  @override
  void dispose() {
    _destinationController.dispose();
    super.dispose();
  }

  Future<void> _pickDates() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2026),
      lastDate: DateTime(2027, 12, 31),
      initialDateRange: _range,
    );
    if (picked != null && mounted) {
      setState(() {
        _range = picked;
        _step = 1;
      });
    }
  }

  Future<void> _createTrip() async {
    if (_creating) return;
    setState(() => _creating = true);

    // Simulated AI work. No network calls are made.
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;

    setState(() => _creating = false);
    Navigator.of(context).push(
      FadePageRoute<void>(builder: (_) => const ItineraryScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasDestination = _destinationController.text.trim().isNotEmpty;
    final nights = _range.duration.inDays;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          children: [
            FadeSlideIn(
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: AppDecorations.card(radius: 22),
                    child: const FloatingSparkle(size: 20, color: AppColors.accent),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AI Trip Planner',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        'Let AI create your perfect trip',
                        style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FadeSlideIn(
              delay: const Duration(milliseconds: 60),
              child: _ProgressSteps(
                steps: _steps,
                current: _step,
                onStepTap: (i) => setState(() => _step = i),
              ),
            ),
            const SizedBox(height: 28),
            FadeSlideIn(
              delay: const Duration(milliseconds: 100),
              child: const Text(
                'Where do you want to go?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideIn(
              delay: const Duration(milliseconds: 120),
              child: Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: AppDecorations.card(radius: 18),
                child: Row(
                  children: [
                    const Icon(Icons.search_rounded, color: AppColors.textSecondary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _destinationController,
                        onChanged: (_) => setState(() {}),
                        style: const TextStyle(fontSize: 16),
                        decoration: const InputDecoration.collapsed(
                          hintText: 'Search destinations',
                        ),
                      ),
                    ),
                    if (hasDestination)
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          _destinationController.clear();
                          setState(() {});
                        },
                        child: const Icon(Icons.close_rounded, color: AppColors.textSecondary),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            FadeSlideIn(
              delay: const Duration(milliseconds: 140),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final suggestion in _suggestions)
                    PressableScale(
                      onTap: () {
                        _destinationController.text = suggestion;
                        setState(() => _step = 0);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _destinationController.text == suggestion
                              ? AppColors.ink
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          suggestion.split(',').first,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: _destinationController.text == suggestion
                                ? Colors.white
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            FadeSlideIn(
              delay: const Duration(milliseconds: 160),
              child: const _PromoCard(),
            ),
            const SizedBox(height: 28),
            FadeSlideIn(
              delay: const Duration(milliseconds: 200),
              child: Row(
                children: [
                  Expanded(
                    child: _DateTile(
                      label: 'Departure',
                      value: formatMonthDay(_range.start),
                      onTap: _pickDates,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _DateTile(
                      label: 'Return',
                      value: formatMonthDay(_range.end),
                      detail: '$nights nights',
                      onTap: _pickDates,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideIn(
              delay: const Duration(milliseconds: 240),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: AppDecorations.card(radius: 18),
                child: Row(
                  children: [
                    const Icon(Icons.people_outline_rounded, size: 20),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Travelers',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                      ),
                    ),
                    _StepperButton(
                      icon: Icons.remove_rounded,
                      enabled: _travelers > 1,
                      onTap: () => setState(() => _travelers--),
                    ),
                    SizedBox(
                      width: 36,
                      child: Text(
                        '$_travelers',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                    _StepperButton(
                      icon: Icons.add_rounded,
                      enabled: _travelers < 12,
                      onTap: () => setState(() => _travelers++),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
            FadeSlideIn(
              delay: const Duration(milliseconds: 280),
              child: const Text(
                'What kind of trip sounds like you?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideIn(
              delay: const Duration(milliseconds: 300),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final preference in DummyData.preferences)
                    PreferenceChip(
                      label: preference.label,
                      icon: preference.icon,
                      selected: _selectedPreferences.contains(preference.label),
                      onTap: () => setState(() {
                        if (!_selectedPreferences.remove(preference.label)) {
                          _selectedPreferences.add(preference.label);
                        }
                      }),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            FadeSlideIn(
              delay: const Duration(milliseconds: 340),
              child: PressableScale(
                onTap: _createTrip,
                child: Container(
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.ink,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: const [
                      BoxShadow(color: AppColors.shadow, blurRadius: 18, offset: Offset(0, 8)),
                    ],
                  ),
                  child: _creating
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FloatingSparkle(size: 18, color: Colors.white),
                            SizedBox(width: 8),
                            Text(
                              'Create My Trip',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressSteps extends StatelessWidget {
  const _ProgressSteps({
    required this.steps,
    required this.current,
    required this.onStepTap,
  });

  final List<(String, IconData)> steps;
  final int current;
  final ValueChanged<int> onStepTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < steps.length; i++) ...[
          _StepDot(
            label: steps[i].$1,
            icon: steps[i].$2,
            active: i <= current,
            onTap: () => onStepTap(i),
          ),
          if (i < steps.length - 1)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: 2,
                  color: i < current ? AppColors.ink : AppColors.border,
                ),
              ),
            ),
        ],
      ],
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({
    required this.label,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: SizedBox(
        width: 58,
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: active ? AppColors.ink : AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: active ? AppColors.ink : AppColors.border),
              ),
              child: Icon(icon, size: 16, color: active ? Colors.white : AppColors.textPrimary),
            ),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                  color: active ? AppColors.ink : AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PromoCard extends StatelessWidget {
  const _PromoCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: SizedBox(
        height: 210,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppNetworkImage(url: DummyImages.tokyoSkyline, height: 210),
            Container(color: Colors.black.withValues(alpha: 0.2)),
            const Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Great\nchoice!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w600,
                      height: 1.05,
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Let's plan an amazing trip just for you.",
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({
    required this.label,
    required this.value,
    required this.onTap,
    this.detail,
  });

  final String label;
  final String value;
  final String? detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: AppDecorations.card(radius: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),
            if (detail != null) ...[
              const SizedBox(height: 2),
              Text(
                detail!,
                style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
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
        opacity: enabled ? 1 : 0.35,
        duration: const Duration(milliseconds: 200),
        child: Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(icon, size: 18),
        ),
      ),
    );
  }
}
