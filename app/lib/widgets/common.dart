import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme/app_colors.dart';
import 'plant_art.dart';

// Small coloured label like "Healthy" or "Leaf spot".
class StatusPill extends StatelessWidget {
  final String text;
  final StatusKind kind;

  const StatusPill({super.key, required this.text, required this.kind});

  @override
  Widget build(BuildContext context) {
    Color background = AppColors.greenTint;
    Color foreground = AppColors.green;

    if (kind == StatusKind.problem) {
      background = AppColors.redTint;
      foreground = AppColors.redDark;
    } else if (kind == StatusKind.bud) {
      background = AppColors.pinkTint;
      foreground = AppColors.pinkDark;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: foreground,
        ),
      ),
    );
  }
}

// The big rounded button used at the bottom of most screens.
class PrimaryButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onPressed;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        child: Text(label),
      ),
    );
  }
}

// Light green square with a small sprig, used in lists.
class PlantIconTile extends StatelessWidget {
  final double size;

  const PlantIconTile({super.key, this.size = 42});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.greenTint,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: PlantSprig(
        width: size * 0.55,
        height: size * 0.6,
        stemColor: AppColors.green,
        leafColor: AppColors.leafDark,
        leafColorAlt: AppColors.leafLight,
      ),
    );
  }
}

// White card with rounded corners.
class WhiteCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const WhiteCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: child,
    );
  }
}

// Shows a short message at the bottom of the screen.
void showNote(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
  );
}
