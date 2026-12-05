import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../routes.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/common.dart';
import '../widgets/plant_art.dart';

class HealthScreen extends StatefulWidget {
  const HealthScreen({super.key});

  @override
  State<HealthScreen> createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  // Which care steps are ticked. Same order as blightSteps.
  final List<bool> _done = [true, true, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: AppColors.greenDeep,
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  _topBar(context),
                  const SizedBox(
                    height: 210,
                    child: Center(
                      child: PlantSprig(
                        width: 150,
                        height: 200,
                        stemColor: AppColors.leafPaler,
                        leafColor: AppColors.leafPale,
                        leafColorAlt: AppColors.leafPaler,
                        showSpots: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                  child: _details(context),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const FloraisonBottomNav(current: AppTab.garden),
    );
  }

  Widget _topBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Back',
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
            onPressed: () {
              Navigator.maybePop(context);
            },
          ),
          const Expanded(
            child: Text(
              'Tomato',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            tooltip: 'More',
            icon: const Icon(Icons.more_horiz, color: Colors.white),
            onPressed: () {
              showNote(context, 'More options are coming soon.');
            },
          ),
        ],
      ),
    );
  }

  Widget _details(BuildContext context) {
    List<Widget> stepRows = [];
    for (int i = 0; i < blightSteps.length; i++) {
      stepRows.add(_stepRow(i));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StatusPill(text: 'Problem found', kind: StatusKind.problem),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Early blight',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
            ),
            _confidenceRing(87),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'A fungal disease on the leaves. Treat it early so it does not spread.',
          style: TextStyle(fontSize: 14.5, height: 1.45, color: AppColors.mutedDark),
        ),
        const SizedBox(height: 12),
        Column(children: stepRows),
        const SizedBox(height: 18),
        PrimaryButton(
          label: 'Save to Tomato',
          color: AppColors.green,
          onPressed: () {
            showNote(context, 'Saved to Tomato');
            Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (r) => false);
          },
        ),
      ],
    );
  }

  Widget _confidenceRing(int percent) {
    return SizedBox(
      width: 60,
      height: 60,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: percent / 100,
            strokeWidth: 6,
            color: AppColors.red,
            backgroundColor: const Color(0xFFF6D9D4),
          ),
          Center(
            child: Text(
              '$percent%',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepRow(int index) {
    bool isDone = _done[index];

    Widget box;
    if (isDone) {
      box = Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: AppColors.green,
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Icon(Icons.check, color: Colors.white, size: 15),
      );
    } else {
      box = Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFB9BFB5), width: 2),
          borderRadius: BorderRadius.circular(6),
        ),
      );
    }

    return InkWell(
      onTap: () {
        setState(() {
          _done[index] = !_done[index];
        });
      },
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          children: [
            box,
            const SizedBox(width: 12),
            Expanded(
              child: Text(blightSteps[index], style: const TextStyle(fontSize: 14.5)),
            ),
          ],
        ),
      ),
    );
  }
}
