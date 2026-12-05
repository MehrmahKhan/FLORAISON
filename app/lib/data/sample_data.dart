import 'package:flutter/material.dart';

import '../routes.dart';
import '../theme/app_colors.dart';

// Sample data for the screens. Later this will come from the backend.

const String userName = 'Mehrmah';

enum StatusKind { healthy, problem, bud }

class GardenPlant {
  final String name;
  final String subtitle;
  final String status;
  final StatusKind kind;
  final String? route; // which screen opens when you tap the plant

  const GardenPlant({
    required this.name,
    required this.subtitle,
    required this.status,
    required this.kind,
    this.route,
  });
}

const List<GardenPlant> gardenPlants = [
  GardenPlant(
    name: 'Rose',
    subtitle: 'Rosa indica',
    status: 'Healthy',
    kind: StatusKind.healthy,
    route: AppRoutes.identify,
  ),
  GardenPlant(
    name: 'Tomato',
    subtitle: 'Checked 2 days ago',
    status: 'Leaf spot',
    kind: StatusKind.problem,
    route: AppRoutes.health,
  ),
  GardenPlant(
    name: 'Jasmine',
    subtitle: 'Growing well',
    status: 'In bud',
    kind: StatusKind.bud,
    route: AppRoutes.growth,
  ),
  GardenPlant(
    name: 'Mint',
    subtitle: 'Needs water',
    status: 'Healthy',
    kind: StatusKind.healthy,
  ),
];

class SpeciesMatch {
  final String name;
  final int percent;

  const SpeciesMatch(this.name, this.percent);
}

const List<SpeciesMatch> otherMatches = [
  SpeciesMatch('Rosa chinensis', 5),
  SpeciesMatch('Rosa gallica', 2),
];

const List<String> blightSteps = [
  'Remove the affected leaves',
  'Water at the base, not on the leaves',
  'Apply a copper based fungicide',
  'Check again in 7 days',
];

const List<String> growthStages = ['Seed', 'Leaf', 'Bud', 'Bloom', 'Fruit'];
const int jasmineStageIndex = 2; // Bud

class TimelineEntry {
  final String title;
  final String note;

  const TimelineEntry(this.title, this.note);
}

const List<TimelineEntry> jasmineTimeline = [
  TimelineEntry('1 Oct, Bud', '12 buds counted'),
  TimelineEntry('20 Sep, Leaf', 'New leaves on every stem'),
  TimelineEntry('10 Sep, Seed', 'Planted in the pot'),
];

class CrossResult {
  final String name;
  final int germinated;
  final int survived;
  final int flowered;
  final Color color;
  final String status;

  const CrossResult({
    required this.name,
    required this.germinated,
    required this.survived,
    required this.flowered,
    required this.color,
    required this.status,
  });
}

const List<CrossResult> crossResults = [
  CrossResult(
    name: 'Rose A x B',
    germinated: 75,
    survived: 60,
    flowered: 38,
    color: AppColors.greenBar,
    status: 'Flowering',
  ),
  CrossResult(
    name: 'Tomato X x Y',
    germinated: 63,
    survived: 40,
    flowered: 20,
    color: AppColors.pink,
    status: 'Seedlings',
  ),
];

class OutcomeRow {
  final String label;
  final double value; // 0.0 to 1.0, only used to draw the bar
  final String level;

  const OutcomeRow(this.label, this.value, this.level);
}

const List<OutcomeRow> predictedOutcome = [
  OutcomeRow('Germination', 0.82, 'High'),
  OutcomeRow('Survival', 0.56, 'Medium'),
  OutcomeRow('Flowering', 0.50, 'Medium'),
];

const int predictionConfidence = 74;
