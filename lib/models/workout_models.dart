import 'package:flutter/material.dart';

class EquipmentItem {
  final String name;
  final String detail;
  final IconData icon;

  const EquipmentItem({
    required this.name,
    required this.detail,
    required this.icon,
  });
}

class ExerciseItem {
  final String indexLabel;
  final String name;
  final String muscleGroup;
  final int restSeconds;
  final int sets;
  final int reps;
  final String resistance;
  final String tempo;
  final String formCue;
  final String imageLabel;

  const ExerciseItem({
    required this.indexLabel,
    required this.name,
    required this.muscleGroup,
    required this.restSeconds,
    required this.sets,
    required this.reps,
    this.resistance = 'BW',
    this.tempo = '2-0-1',
    this.formCue =
        'Keep core tightly braced, neck neutral, and control the eccentric phase.',
    required this.imageLabel,
  });

  String get setsRepsLabel => '$sets Sets × $reps Reps';
}

class Workout {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String difficulty;
  final int durationMinutes;
  final int calories;
  final String coachName;
  final String coachInitials;
  final String phaseBadge;
  final String telemetryBadge;
  final String weekSessionLabel;
  final String description;
  final int intensityZone;
  final String intensityLabel;
  final List<String> targetMuscles;
  final List<EquipmentItem> equipment;
  final List<ExerciseItem> exercises;
  final String imageLabel;
  final bool isTrending;

  const Workout({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.difficulty,
    required this.durationMinutes,
    required this.calories,
    this.coachName = 'Coach Marcus',
    this.coachInitials = 'CM',
    this.phaseBadge = 'PHASE II • HYPERTROPHY',
    this.telemetryBadge = 'STRENGTH TELEMETRY',
    this.weekSessionLabel = 'Week 4 • Session 2',
    required this.description,
    this.intensityZone = 3,
    this.intensityLabel = 'Zone 3 - Aerobic Power',
    required this.targetMuscles,
    required this.equipment,
    required this.exercises,
    required this.imageLabel,
    this.isTrending = false,
  });
}

class PopularExerciseCardData {
  final String name;
  final String tag;
  final String muscleTarget;
  final String imageLabel;

  const PopularExerciseCardData({
    required this.name,
    required this.tag,
    required this.muscleTarget,
    required this.imageLabel,
  });
}

class FitTrackMockData {
  FitTrackMockData._();

  static const List<EquipmentItem> defaultStrengthEquipment = [
    EquipmentItem(
      name: 'Dumbbells',
      detail: 'Medium / Heavy',
      icon: Icons.fitness_center_rounded,
    ),
    EquipmentItem(
      name: 'Barbell',
      detail: 'Standard 20kg',
      icon: Icons.line_weight_rounded,
    ),
    EquipmentItem(
      name: 'Bench',
      detail: 'Incline Ready',
      icon: Icons.airline_seat_flat_rounded,
    ),
    EquipmentItem(
      name: 'Pull-up Bar',
      detail: 'Rig or Overhead',
      icon: Icons.accessibility_new_rounded,
    ),
  ];

  static const List<ExerciseItem> fullBodyExercises = [
    ExerciseItem(
      indexLabel: '01',
      name: 'Barbell Back Squat',
      muscleGroup: 'Quads',
      restSeconds: 90,
      sets: 4,
      reps: 10,
      resistance: '80 kg',
      tempo: '3-1-1',
      formCue:
          'Drive knees out over toes, brace midline, and hit parallel depth.',
      imageLabel: 'Barbell Squat',
    ),
    ExerciseItem(
      indexLabel: '02',
      name: 'Dumbbell Incline Bench Press',
      muscleGroup: 'Chest',
      restSeconds: 60,
      sets: 3,
      reps: 12,
      resistance: '28 kg',
      tempo: '2-1-1',
      formCue:
          'Retract shoulder blades into the bench and press along a slight arc.',
      imageLabel: 'Incline DB Press',
    ),
    ExerciseItem(
      indexLabel: '03',
      name: 'Standard Push-ups',
      muscleGroup: 'Chest & Core',
      restSeconds: 45,
      sets: 3,
      reps: 15,
      resistance: 'BW',
      tempo: '2-0-1',
      formCue:
          'Keep core tightly braced, neck neutral, and elbows naturally flared at 45°.',
      imageLabel: 'Push-ups',
    ),
    ExerciseItem(
      indexLabel: '04',
      name: 'Bent-over Dumbbell Row',
      muscleGroup: 'Back',
      restSeconds: 60,
      sets: 3,
      reps: 12,
      resistance: '24 kg',
      tempo: '2-1-1',
      formCue:
          'Hinge at hips with a flat spine and pull elbows toward your pockets.',
      imageLabel: 'Dumbbell Row',
    ),
    ExerciseItem(
      indexLabel: '05',
      name: 'Hanging Leg Raises',
      muscleGroup: 'Core',
      restSeconds: 45,
      sets: 3,
      reps: 15,
      resistance: 'BW',
      tempo: '2-1-2',
      formCue:
          'Initiate with posterior pelvic tilt and avoid swinging momentum.',
      imageLabel: 'Hanging Leg Raise',
    ),
  ];

