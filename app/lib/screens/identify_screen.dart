import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../routes.dart';
import '../theme/app_colors.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/common.dart';
import '../widgets/plant_art.dart';

class IdentifyScreen extends StatelessWidget {
  const IdentifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (isWide(context)) {
      return AppScaffold(tab: AppTab.scan, body: _wideBody(context));
    }
    return AppScaffold(
      tab: AppTab.scan,
      backgroundColor: AppColors.greenDeep,
      body: _narrowBody(context),
    );
  }

  // Phone: green camera area on top, white result sheet below.
  Widget _narrowBody(BuildContext context) {
    return Column(
      children: [
        SafeArea(
          bottom: false,
          child: SizedBox(height: 320, child: Center(child: _scanFrame())),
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
              padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
              child: _result(context),
            ),
          ),
        ),
      ],
    );
  }

  // Laptop: camera panel on the left, result card on the right.
  Widget _wideBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(40, 36, 40, 40),
      child: WidePage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Identify a plant',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    height: 460,
                    decoration: BoxDecoration(
                      color: AppColors.greenDeep,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    alignment: Alignment.center,
                    child: _scanFrame(),
                  ),
                ),
                const SizedBox(width: 32),
                Expanded(
                  child: WhiteCard(
                    padding: const EdgeInsets.all(32),
                    child: _result(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _scanFrame() {
    return SizedBox(
      width: 240,
      height: 260,
      child: Stack(
        children: [
          Positioned(left: 0, top: 0, child: _corner(true, true)),
          Positioned(right: 0, top: 0, child: _corner(true, false)),
          Positioned(left: 0, bottom: 0, child: _corner(false, true)),
          Positioned(right: 0, bottom: 0, child: _corner(false, false)),
          const Center(
            child: PlantSprig(
              width: 140,
              height: 200,
              stemColor: AppColors.leafPaler,
              leafColor: AppColors.leafPale,
              leafColorAlt: AppColors.leafPaler,
            ),
          ),
        ],
      ),
    );
  }

  Widget _corner(bool isTop, bool isLeft) {
    const BorderSide line = BorderSide(color: Colors.white, width: 3);
    BorderSide top = BorderSide.none;
    BorderSide bottom = BorderSide.none;
    BorderSide left = BorderSide.none;
    BorderSide right = BorderSide.none;

    if (isTop) {
      top = line;
    } else {
      bottom = line;
    }
    if (isLeft) {
      left = line;
    } else {
      right = line;
    }

    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        border: Border(top: top, bottom: bottom, left: left, right: right),
      ),
    );
  }

  Widget _result(BuildContext context) {
    List<Widget> matchRows = [];
    for (int i = 0; i < otherMatches.length; i++) {
      if (i > 0) {
        matchRows.add(const SizedBox(height: 14));
      }
      matchRows.add(_matchRow(otherMatches[i]));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Rose',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        const Text(
          'Rosa indica, 92% match',
          style: TextStyle(fontSize: 14.5, color: AppColors.muted),
        ),
        const SizedBox(height: 20),
        Column(children: matchRows),
        const SizedBox(height: 28),
        PrimaryButton(
          label: 'Add to my garden',
          color: AppColors.pink,
          onPressed: () {
            showNote(context, 'Rose added to your garden');
            Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (r) => false);
          },
        ),
        const SizedBox(height: 6),
        Center(
          child: TextButton(
            onPressed: () {
              showNote(context, 'The camera will open here once it is connected.');
            },
            child: const Text(
              'Retake photo',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF4A544A),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _matchRow(SpeciesMatch match) {
    return Row(
      children: [
        SizedBox(
          width: 120,
          child: Text(match.name, style: const TextStyle(fontSize: 14)),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: match.percent / 100,
              minHeight: 6,
              color: AppColors.green,
              backgroundColor: AppColors.track,
            ),
          ),
        ),
        SizedBox(
          width: 40,
          child: Text(
            '${match.percent}%',
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 14, color: AppColors.muted),
          ),
        ),
      ],
    );
  }
}
