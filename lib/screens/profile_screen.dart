import 'package:flutter/material.dart';
import 'package:fit_track/theme/app_theme.dart';
import 'package:fit_track/widgets/kinetic_widgets.dart';

class ProfileScreen extends StatefulWidget {
  final ValueChanged<int> onNavigateTab;

  const ProfileScreen({super.key, required this.onNavigateTab});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;

  void _showInfoSheet(String title, String message) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardTier1,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.headlineMd),
            const SizedBox(height: 8),
            Text(message, style: AppTextStyles.bodyMd),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(ctx).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.kineticLime,
                  foregroundColor: AppColors.onPrimary,
                  shape: const StadiumBorder(),
                ),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                children: [
                  _buildProfileHeader(),
                  const SizedBox(height: 16),
                  _buildBodyStatsCard(),
                  const SizedBox(height: 20),
                  _buildActiveObjectivesSection(),
                  const SizedBox(height: 20),
                  _buildHallOfPrsSection(),
                  const SizedBox(height: 20),
                  _buildHardwareAndPreferencesSection(),
                  const SizedBox(height: 18),
                  _buildLogoutSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return FitTrackTopBar(
      title: 'FitTrack',
      onAvatarTap: () {},
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.kineticLime, width: 2.5),
              ),
              child: const ImagePlaceholder(
                width: 88,
                height: 88,
                borderRadius: BorderRadius.all(Radius.circular(999)),
                icon: Icons.person_rounded,
                showGradientOverlay: false,
              ),
            ),
            Positioned(
              right: 2,
              bottom: 2,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: AppColors.cardTier1,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.kineticLime, width: 1.5),
                ),
                child: const Icon(
                  Icons.verified_rounded,
                  size: 14,
                  color: AppColors.kineticLime,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const StatusPill(
          label: 'PRO ATHLETE • LEVEL 4',
          showDot: true,
          isActive: true,
        ),
        const SizedBox(height: 10),
        Text('Bashir', style: AppTextStyles.headlineLg),
        const SizedBox(height: 2),
        Text(
          'Strength & Hypertrophy Focus',
          style: AppTextStyles.bodySm,
        ),
      ],
    );
  }

  Widget _buildBodyStatsCard() {
    return KineticCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      borderRadius: 18,
      child: Row(
        children: [
          Expanded(
            child: _buildBodyStatCell('CURRENT', '79.5', 'kg'),
          ),
          Container(width: 1, height: 34, color: AppColors.borderSubtle),
          Expanded(
            child: _buildBodyStatCell(
              'TARGET',
              '82.0',
              'kg',
              valueColor: AppColors.kineticLime,
            ),
          ),
          Container(width: 1, height: 34, color: AppColors.borderSubtle),
          Expanded(
            child: _buildBodyStatCell('CAL. TARGET', '2,600', 'kcal'),
          ),
        ],
      ),
    );
  }

  Widget _buildBodyStatCell(
    String label,
    String value,
    String unit, {
    Color valueColor = AppColors.textWhite,
  }) {
    return Column(
      children: [
        Text(label, style: AppTextStyles.labelCaps.copyWith(fontSize: 9.5)),
        const SizedBox(height: 6),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: value,
                style: AppTextStyles.headlineSm.copyWith(
                  color: valueColor,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const TextSpan(text: ' '),
              TextSpan(text: unit, style: AppTextStyles.metricUnit),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActiveObjectivesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'ACTIVE OBJECTIVES',
              style: AppTextStyles.labelCaps.copyWith(fontSize: 10.5),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () => _showInfoSheet(
                'Edit Goals',
                'Weekly consistency: 5 workouts/week.\nTarget body weight: 82.0 kg.\nDaily calorie target: 2,600 kcal.',
              ),
              child: Text(
                'Edit Goals',
                style: AppTextStyles.labelBold.copyWith(
                  color: AppColors.kineticLime,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        KineticCard(
          padding: const EdgeInsets.all(14),
          borderRadius: 18,
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: AppColors.limeTint,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.fitness_center_rounded,
                      size: 16,
                      color: AppColors.kineticLime,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Weekly Consistency',
                          style: AppTextStyles.bodyMd.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '5 Workouts / week cadence',
                          style: AppTextStyles.bodySm,
                        ),
                      ],
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '4',
                          style: AppTextStyles.headlineSm.copyWith(
                            color: AppColors.kineticLime,
                          ),
                        ),
                        TextSpan(text: ' / 5', style: AppTextStyles.bodySm),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: List.generate(5, (i) {
                  return Expanded(
                    child: Container(
                      height: 5,
                      margin: EdgeInsets.only(right: i < 4 ? 5 : 0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        color: i < 4
                            ? AppColors.kineticLime
                            : Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    '⚡ 80% on track',
                    style: AppTextStyles.bodySm.copyWith(
                      color: AppColors.kineticLime,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '1 session left • 2 days remaining',
                    style: AppTextStyles.bodySm,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        KineticCard(
          padding: const EdgeInsets.all(14),
          borderRadius: 18,
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: const BoxDecoration(
                      color: AppColors.cardTier2,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.trending_up_rounded,
                      size: 16,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hypertrophy & Lean Gain',
                          style: AppTextStyles.bodyMd.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '+2.5 kg to target bulk threshold',
                          style: AppTextStyles.bodySm,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '+0.4\nkg',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.labelBold.copyWith(
                            color: AppColors.textWhite,
                            fontSize: 10.5,
                          ),
                        ),
                        Text(
                          'this wk',
                          style: AppTextStyles.bodySm.copyWith(fontSize: 9),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: 0.58,
                  minHeight: 5,
                  backgroundColor: Colors.white.withValues(alpha: 0.08),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.kineticLime,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Base: 76.0 kg', style: AppTextStyles.bodySm),
                  Text(
                    'Current: 79.5 kg',
                    style: AppTextStyles.bodySm.copyWith(
                      color: AppColors.textWhite,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Goal: 82.0 kg',
                    style: AppTextStyles.bodySm.copyWith(
                      color: AppColors.kineticLime,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHallOfPrsSection() {
    const records = [
      ('NEW PR!', 'Barbell Deadlift', '185', 'kg', '2 weeks ago', true),
      ('STANDARD', 'Bench Press', '120', 'kg', '1RM Verified', false),
      ('PACE', '5K Outdoor Run', '22:45', 'min', '4:33 min/km avg', false),
      ('ACTIVE', 'Longest Streak', '21', 'days', 'Personal Best', true),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.emoji_events_outlined,
              size: 16,
              color: AppColors.kineticLime,
            ),
            const SizedBox(width: 6),
            Text(
              'HALL OF PRS & MILESTONES',
              style: AppTextStyles.labelCaps.copyWith(fontSize: 10.5),
            ),
            const Spacer(),
            Text('All-Time', style: AppTextStyles.bodySm),
          ],
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: records.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.32,
          ),
          itemBuilder: (_, index) {
            final (badge, title, value, unit, sub, highlight) = records[index];
            return KineticCard(
              padding: const EdgeInsets.all(12),
              borderRadius: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      StatusPill(label: badge, isActive: highlight),
                      Icon(
                        Icons.workspace_premium_outlined,
                        size: 15,
                        color: highlight
                            ? AppColors.kineticLime
                            : AppColors.textMuted,
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(title, style: AppTextStyles.bodySm),
                  const SizedBox(height: 2),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: value,
                          style: AppTextStyles.headlineMd.copyWith(
                            color: index == 3
                                ? AppColors.kineticLime
                                : AppColors.textWhite,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        const TextSpan(text: ' '),
                        TextSpan(text: unit, style: AppTextStyles.metricUnit),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sub,
                    style: AppTextStyles.bodySm.copyWith(fontSize: 10.5),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildHardwareAndPreferencesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'HARDWARE & PREFERENCES',
          style: AppTextStyles.labelCaps.copyWith(fontSize: 10.5),
        ),
        const SizedBox(height: 10),
        KineticCard(
          padding: const EdgeInsets.symmetric(vertical: 4),
          borderRadius: 20,
          child: Column(
            children: [
              _buildPrefRow(
                icon: Icons.watch_rounded,
                title: 'Connected Devices',
                subtitle: 'Apple Watch Ultra, Whoop 4.0',
                trailing: const StatusPill(
                  label: 'CONNECTED',
                  showDot: true,
                  isActive: true,
                ),
                onTap: () => _showInfoSheet(
                  'Connected Devices',
                  'Apple Watch Ultra (Battery 88%)\nWhoop 4.0 (Live HR Sync Active)',
                ),
              ),
              const Divider(height: 1, color: AppColors.borderFaint),
              _buildPrefRow(
                icon: Icons.notifications_none_rounded,
                title: 'Notification Settings',
                subtitle: 'Workout reminders, trophy alerts',
                trailing: Switch(
                  value: _notificationsEnabled,
                  onChanged: (v) => setState(() => _notificationsEnabled = v),
                  activeThumbColor: AppColors.onPrimary,
                  activeTrackColor: AppColors.kineticLime,
                ),
              ),
              const Divider(height: 1, color: AppColors.borderFaint),
              _buildPrefRow(
                icon: Icons.tune_rounded,
                title: 'Workout Preferences',
                subtitle: 'Rest timer (90s), Audio cues, Metric (kg/km)',
                onTap: () => _showInfoSheet(
                  'Workout Preferences',
                  'Default Rest Timer: 90s\nAudio Form Cues: Enabled\nUnits: Metric (kg / km)',
                ),
              ),
              const Divider(height: 1, color: AppColors.borderFaint),
              _buildPrefRow(
                icon: Icons.lock_outline_rounded,
                title: 'Account & Security',
                subtitle: 'Cloud sync, biometrics & passkeys',
                onTap: () => _showInfoSheet(
                  'Account & Security',
                  'Cloud telemetry sync is active and encrypted.',
                ),
              ),
              const Divider(height: 1, color: AppColors.borderFaint),
              _buildPrefRow(
                icon: Icons.help_outline_rounded,
                title: 'Help & Support',
                subtitle: 'Training guides, telemetry FAQ & support',
                onTap: () => _showInfoSheet(
                  'Help & Support',
                  'FitTrack Core v4.12.0 — All telemetry systems nominal.',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPrefRow({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 17, color: AppColors.kineticLime),
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(subtitle, style: AppTextStyles.bodySm),
      trailing: trailing ??
          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
    );
  }

  Widget _buildLogoutSection() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Signed out preview — returning to Home.'),
                  backgroundColor: AppColors.cardTier2,
                ),
              );
              widget.onNavigateTab(0);
            },
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColors.dangerTint,
              foregroundColor: AppColors.danger,
              side: const BorderSide(color: AppColors.dangerBorder),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: const StadiumBorder(),
            ),
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: Text(
              "Log Out of Bashir's Account",
              style: AppTextStyles.labelBold.copyWith(color: AppColors.danger),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'FitTrack Core v4.12.0 (Build 8904)',
          style: AppTextStyles.bodySm.copyWith(fontSize: 11),
        ),
      ],
    );
  }
}
