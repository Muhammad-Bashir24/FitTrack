import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fit_track/models/workout_models.dart';
import 'package:fit_track/screens/active_session_screen.dart';
import 'package:fit_track/screens/workout_detail_screen.dart';
import 'package:fit_track/theme/app_theme.dart';
import 'package:fit_track/widgets/kinetic_widgets.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({super.key, required this.onNavigateTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isBookmarked = false;

  void _openWorkoutDetail(Workout workout) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => WorkoutDetailScreen(workout: workout),
      ),
    );
  }

  void _startSession(Workout workout) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ActiveSessionScreen(workout: workout),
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
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: [
                  _buildGreetingHeader(),
                  const SizedBox(height: 16),
                  _buildDailyCompletionCard(),
                  const SizedBox(height: 12),
                  _buildMetricsRow(),
                  const SizedBox(height: 14),
                  _buildWeeklyActivityCard(),
                  const SizedBox(height: 14),
                  _buildNextSessionCard(),
                  const SizedBox(height: 14),
                  _buildWeeklyGoalCard(),
                  const SizedBox(height: 14),
                  _buildRecoveryStrip(),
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
      onAvatarTap: () => widget.onNavigateTab(3),
    );
  }

  Widget _buildGreetingHeader() {
    return Row(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            GestureDetector(
              onTap: () => widget.onNavigateTab(3),
              child: const ImagePlaceholder(
                width: 46,
                height: 46,
                borderRadius: BorderRadius.all(Radius.circular(999)),
                icon: Icons.person_rounded,
                showGradientOverlay: false,
              ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: AppColors.kineticLime,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning, Bashir 👋',
                style: AppTextStyles.headlineSm.copyWith(fontSize: 17),
              ),
              const SizedBox(height: 2),
              Text(
                "Ready to crush today's goals?",
                style: AppTextStyles.bodySm,
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Recovery 94% — Optimal readiness for training.'),
                backgroundColor: AppColors.cardTier2,
              ),
            );
          },
          borderRadius: BorderRadius.circular(999),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.cardTier1,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(
                  Icons.notifications_none_rounded,
                  size: 20,
                  color: AppColors.textPrimary,
                ),
                Positioned(
                  top: 9,
                  right: 10,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppColors.kineticLime,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDailyCompletionCard() {
    return KineticCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          SizedBox(
            width: 104,
            height: 104,
            child: CustomPaint(
              painter: _ConcentricRingsPainter(
                outerProgress: 0.78,
                middleProgress: 0.72,
                innerProgress: 0.75,
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '78%',
                      style: AppTextStyles.headlineSm.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'TARGET',
                      style: AppTextStyles.labelCaps.copyWith(fontSize: 8.5),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'DAILY\nCOMPLETION',
                        style: AppTextStyles.labelCaps.copyWith(
                          color: AppColors.textPrimary,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    const StatusPill(
                      label: 'OPTIMAL',
                      isActive: true,
                      showDot: true,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _buildLegendItem(
                  dotColor: AppColors.kineticLime,
                  label: 'Energy Burn',
                  value: '450 / 550 kcal',
                ),
                const SizedBox(height: 6),
                _buildLegendItem(
                  dotColor: AppColors.textMuted,
                  label: 'Active Move',
                  value: '7.2k / 10k steps',
                ),
                const SizedBox(height: 6),
                _buildLegendItem(
                  dotColor: AppColors.kineticLime,
                  label: 'Heart Cond...',
                  value: '45 / 60 min',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem({
    required Color dotColor,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodySm.copyWith(fontSize: 11),
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodySm.copyWith(
            color: AppColors.textWhite,
            fontWeight: FontWeight.w600,
            fontSize: 11,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }

  Widget _buildMetricsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildMiniMetricCard(
            icon: Icons.local_fire_department_rounded,
            trailing: SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                value: 0.78,
                strokeWidth: 2.2,
                backgroundColor: Colors.white.withValues(alpha: 0.1),
                valueColor:
                    const AlwaysStoppedAnimation<Color>(AppColors.kineticLime),
              ),
            ),
            title: 'CALORIES',
            value: '450',
            unit: 'kcal',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildMiniMetricCard(
            icon: Icons.directions_walk_rounded,
            trailing: Text(
              '+12%',
              style: AppTextStyles.labelBold.copyWith(
                fontSize: 11,
                color: AppColors.kineticLime,
              ),
            ),
            title: 'STEPS',
            value: '7,250',
            unit: 'steps',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildMiniMetricCard(
            icon: Icons.timer_outlined,
            trailing: const Icon(
              Icons.trending_up_rounded,
              size: 16,
              color: AppColors.textMuted,
            ),
            title: 'ACTIVE TIME',
            value: '45',
            unit: 'min',
          ),
        ),
      ],
    );
  }

  Widget _buildMiniMetricCard({
    required IconData icon,
    required Widget trailing,
    required String title,
    required String value,
    required String unit,
  }) {
    return KineticCard(
      padding: const EdgeInsets.all(12),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: AppColors.limeTint,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 14, color: AppColors.kineticLime),
              ),
              trailing,
            ],
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: AppTextStyles.labelCaps.copyWith(fontSize: 9.5),
          ),
          const SizedBox(height: 4),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: value,
                  style: AppTextStyles.headlineSm.copyWith(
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
      ),
    );
  }

  Widget _buildWeeklyActivityCard() {
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    const heights = [0.72, 0.72, 0.62, 0.72, 0.92, 0.30, 0.22];

    return KineticCard(
      onTap: () => widget.onNavigateTab(2),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Weekly Activity', style: AppTextStyles.headlineSm),
                    const SizedBox(height: 2),
                    Text('Avg 520 kcal/day', style: AppTextStyles.bodySm),
                  ],
                ),
              ),
              const StatusPill(
                label: 'TOP 5% PACE',
                icon: Icons.bolt_rounded,
                isActive: true,
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 120,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(days.length, (i) {
                final isToday = i == 4;
                final isActive = i <= 4;
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (isToday)
                        Container(
                          margin: const EdgeInsets.only(bottom: 4),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.kineticLime,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'TODAY',
                            style: AppTextStyles.labelCaps.copyWith(
                              fontSize: 8,
                              color: AppColors.onPrimary,
                            ),
                          ),
                        ),
                      Container(
                        width: 24,
                        height: 82 * heights[i],
                        decoration: BoxDecoration(
                          color: isActive
                              ? AppColors.kineticLime
                              : AppColors.cardTier2,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        days[i],
                        style: AppTextStyles.labelCaps.copyWith(
                          fontSize: 10,
                          color: isToday
                              ? AppColors.kineticLime
                              : AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextSessionCard() {
    const workout = FitTrackMockData.recommendedHomeWorkout;
    return KineticCard(
      onTap: () => _openWorkoutDetail(workout),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: AppColors.kineticLime,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'NEXT RECOMMENDED SESSION',
                style: AppTextStyles.labelCaps.copyWith(
                  color: AppColors.kineticLime,
                  fontSize: 10,
                ),
              ),
              const Spacer(),
              Text(
                workout.telemetryBadge,
                style: AppTextStyles.labelCaps.copyWith(fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              ImagePlaceholder(
                width: 86,
                height: 86,
                borderRadius: BorderRadius.circular(14),
                icon: Icons.fitness_center_rounded,
                label: workout.imageLabel,
                overlayChild: Align(
                  alignment: Alignment.bottomLeft,
                  child: Container(
                    margin: const EdgeInsets.all(6),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.background.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.limeBorder),
                    ),
                    child: Text(
                      workout.difficulty.toUpperCase(),
                      style: AppTextStyles.labelCaps.copyWith(
                        fontSize: 8,
                        color: AppColors.kineticLime,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workout.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.headlineSm,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      workout.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySm,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.schedule_rounded,
                          size: 14,
                          color: AppColors.textMuted,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${workout.durationMinutes} min',
                          style: AppTextStyles.bodySm.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.local_fire_department_rounded,
                          size: 14,
                          color: AppColors.kineticLime,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${workout.calories} kcal',
                          style: AppTextStyles.bodySm.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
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
                child: ElevatedButton.icon(
                  onPressed: () => _startSession(workout),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.kineticLime,
                    foregroundColor: AppColors.onPrimary,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: const StadiumBorder(),
                  ),
                  icon: const Icon(Icons.play_arrow_rounded, size: 20),
                  label: Text('Start Now', style: AppTextStyles.labelBold),
                ),
              ),
              const SizedBox(width: 10),
              InkWell(
                onTap: () => setState(() => _isBookmarked = !_isBookmarked),
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.cardTier2,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _isBookmarked
                          ? AppColors.kineticLime
                          : AppColors.borderSubtle,
                    ),
                  ),
                  child: Icon(
                    _isBookmarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: _isBookmarked
                        ? AppColors.kineticLime
                        : AppColors.textPrimary,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyGoalCard() {
    return KineticCard(
      onTap: () => widget.onNavigateTab(2),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.limeTint,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_outlined,
                  size: 18,
                  color: AppColors.kineticLime,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Weekly Goal',
                      style: AppTextStyles.bodyMd.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '4 of 5 Workouts completed',
                      style: AppTextStyles.bodySm,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '80%',
                    style: AppTextStyles.headlineSm.copyWith(
                      color: AppColors.kineticLime,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '1 LEFT',
                    style: AppTextStyles.labelCaps.copyWith(fontSize: 9.5),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: 0.8,
              minHeight: 5,
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppColors.kineticLime),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: List.generate(5, (i) {
              return Expanded(
                child: Container(
                  height: 5,
                  margin: EdgeInsets.only(right: i < 4 ? 6 : 0),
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
        ],
      ),
    );
  }

  Widget _buildRecoveryStrip() {
    return KineticCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      borderRadius: 16,
      child: Row(
        children: [
          const Icon(Icons.favorite_rounded, color: AppColors.danger, size: 16),
          const SizedBox(width: 8),
          Text(
            'RESTING HR: ',
            style: AppTextStyles.labelCaps.copyWith(fontSize: 10),
          ),
          Text(
            '54 BPM',
            style: AppTextStyles.labelBold.copyWith(
              color: AppColors.textWhite,
              fontSize: 11,
            ),
          ),
          const Spacer(),
          Text(
            'RECOVERY: ',
            style: AppTextStyles.labelCaps.copyWith(fontSize: 10),
          ),
          Text(
            '94% Superb',
            style: AppTextStyles.labelBold.copyWith(
              color: AppColors.kineticLime,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _ConcentricRingsPainter extends CustomPainter {
  final double outerProgress;
  final double middleProgress;
  final double innerProgress;

  _ConcentricRingsPainter({
    required this.outerProgress,
    required this.middleProgress,
    required this.innerProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const startAngle = -math.pi / 2;

    void drawRing(double radius, double strokeWidth, double progress, Color fg) {
      final bgPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.08)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;
      canvas.drawCircle(center, radius, bgPaint);

      final fgPaint = Paint()
        ..color = fg
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        2 * math.pi * progress,
        false,
        fgPaint,
      );
    }

    drawRing(size.width * 0.45, 7, outerProgress, AppColors.kineticLime);
    drawRing(size.width * 0.35, 6, middleProgress, AppColors.textPrimary);
    drawRing(size.width * 0.25, 5, innerProgress, AppColors.kineticLimeDim);
  }

  @override
  bool shouldRepaint(covariant _ConcentricRingsPainter oldDelegate) => false;
}
