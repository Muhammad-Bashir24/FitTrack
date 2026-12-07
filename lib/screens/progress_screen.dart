import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fit_track/theme/app_theme.dart';
import 'package:fit_track/widgets/kinetic_widgets.dart';

class ProgressScreen extends StatefulWidget {
  final ValueChanged<int> onNavigateTab;

  const ProgressScreen({super.key, required this.onNavigateTab});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  int _selectedPeriodIndex = 0; // 0: Weekly, 1: Monthly, 2: Yearly

  static const _periods = ['Weekly', 'Monthly', 'Yearly'];

  String get _attainmentPct =>
      _selectedPeriodIndex == 0 ? '84%' : (_selectedPeriodIndex == 1 ? '89%' : '92%');

  String get _burnedKcal =>
      _selectedPeriodIndex == 0 ? '3,420' : (_selectedPeriodIndex == 1 ? '14,280' : '168,400');

  String get _workoutsCount =>
      _selectedPeriodIndex == 0 ? '5' : (_selectedPeriodIndex == 1 ? '21' : '242');

  String get _activeTime =>
      _selectedPeriodIndex == 0 ? '4h 35m' : (_selectedPeriodIndex == 1 ? '19h 10m' : '228h');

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
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                children: [
                  _buildHeader(),
                  const SizedBox(height: 14),
                  _buildPeriodSelector(),
                  const SizedBox(height: 14),
                  _buildTargetAttainmentCard(),
                  const SizedBox(height: 12),
                  _buildBurnedAndWorkoutsRow(),
                  const SizedBox(height: 12),
                  _buildActiveTelemetryCard(),
                  const SizedBox(height: 14),
                  _buildDailyCalorieCurveCard(),
                  const SizedBox(height: 14),
                  _buildStreakMatrixCard(),
                  const SizedBox(height: 14),
                  _buildStepsHistoryCard(),
                  const SizedBox(height: 14),
                  _buildGoalCompletionCard(),
                  const SizedBox(height: 14),
                  _buildPacingBanner(),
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

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'PERFORMANCE TELEMETRY',
                style: AppTextStyles.labelCaps.copyWith(fontSize: 10),
              ),
              const SizedBox(height: 2),
              Text('Progress & Analytics', style: AppTextStyles.headlineLg),
            ],
          ),
        ),
        InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Telemetry summary exported.'),
                backgroundColor: AppColors.cardTier2,
              ),
            );
          },
          borderRadius: BorderRadius.circular(999),
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.cardTier1,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: const Icon(
              Icons.ios_share_rounded,
              size: 18,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        children: List.generate(_periods.length, (index) {
          final isSelected = _selectedPeriodIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedPeriodIndex = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.kineticLime : Colors.transparent,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  _periods[index],
                  textAlign: TextAlign.center,
                  style: AppTextStyles.labelBold.copyWith(
                    fontSize: 12,
                    color:
                        isSelected ? AppColors.onPrimary : AppColors.textMuted,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTargetAttainmentCard() {
    final progress = _selectedPeriodIndex == 0
        ? 0.84
        : (_selectedPeriodIndex == 1 ? 0.89 : 0.92);
    return KineticCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TARGET ATTAINMENT',
                  style: AppTextStyles.labelCaps.copyWith(fontSize: 10),
                ),
                const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(_attainmentPct, style: AppTextStyles.displayHero),
                    const SizedBox(width: 8),
                    Text(
                      '↗ +6%',
                      style: AppTextStyles.labelBold.copyWith(
                        color: AppColors.kineticLime,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Optimal recovery balance maintained',
                  style: AppTextStyles.bodySm,
                ),
              ],
            ),
          ),
          SizedBox(
            width: 68,
            height: 68,
            child: CustomPaint(
              painter: _RingPainter(progress: progress),
              child: Center(
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: AppColors.limeTint,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.track_changes_rounded,
                    size: 16,
                    color: AppColors.kineticLime,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBurnedAndWorkoutsRow() {
    return Row(
      children: [
        Expanded(
          child: KineticCard(
            padding: const EdgeInsets.all(14),
            borderRadius: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'BURNED',
                      style: AppTextStyles.labelCaps.copyWith(fontSize: 10),
                    ),
                    const StatusPill(label: '↑ 12%', isActive: true),
                  ],
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: _burnedKcal,
                        style: AppTextStyles.headlineLg.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const TextSpan(text: ' '),
                      TextSpan(text: 'kcal', style: AppTextStyles.metricUnit),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.kineticLime,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text('Ahead of pace', style: AppTextStyles.bodySm),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: KineticCard(
            padding: const EdgeInsets.all(14),
            borderRadius: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'WORKOUTS',
                      style: AppTextStyles.labelCaps.copyWith(fontSize: 10),
                    ),
                    const StatusPill(label: 'Goal: 5'),
                  ],
                ),
                const SizedBox(height: 10),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: _workoutsCount,
                        style: AppTextStyles.headlineLg.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const TextSpan(text: ' '),
                      TextSpan(
                        text: 'sessions',
                        style: AppTextStyles.metricUnit,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline_rounded,
                      size: 13,
                      color: AppColors.kineticLime,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '100% Target Met',
                      style: AppTextStyles.bodySm.copyWith(
                        color: AppColors.kineticLime,
                      ),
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

  Widget _buildActiveTelemetryCard() {
    return KineticCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      borderRadius: 18,
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.limeTint,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.timer_outlined,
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
                  'ACTIVE TELEMETRY TIME',
                  style: AppTextStyles.labelCaps.copyWith(fontSize: 9.5),
                ),
                const SizedBox(height: 2),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '$_activeTime ',
                        style: AppTextStyles.headlineSm,
                      ),
                      TextSpan(text: 'total', style: AppTextStyles.bodySm),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('HIIT / Zone 4', style: AppTextStyles.bodySm),
              Text(
                '1h 12m',
                style: AppTextStyles.labelBold.copyWith(
                  color: AppColors.kineticLime,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDailyCalorieCurveCard() {
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return KineticCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'EXPENDITURE BREAKDOWN',
                      style: AppTextStyles.labelCaps.copyWith(fontSize: 9.5),
                    ),
                    const SizedBox(height: 2),
                    Text('Daily Calorie Curve', style: AppTextStyles.headlineSm),
                  ],
                ),
              ),
              const StatusPill(
                label: 'ACTIVE WEEK',
                showDot: true,
                isActive: true,
              ),
            ],
          ),
          const SizedBox(height: 12),
          const StatusPill(
            label: 'Peak Day: Thursday • 680 kcal',
            icon: Icons.bolt_rounded,
            solidLime: true,
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 110,
            width: double.infinity,
            child: CustomPaint(
              painter: _CalorieCurvePainter(
                points: const [0.35, 0.52, 0.45, 0.88, 0.55, 0.82, 0.50],
                highlightIndex: 3,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(days.length, (i) {
              final isPeak = i == 3;
              return Text(
                days[i],
                style: AppTextStyles.labelCaps.copyWith(
                  fontSize: 10,
                  color: isPeak ? AppColors.kineticLime : AppColors.textMuted,
                ),
              );
            }),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _buildCurveFooterBox('AVG / DAY', '488 kcal'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildCurveFooterBox('LOWEST', '320 kcal'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildCurveFooterBox(
                  'EFFICIENCY',
                  '96%',
                  valueColor: AppColors.kineticLime,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCurveFooterBox(
    String label,
    String value, {
    Color valueColor = AppColors.textWhite,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderFaint),
      ),
      child: Column(
        children: [
          Text(label, style: AppTextStyles.labelCaps.copyWith(fontSize: 9)),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.labelBold.copyWith(
              color: valueColor,
              fontSize: 12,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreakMatrixCard() {
    // 28 days (4 weeks x 7 days): true = workout recorded
    const matrix = [
      true, true, false, true, true, true, false,
      true, false, true, true, true, false, true,
      true, true, true, true, true, true, true,
      true, true, true, true, true, false, false,
    ];

    return KineticCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.cardTier2,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.local_fire_department_rounded,
                  color: Color(0xFFFF7A2F),
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('14 Days', style: AppTextStyles.headlineSm),
                        const SizedBox(width: 8),
                        const StatusPill(label: 'STREAK', isActive: true),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Unstoppable discipline. Keep rolling!',
                      style: AppTextStyles.bodySm,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text(
                '4-WEEK ACTIVITY MATRIX',
                style: AppTextStyles.labelCaps.copyWith(fontSize: 9.5),
              ),
              const Spacer(),
              Text(
                '22 Active Days',
                style: AppTextStyles.bodySm.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: matrix.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
              childAspectRatio: 1.45,
            ),
            itemBuilder: (_, index) {
              final active = matrix[index];
              return Container(
                decoration: BoxDecoration(
                  color: active ? AppColors.kineticLime : AppColors.cardTier2,
                  borderRadius: BorderRadius.circular(6),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.cardTier2,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text('Rest day', style: AppTextStyles.bodySm),
              const Spacer(),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.kineticLime,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'Workout recorded',
                style: AppTextStyles.bodySm.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepsHistoryCard() {
    const stepDays = [
      ('Thursday', 10820, true),
      ('Wednesday', 9140, false),
      ('Friday', 8900, false),
      ('Tuesday', 8200, false),
      ('Monday', 7650, false),
    ];

    return KineticCard(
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
                    Text(
                      'LOCOMOTION DYNAMICS',
                      style: AppTextStyles.labelCaps.copyWith(fontSize: 9.5),
                    ),
                    const SizedBox(height: 2),
                    Text('Steps History', style: AppTextStyles.headlineSm),
                  ],
                ),
              ),
              const StatusPill(
                label: 'Target 8k',
                icon: Icons.directions_walk_rounded,
                isActive: true,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Daily Average', style: AppTextStyles.bodySm),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '8,450 ',
                          style: AppTextStyles.headlineMd.copyWith(
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        TextSpan(
                          text: 'steps/day',
                          style: AppTextStyles.metricUnit,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                '↗ +8.2%',
                style: AppTextStyles.labelBold.copyWith(
                  color: AppColors.kineticLime,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...stepDays.map((entry) {
            final (day, count, isHighlight) = entry;
            final ratio = (count / 11500).clamp(0.0, 1.0);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(day, style: AppTextStyles.bodySm),
                      const Spacer(),
                      Text(
                        '${count.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')} steps',
                        style: AppTextStyles.bodySm.copyWith(
                          color: isHighlight
                              ? AppColors.kineticLime
                              : AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: ratio,
                      minHeight: 5,
                      backgroundColor: Colors.white.withValues(alpha: 0.08),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        isHighlight
                            ? AppColors.kineticLime
                            : AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildGoalCompletionCard() {
    const goals = [
      ('Strength Training', '3 of 3 sessions completed', 1.0, '100%'),
      ('Cardio & HIIT', '2 of 3 sessions completed', 0.67, '67%'),
      ('Daily Step Target', '6 of 7 days locked', 0.92, '92%'),
    ];

    return KineticCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DISCIPLINE BREAKDOWN',
                      style: AppTextStyles.labelCaps.copyWith(fontSize: 9.5),
                    ),
                    const SizedBox(height: 2),
                    Text('Goal Completion', style: AppTextStyles.headlineSm),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => widget.onNavigateTab(3),
                child: Row(
                  children: [
                    Text(
                      'Adjust',
                      style: AppTextStyles.labelBold.copyWith(
                        color: AppColors.kineticLime,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.tune_rounded,
                      size: 14,
                      color: AppColors.kineticLime,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...goals.map((g) {
            final (title, subtitle, pct, pctLabel) = g;
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.borderFaint),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppColors.limeTint,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.fitness_center_rounded,
                          size: 14,
                          color: AppColors.kineticLime,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: AppTextStyles.bodyMd.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            Text(subtitle, style: AppTextStyles.bodySm),
                          ],
                        ),
                      ),
                      Text(
                        pctLabel,
                        style: AppTextStyles.headlineSm.copyWith(
                          color: pct >= 1.0
                              ? AppColors.kineticLime
                              : AppColors.textWhite,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: pct,
                      minHeight: 4,
                      backgroundColor: Colors.white.withValues(alpha: 0.08),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.kineticLime,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPacingBanner() {
    return KineticCard(
      color: AppColors.limeTint,
      borderColor: AppColors.limeBorder,
      padding: const EdgeInsets.all(14),
      borderRadius: 16,
      child: Row(
        children: [
          const Icon(
            Icons.workspace_premium_rounded,
            color: AppColors.kineticLime,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pacing Ahead of Schedule',
                  style: AppTextStyles.labelBold.copyWith(
                    color: AppColors.textWhite,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Complete 1 HIIT session tomorrow to hit 100% weekly total!',
                  style: AppTextStyles.bodySm,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;

  _RingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 5;

    final track = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;
    canvas.drawCircle(center, radius, track);

    final fg = Paint()
      ..color = AppColors.kineticLime
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      fg,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _CalorieCurvePainter extends CustomPainter {
  final List<double> points;
  final int highlightIndex;

  _CalorieCurvePainter({
    required this.points,
    required this.highlightIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    final offsets = <Offset>[];
    final stepX = size.width / (points.length - 1);
    for (int i = 0; i < points.length; i++) {
      final x = i * stepX;
      final y = size.height - (points[i] * (size.height - 16)) - 8;
      offsets.add(Offset(x, y));
    }

    final path = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (int i = 0; i < offsets.length - 1; i++) {
      final p0 = offsets[i];
      final p1 = offsets[i + 1];
      final midX = (p0.dx + p1.dx) / 2;
      path.cubicTo(midX, p0.dy, midX, p1.dy, p1.dx, p1.dy);
    }

    final fillPath = Path.from(path)
      ..lineTo(offsets.last.dx, size.height)
      ..lineTo(offsets.first.dx, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.kineticLime.withValues(alpha: 0.28),
          AppColors.kineticLime.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = AppColors.kineticLime
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, linePaint);

    for (int i = 0; i < offsets.length; i++) {
      final isPeak = i == highlightIndex;
      if (isPeak) {
        canvas.drawCircle(
          offsets[i],
          7,
          Paint()..color = AppColors.kineticLime.withValues(alpha: 0.25),
        );
        canvas.drawCircle(
          offsets[i],
          4,
          Paint()..color = AppColors.kineticLime,
        );
      } else {
        canvas.drawCircle(
          offsets[i],
          2.5,
          Paint()..color = AppColors.textMuted,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CalorieCurvePainter oldDelegate) => false;
}
