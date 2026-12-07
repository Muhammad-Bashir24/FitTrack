import 'package:flutter/material.dart';
import 'package:fit_track/models/workout_models.dart';
import 'package:fit_track/screens/active_session_screen.dart';
import 'package:fit_track/theme/app_theme.dart';
import 'package:fit_track/widgets/kinetic_widgets.dart';

class WorkoutDetailScreen extends StatefulWidget {
  final Workout workout;

  const WorkoutDetailScreen({super.key, required this.workout});

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  bool _isBookmarked = false;

  void _startWorkout({int initialExerciseIndex = 0}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ActiveSessionScreen(
          workout: widget.workout,
          initialExerciseIndex: initialExerciseIndex,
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
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                children: [
                  _buildTopMetaRow(),
                  const SizedBox(height: 12),
                  _buildHeroCard(),
                  const SizedBox(height: 14),
                  _buildDescriptionAndIntensityCard(),
                  const SizedBox(height: 18),
                  _buildTargetMusclesSection(),
                  const SizedBox(height: 18),
                  _buildEquipmentSection(),
                  const SizedBox(height: 20),
                  _buildExercisesSection(),
                ],
              ),
            ),
            _buildStartWorkoutButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return FitTrackTopBar(
      title: 'Active Session',
      showBackButton: true,
      onBack: () => Navigator.of(context).pop(),
    );
  }

  Widget _buildTopMetaRow() {
    return Row(
      children: [
        StatusPill(
          label: widget.workout.phaseBadge,
          showDot: true,
          isActive: true,
        ),
        const Spacer(),
        _buildCircleAction(
          icon: _isBookmarked
              ? Icons.bookmark_rounded
              : Icons.bookmark_border_rounded,
          isActive: _isBookmarked,
          onTap: () => setState(() => _isBookmarked = !_isBookmarked),
        ),
        const SizedBox(width: 8),
        _buildCircleAction(
          icon: Icons.share_outlined,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Shared "${widget.workout.title}"'),
                backgroundColor: AppColors.cardTier2,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildCircleAction({
    required IconData icon,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.cardTier1,
          shape: BoxShape.circle,
          border: Border.all(
            color: isActive ? AppColors.kineticLime : AppColors.borderSubtle,
          ),
        ),
        child: Icon(
          icon,
          size: 18,
          color: isActive ? AppColors.kineticLime : AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildHeroCard() {
    final w = widget.workout;
    return SizedBox(
      height: 220,
      child: ImagePlaceholder(
        borderRadius: BorderRadius.circular(22),
        icon: Icons.fitness_center_rounded,
        label: w.imageLabel,
        overlayChild: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                children: [
                  StatusPill(label: w.telemetryBadge, solidLime: true),
                  const SizedBox(width: 10),
                  Text(
                    w.weekSessionLabel,
                    style: AppTextStyles.bodySm.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(w.title, style: AppTextStyles.headlineLg),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  StatusPill(
                    label: w.difficulty,
                    icon: Icons.speed_rounded,
                    isActive: true,
                  ),
                  StatusPill(
                    label: '${w.durationMinutes} minutes',
                    icon: Icons.schedule_rounded,
                  ),
                  StatusPill(
                    label: '${w.calories} kcal',
                    icon: Icons.local_fire_department_rounded,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDescriptionAndIntensityCard() {
    final w = widget.workout;
    return KineticCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(w.description, style: AppTextStyles.bodyMd),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.show_chart_rounded,
                size: 16,
                color: AppColors.kineticLime,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'CARDIAC INTENSITY LOAD',
                  style: AppTextStyles.labelCaps.copyWith(fontSize: 10),
                ),
              ),
              Text(
                w.intensityLabel,
                style: AppTextStyles.labelBold.copyWith(
                  color: AppColors.kineticLime,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ZoneGaugeBar(activeZones: w.intensityZone),
        ],
      ),
    );
  }

  Widget _buildTargetMusclesSection() {
    final muscles = widget.workout.targetMuscles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'TARGET MUSCLE GROUPS',
              style: AppTextStyles.labelCaps.copyWith(fontSize: 10.5),
            ),
            const Spacer(),
            Text(
              '${muscles.length} Target Zones',
              style: AppTextStyles.bodySm,
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: muscles
              .map(
                (m) => StatusPill(
                  label: m,
                  showDot: true,
                  isActive: true,
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildEquipmentSection() {
    final equipment = widget.workout.equipment;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'EQUIPMENT REQUIRED',
          style: AppTextStyles.labelCaps.copyWith(fontSize: 10.5),
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: equipment.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.35,
          ),
          itemBuilder: (context, index) {
            final item = equipment[index];
            return KineticCard(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              borderRadius: 14,
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.limeTint,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(
                      item.icon,
                      size: 16,
                      color: AppColors.kineticLime,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodyMd.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          item.detail,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySm.copyWith(fontSize: 10.5),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildExercisesSection() {
    final exercises = widget.workout.exercises;
    final totalSets = exercises.fold<int>(0, (sum, e) => sum + e.sets);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Exercises', style: AppTextStyles.headlineSm),
            const Spacer(),
            Text(
              '${exercises.length} MOVEMENTS • $totalSets TOTAL SETS',
              style: AppTextStyles.labelCaps.copyWith(
                color: AppColors.kineticLime,
                fontSize: 10,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...exercises.asMap().entries.map((entry) {
          final index = entry.key;
          final ex = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: KineticCard(
              onTap: () => _startWorkout(initialExerciseIndex: index),
              padding: const EdgeInsets.all(10),
              borderRadius: 16,
              child: Row(
                children: [
                  ImagePlaceholder(
                    width: 62,
                    height: 62,
                    borderRadius: BorderRadius.circular(12),
                    icon: Icons.fitness_center_rounded,
                    label: ex.imageLabel,
                    overlayChild: Align(
                      alignment: Alignment.bottomLeft,
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.background.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          ex.indexLabel,
                          style: AppTextStyles.labelCaps.copyWith(
                            fontSize: 9,
                            color: AppColors.textWhite,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            StatusPill(
                              label: ex.muscleGroup,
                              isActive: true,
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.timer_outlined,
                              size: 12,
                              color: AppColors.textMuted,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              'Rest ${ex.restSeconds}s',
                              style: AppTextStyles.bodySm.copyWith(fontSize: 11),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          ex.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodyMd.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          ex.setsRepsLabel,
                          style: AppTextStyles.bodySm,
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.textMuted,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildStartWorkoutButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: const Border(top: BorderSide(color: AppColors.borderFaint)),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () => _startWorkout(),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.kineticLime,
            foregroundColor: AppColors.onPrimary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: const StadiumBorder(),
          ),
          icon: const Icon(Icons.play_arrow_rounded, size: 22),
          label: Text(
            'Start Workout (${widget.workout.durationMinutes} Min)',
            style: AppTextStyles.labelBold.copyWith(fontSize: 15),
          ),
        ),
      ),
    );
  }
}
