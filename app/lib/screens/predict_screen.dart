import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../routes.dart';
import '../theme/app_colors.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/common.dart';
import '../widgets/plant_art.dart';

class PredictScreen extends StatelessWidget {
  const PredictScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (isWide(context)) {
      body = _wideBody(context);
    } else {
      body = _narrowBody(context);
    }

    return AppScaffold(
      tab: AppTab.breeding,
      body: body,
      bottomAction: PrimaryButton(
        label: 'Save to this cross',
        color: AppColors.pink,
        onPressed: () {
          showNote(context, 'Saved to this cross');
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          } else {
            Navigator.pushReplacementNamed(context, AppRoutes.crosses);
          }
        },
      ),
    );
  }

  // Phone: one column.
  Widget _narrowBody(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 4, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _backButton(context),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _title(26),
                  const SizedBox(height: 20),
                  _parents(),
                  const SizedBox(height: 22),
                  _outcomeCard(),
                  const SizedBox(height: 14),
                  _warning(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Laptop: parents and warning on the left, outcome card on the right.
  Widget _wideBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 24, 40, 24),
      child: WidePage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _backButton(context),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _title(30),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            WhiteCard(
                              padding: const EdgeInsets.symmetric(vertical: 32),
                              child: _parents(),
                            ),
                            const SizedBox(height: 16),
                            _warning(),
                          ],
                        ),
                      ),
                      const SizedBox(width: 32),
                      Expanded(child: _outcomeCard()),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _backButton(BuildContext context) {
    return IconButton(
      tooltip: 'Back',
      icon: const Icon(Icons.arrow_back_ios_new, size: 20),
      onPressed: () {
        Navigator.maybePop(context);
      },
    );
  }

  Widget _title(double size) {
    return Text(
      'Predict a cross',
      style: TextStyle(fontSize: size, fontWeight: FontWeight.w800),
    );
  }

  Widget _parents() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _parent(
          name: 'Rose A',
          role: 'Parent 1',
          circleColor: const Color(0xFFE3EEE3),
          stemColor: AppColors.green,
          leafColor: AppColors.green,
          leafColorAlt: AppColors.leafDark,
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(22, 0, 22, 40),
          child: Text('x', style: TextStyle(fontSize: 20, color: AppColors.muted)),
        ),
        _parent(
          name: 'Rose B',
          role: 'Parent 2',
          circleColor: AppColors.pinkSoft,
          stemColor: AppColors.pinkDark,
          leafColor: AppColors.pinkDark,
          leafColorAlt: const Color(0xFFD2507F),
        ),
      ],
    );
  }

  Widget _outcomeCard() {
    List<Widget> outcomeRows = [];
    for (int i = 0; i < predictedOutcome.length; i++) {
      if (i > 0) {
        outcomeRows.add(const SizedBox(height: 12));
      }
      outcomeRows.add(_outcomeRow(predictedOutcome[i]));
    }

    return WhiteCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Likely outcome',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          Column(children: outcomeRows),
          const SizedBox(height: 14),
          const Text(
            'Confidence $predictionConfidence%. This is an estimate, not a guarantee.',
            style: TextStyle(fontSize: 12.5, height: 1.4, color: AppColors.muted),
          ),
        ],
      ),
    );
  }

  Widget _warning() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.warningBg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded, color: Color(0xFF7A5A08), size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'These two plants are closely related. Their offspring may grow weaker.',
              style: TextStyle(fontSize: 14, height: 1.45, color: AppColors.warningText),
            ),
          ),
        ],
      ),
    );
  }

  Widget _parent({
    required String name,
    required String role,
    required Color circleColor,
    required Color stemColor,
    required Color leafColor,
    required Color leafColorAlt,
  }) {
    return Column(
      children: [
        Container(
          width: 92,
          height: 92,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: circleColor, shape: BoxShape.circle),
          child: PlantSprig(
            width: 44,
            height: 52,
            stemColor: stemColor,
            leafColor: leafColor,
            leafColorAlt: leafColorAlt,
          ),
        ),
        const SizedBox(height: 10),
        Text(name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
        Text(role, style: const TextStyle(fontSize: 12.5, color: AppColors.muted)),
      ],
    );
  }

  Widget _outcomeRow(OutcomeRow row) {
    return Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(row.label, style: const TextStyle(fontSize: 14)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: row.value,
              minHeight: 8,
              color: AppColors.greenBar,
              backgroundColor: AppColors.track,
            ),
          ),
        ),
        SizedBox(
          width: 64,
          child: Text(
            row.level,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
