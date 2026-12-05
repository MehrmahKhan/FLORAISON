import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../routes.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/common.dart';

class GrowthScreen extends StatelessWidget {
  const GrowthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Jasmine, planted 10 Sep',
                style: TextStyle(fontSize: 13.5, color: AppColors.muted),
              ),
              const SizedBox(height: 18),
              _stageStepper(),
              const SizedBox(height: 26),
              const Text(
                'In bud',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800, height: 1.05),
              ),
              const SizedBox(height: 8),
              const Text(
                '12 buds and 3 open flowers found in your last photo',
                style: TextStyle(fontSize: 15, height: 1.45, color: AppColors.mutedDark),
              ),
              const SizedBox(height: 26),
              const Text(
                'Timeline',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 14),
              _timeline(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
            child: PrimaryButton(
              label: "Add today's photo",
              color: AppColors.green,
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.identify);
              },
            ),
          ),
          const FloraisonBottomNav(current: AppTab.garden),
        ],
      ),
    );
  }

  Widget _stageStepper() {
    return LayoutBuilder(
      builder: (context, constraints) {
        double width = constraints.maxWidth;
        double slot = width / growthStages.length;
        double lineStart = slot / 2;
        double lineEnd = width - slot / 2;
        double doneEnd = lineStart + slot * jasmineStageIndex;

        List<Widget> stages = [];
        for (int i = 0; i < growthStages.length; i++) {
          stages.add(
            Expanded(
              child: Column(
                children: [
                  _stageDot(i),
                  const SizedBox(height: 8),
                  _stageLabel(i),
                ],
              ),
            ),
          );
        }

        return Stack(
          children: [
            Positioned(
              left: lineStart,
              width: lineEnd - lineStart,
              top: 8,
              child: Container(height: 2, color: const Color(0xFFD9DCD3)),
            ),
            Positioned(
              left: lineStart,
              width: doneEnd - lineStart,
              top: 8,
              child: Container(height: 2, color: AppColors.green),
            ),
            Row(children: stages),
          ],
        );
      },
    );
  }

  Widget _stageDot(int index) {
    if (index < jasmineStageIndex) {
      return Container(
        width: 18,
        height: 18,
        decoration: const BoxDecoration(color: AppColors.green, shape: BoxShape.circle),
      );
    }
    if (index == jasmineStageIndex) {
      return Container(
        width: 18,
        height: 18,
        decoration: const BoxDecoration(
          color: AppColors.pink,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Color(0xFFF9CFDE), spreadRadius: 4)],
        ),
      );
    }
    return Container(
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFCDD1C8), width: 2),
      ),
    );
  }

  Widget _stageLabel(int index) {
    Color color = AppColors.navInactive;
    FontWeight weight = FontWeight.w400;
    if (index < jasmineStageIndex) {
      color = AppColors.mutedDark;
    } else if (index == jasmineStageIndex) {
      color = AppColors.ink;
      weight = FontWeight.w700;
    }
    return Text(
      growthStages[index],
      style: TextStyle(fontSize: 12.5, color: color, fontWeight: weight),
    );
  }

  Widget _timeline() {
    List<Widget> entries = [];
    for (int i = 0; i < jasmineTimeline.length; i++) {
      if (i > 0) {
        entries.add(const SizedBox(height: 16));
      }
      entries.add(_timelineEntry(jasmineTimeline[i]));
    }

    return Stack(
      children: [
        Positioned(
          left: 21,
          top: 30,
          bottom: 30,
          child: Container(width: 2, color: const Color(0xFFD9DCD3)),
        ),
        Column(children: entries),
      ],
    );
  }

  Widget _timelineEntry(TimelineEntry entry) {
    return Row(
      children: [
        const PlantIconTile(size: 44),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.title,
                style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 2),
              Text(
                entry.note,
                style: const TextStyle(fontSize: 13, color: AppColors.muted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
