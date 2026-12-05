import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'bottom_nav.dart';

// Screens wider than this get the laptop layout: sidebar on the left and
// content in columns. Narrower screens get the phone layout with a bottom bar.
const double wideBreakpoint = 900;

// The widest the content gets on a big screen, so lines don't stretch too far.
const double maxContentWidth = 1100;

bool isWide(BuildContext context) {
  return MediaQuery.of(context).size.width >= wideBreakpoint;
}

// Keeps wide content centred and not too wide.
class WidePage extends StatelessWidget {
  final Widget child;

  const WidePage({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxContentWidth),
        child: child,
      ),
    );
  }
}

// One scaffold for every screen inside the app. It picks the bottom bar or
// the sidebar by itself, and places the main button (bottomAction) in the
// right spot for each size.
class AppScaffold extends StatelessWidget {
  final AppTab tab;
  final Widget body;
  final Widget? bottomAction;
  final Color backgroundColor;

  const AppScaffold({
    super.key,
    required this.tab,
    required this.body,
    this.bottomAction,
    this.backgroundColor = AppColors.background,
  });

  @override
  Widget build(BuildContext context) {
    if (isWide(context)) {
      return _wideLayout();
    }
    return _narrowLayout();
  }

  Widget _narrowLayout() {
    List<Widget> bottomParts = [];
    Widget? action = bottomAction;
    if (action != null) {
      bottomParts.add(
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          child: action,
        ),
      );
    }
    bottomParts.add(FloraisonBottomNav(current: tab));

    return Scaffold(
      backgroundColor: backgroundColor,
      body: body,
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: bottomParts,
      ),
    );
  }

  Widget _wideLayout() {
    List<Widget> columnParts = [Expanded(child: body)];
    Widget? action = bottomAction;
    if (action != null) {
      columnParts.add(
        WidePage(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(40, 12, 40, 28),
            child: Align(
              alignment: Alignment.centerRight,
              child: SizedBox(width: 320, child: action),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          FloraisonSideNav(current: tab),
          Expanded(child: Column(children: columnParts)),
        ],
      ),
    );
  }
}
