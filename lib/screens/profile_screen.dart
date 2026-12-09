import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_decorations.dart';
import '../widgets/app_message.dart';
import '../widgets/app_network_image.dart';
import '../widgets/destination_card.dart';
import '../widgets/fade_in.dart';
import '../widgets/pressable_scale.dart';
import '../widgets/preference_chip.dart';
import '../widgets/section_header.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final Set<String> _preferences = {...DummyData.initialProfilePreferences};

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Log out?'),
          content:
              const Text('You will need to sign in again to sync your trips.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Log out',
                  style: TextStyle(color: AppColors.accent)),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      showAppMessage(context, 'Signed out (demo only)');
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = DummyData.profile;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          children: [
            FadeSlideIn(
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Profile',
                      style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.6),
                    ),
                  ),
                  OutlinedPill(
                    label: 'Edit',
                    onTap: () => showAppMessage(context,
                        'Profile editing is not available in this demo'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // Avatar and identity
            FadeSlideIn(
              delay: const Duration(milliseconds: 60),
              child: Column(
                children: [
                  Container(
                    width: 104,
                    height: 104,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      shape: BoxShape.circle,
                      boxShadow: const [
                        BoxShadow(
                            color: AppColors.shadow,
                            blurRadius: 18,
                            offset: Offset(0, 6)),
                      ],
                    ),
                    child: ClipOval(
                      child: AppNetworkImage(
                        url: profile.avatarUrl,
                        width: 96,
                        height: 96,
                        fallbackIcon: Icons.person_rounded,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    profile.name,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    profile.email,
                    style: const TextStyle(
                        fontSize: 14, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Personal information
            const FadeSlideIn(
              delay: Duration(milliseconds: 100),
              child: SectionHeader(title: 'Personal information'),
            ),
            const SizedBox(height: 12),
            FadeSlideIn(
              delay: const Duration(milliseconds: 120),
              child: _Group(
                children: [
                  _RowTile(
                      icon: Icons.badge_outlined,
                      label: 'Full name',
                      value: profile.name),
                  _RowTile(
                      icon: Icons.mail_outline_rounded,
                      label: 'Email',
                      value: profile.email),
                  _RowTile(
                      icon: Icons.phone_outlined,
                      label: 'Phone',
                      value: profile.phone),
                  _RowTile(
                      icon: Icons.cake_outlined,
                      label: 'Date of birth',
                      value: profile.dateOfBirth),
                  _RowTile(
                      icon: Icons.flight_outlined,
                      label: 'Passport',
                      value: profile.passportCountry),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Travel preferences
            const FadeSlideIn(
              delay: Duration(milliseconds: 160),
              child: SectionHeader(
                title: 'Travel preferences',
                subtitle: 'Used to tailor your AI itineraries',
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideIn(
              delay: const Duration(milliseconds: 180),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final preference in DummyData.preferences)
                    PreferenceChip(
                      label: preference.label,
                      icon: preference.icon,
                      selected: _preferences.contains(preference.label),
                      onTap: () => setState(() {
                        if (!_preferences.remove(preference.label)) {
                          _preferences.add(preference.label);
                        }
                      }),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Saved destinations
            FadeSlideIn(
              delay: const Duration(milliseconds: 200),
              child: SectionHeader(
                title: 'Saved destinations',
                actionLabel: 'See all',
                onAction: () => showAppMessage(
                    context, 'Showing all saved destinations (demo)'),
              ),
            ),
            const SizedBox(height: 12),
            FadeSlideIn(
              delay: const Duration(milliseconds: 220),
              child: SizedBox(
                height: 190,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: DummyData.savedDestinations.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final place = DummyData.savedDestinations[index];
                    return DestinationCard(
                      width: 150,
                      height: 190,
                      title: place.name,
                      subtitle: place.subtitle,
                      imageUrl: place.imageUrl,
                      onTap: () => showAppMessage(
                          context, '${place.name} added to a new trip (demo)'),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 28),

            // Settings
            const FadeSlideIn(
              delay: Duration(milliseconds: 240),
              child: SectionHeader(title: 'Settings'),
            ),
            const SizedBox(height: 12),
            FadeSlideIn(
              delay: const Duration(milliseconds: 260),
              child: _Group(
                children: [
                  _RowTile(
                    icon: Icons.notifications_none_rounded,
                    label: 'Notifications',
                    onTap: () =>
                        showAppMessage(context, 'Notification settings (demo)'),
                  ),
                  _RowTile(
                    icon: Icons.language_rounded,
                    label: 'Language',
                    value: 'English',
                    onTap: () =>
                        showAppMessage(context, 'Language settings (demo)'),
                  ),
                  _RowTile(
                    icon: Icons.payments_outlined,
                    label: 'Currency',
                    value: 'USD (\$)',
                    onTap: () =>
                        showAppMessage(context, 'Currency settings (demo)'),
                  ),
                  _RowTile(
                    icon: Icons.lock_outline_rounded,
                    label: 'Privacy & security',
                    onTap: () =>
                        showAppMessage(context, 'Privacy settings (demo)'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // Help & support
            const FadeSlideIn(
              delay: Duration(milliseconds: 300),
              child: SectionHeader(title: 'Help & support'),
            ),
            const SizedBox(height: 12),
            FadeSlideIn(
              delay: const Duration(milliseconds: 320),
              child: _Group(
                children: [
                  _RowTile(
                    icon: Icons.help_outline_rounded,
                    label: 'Help center',
                    onTap: () =>
                        showAppMessage(context, 'Opening help center (demo)'),
                  ),
                  _RowTile(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: 'Contact support',
                    onTap: () => showAppMessage(context, 'Support chat (demo)'),
                  ),
                  _RowTile(
                      icon: Icons.info_outline_rounded,
                      label: 'About',
                      value: 'v2.0.0'),
                ],
              ),
            ),
            const SizedBox(height: 28),

            FadeSlideIn(
              delay: const Duration(milliseconds: 360),
              child: PressableScale(
                onTap: _confirmLogout,
                child: Container(
                  height: 54,
                  alignment: Alignment.center,
                  decoration: AppDecorations.card(radius: 27),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout_rounded,
                          size: 18, color: AppColors.accent),
                      SizedBox(width: 8),
                      Text(
                        'Log out',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontSize: 16,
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

class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      rows.add(children[i]);
      if (i < children.length - 1) {
        rows.add(const Divider(height: 1, indent: 52, color: AppColors.border));
      }
    }

    return Container(
      decoration: AppDecorations.card(radius: 22),
      child: Column(children: rows),
    );
  }
}

class _RowTile extends StatelessWidget {
  const _RowTile({
    required this.icon,
    required this.label,
    this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      pressedScale: 0.99,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppColors.textPrimary),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
            ),
            if (value != null)
              Flexible(
                child: Text(
                  value!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                      fontSize: 14, color: AppColors.textSecondary),
                ),
              ),
            if (onTap != null) ...[
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right_rounded,
                  size: 18, color: AppColors.textSecondary),
            ],
          ],
        ),
      ),
    );
  }
}