  static const Workout recommendedHomeWorkout = Workout(
    id: 'upper_hypertrophy',
    title: 'Upper Body Hypertrophy',
    subtitle: 'Push-pull focus • Dynamic eccentric tempo',
    category: 'Strength',
    difficulty: 'Intermediate',
    durationMinutes: 45,
    calories: 380,
    phaseBadge: 'PHASE II • HYPERTROPHY',
    telemetryBadge: 'DAILY PLAN',
    weekSessionLabel: 'Week 4 • Session 3',
    description:
        'High-volume upper body push-pull session engineered for lean muscle hypertrophy and scapular stability.',
    intensityZone: 3,
    intensityLabel: 'Zone 3 - Aerobic Power',
    targetMuscles: ['Chest', 'Back', 'Shoulders', 'Arms', 'Core'],
    equipment: defaultStrengthEquipment,
    exercises: fullBodyExercises,
    imageLabel: 'Upper Body Photo',
  );

  static const Workout featuredHiitWorkout = Workout(
    id: 'full_body_hiit',
    title: 'Full Body Power HIIT',
    subtitle: 'Explosive metabolic conditioning intervals',
    category: 'HIIT',
    difficulty: 'Advanced',
    durationMinutes: 35,
    calories: 420,
    coachName: 'Coach Marcus',
    coachInitials: 'CM',
    phaseBadge: 'METABOLIC • POWER',
    telemetryBadge: 'HIIT TELEMETRY',
    weekSessionLabel: 'Trending • 35 Min',
    description:
        'Explosive full-body power intervals alternating compound resistance with high-output anaerobic bursts.',
    intensityZone: 4,
    intensityLabel: 'Zone 4 - Anaerobic Threshold',
    targetMuscles: ['Quads', 'Glutes', 'Chest', 'Core', 'Shoulders'],
    equipment: defaultStrengthEquipment,
    exercises: fullBodyExercises,
    imageLabel: 'HIIT Hero Photo',
    isTrending: true,
  );

  static const Workout fullBodyStrength = Workout(
    id: 'full_body_strength',
    title: 'Full Body Strength',
    subtitle: 'Functional compound lifts & core stamina',
    category: 'Strength',
    difficulty: 'Intermediate',
    durationMinutes: 35,
    calories: 280,
    phaseBadge: 'PHASE II • HYPERTROPHY',
    telemetryBadge: 'STRENGTH TELEMETRY',
    weekSessionLabel: 'Week 4 • Session 2',
    description:
        'Target every major muscle group with functional compound lifts designed to build lean muscle, core stability, and athletic stamina.',
    intensityZone: 3,
    intensityLabel: 'Zone 3 - Aerobic Power',
    targetMuscles: ['Chest', 'Quads', 'Back', 'Core', 'Shoulders'],
    equipment: defaultStrengthEquipment,
    exercises: fullBodyExercises,
    imageLabel: 'Full Body Strength',
  );

  static const List<Workout> discoverWorkouts = [
    Workout(
      id: 'core_abs',
      title: 'Core & Abs Sculpt',
      subtitle: 'Target transverse abdominal & rotational control',
      category: 'Cardio',
      difficulty: 'Intermediate',
      durationMinutes: 25,
      calories: 210,
      phaseBadge: 'CORE • STABILITY',
      telemetryBadge: 'CORE TELEMETRY',
      weekSessionLabel: 'Week 4 • Core',
      description:
          'Focused anti-rotation and deep transverse abdominal conditioning for athletic trunk stiffness.',
      intensityZone: 2,
      intensityLabel: 'Zone 2 - Endurance Base',
      targetMuscles: ['Core', 'Obliques', 'Lower Back'],
      equipment: defaultStrengthEquipment,
      exercises: fullBodyExercises,
      imageLabel: 'Core & Abs',
    ),
    Workout(
      id: 'lower_strength',
      title: 'Lower Body Strength',
      subtitle: 'Heavy compound lifts & posterior chain power',
      category: 'Strength',
      difficulty: 'Advanced',
      durationMinutes: 45,
      calories: 380,
      phaseBadge: 'PHASE II • STRENGTH',
      telemetryBadge: 'LOWER TELEMETRY',
      weekSessionLabel: 'Week 4 • Session 4',
      description:
          'Build lower-body force output with heavy squat patterns, posterior chain hinges, and unilateral stability.',
      intensityZone: 4,
      intensityLabel: 'Zone 4 - Threshold Load',
      targetMuscles: ['Quads', 'Hamstrings', 'Glutes', 'Calves'],
      equipment: defaultStrengthEquipment,
      exercises: fullBodyExercises,
      imageLabel: 'Lower Body',
    ),
    Workout(
      id: 'mobility_recovery',
      title: 'Mobility & Recovery Flow',
      subtitle: 'Active joint decompression & hip opener sequence',
      category: 'Cardio',
      difficulty: 'Beginner',
      durationMinutes: 20,
      calories: 140,
      phaseBadge: 'RECOVERY • MOBILITY',
      telemetryBadge: 'ACTIVE RECOVERY',
      weekSessionLabel: 'Recovery Flow',
      description:
          'Guided thoracic, hip, and ankle mobility flow to restore range of motion between heavy training blocks.',
      intensityZone: 1,
      intensityLabel: 'Zone 1 - Active Recovery',
      targetMuscles: ['Hips', 'Thoracic', 'Shoulders'],
      equipment: defaultStrengthEquipment,
      exercises: fullBodyExercises,
      imageLabel: 'Mobility Flow',
    ),
    fullBodyStrength,
  ];

  static const List<PopularExerciseCardData> popularExercises = [
    PopularExerciseCardData(
      name: 'Barbell Deadlift',
      tag: 'Compound',
      muscleTarget: 'Back + Legs',
      imageLabel: 'Deadlift Photo',
    ),
    PopularExerciseCardData(
      name: 'DB Shoulder Press',
      tag: 'Overhead',
      muscleTarget: 'Shoulders',
      imageLabel: 'Shoulder Press',
    ),
  ];
}
