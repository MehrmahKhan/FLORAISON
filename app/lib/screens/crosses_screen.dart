import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../routes.dart';
import '../theme/app_colors.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/common.dart';

const List<String> metricNames = ['Germinated', 'Survived', 'Flowered'];
const double chartHeight = 160;

class CrossesScreen extends StatefulWidget {
  const CrossesScreen({super.key});

  @override
  State<CrossesScreen> createState() => _CrossesScreenState();
}

class _CrossesScreenState extends State<CrossesScreen> {
  bool _showCompare = true;

  @override
  Widget build(BuildContext context) {
    bool wide = isWide(context);

    Widget content;
    if (_showCompare) {
      content = _compareView(wide);
    } else {
      content = _allCrossesView(wide);
    }

    Widget tabs = _tabs();
    if (wide) {
      tabs = SizedBox(width: 360, child: tabs);
    }

    Widget column = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _header(context, wide),
        const SizedBox(height: 16),
        tabs,
        const SizedBox(height: 18),
        content,
      ],
    );

    Widget body;
    if (wide) {
      body = SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(40, 36, 40, 24),
        child: WidePage(child: column),
      );
    } else {
      body = SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: column,
        ),
      );
    }

    return AppScaffold(
      tab: AppTab.breeding,
      body: body,
      bottomAction: PrimaryButton(
        label: 'Export summary',
        color: AppColors.green,
        onPressed: () {
          showNote(context, 'Export will be added soon.');
        },
      ),
    );
  }

  Widget _header(BuildContext context, bool wide) {
    double titleSize = 26;
    if (wide) {
      titleSize = 30;
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Cross results',
          style: TextStyle(fontSize: titleSize, fontWeight: FontWeight.w800),
        ),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.predict);
          },
          icon: const Icon(Icons.add, size: 16),
          label: const Text('Predict'),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.pinkDark,
            side: const BorderSide(color: AppColors.pink, width: 1.5),
            shape: const StadiumBorder(),
            textStyle: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  Widget _tabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE7E5DD),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: _tab('All crosses', !_showCompare, () {
              setState(() {
                _showCompare = false;
              });
            }),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _tab('Compare', _showCompare, () {
              setState(() {
                _showCompare = true;
              });
            }),
          ),
        ],
      ),
    );
  }

  Widget _tab(String label, bool selected, VoidCallback onTap) {
    Color background = Colors.transparent;
    Color textColor = AppColors.mutedDark;
    if (selected) {
      background = Colors.white;
      textColor = AppColors.ink;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: textColor),
        ),
      ),
    );
  }

  int _metricValue(CrossResult cross, int metricIndex) {
    if (metricIndex == 0) {
      return cross.germinated;
    } else if (metricIndex == 1) {
      return cross.survived;
    }
    return cross.flowered;
  }

  Widget _chartCard() {
    // Bars: one group per metric, one bar per cross inside each group.
    List<Widget> groups = [];
    List<Widget> labels = [];
    for (int m = 0; m < metricNames.length; m++) {
      List<Widget> bars = [];
      for (int c = 0; c < crossResults.length; c++) {
        if (c > 0) {
          bars.add(const SizedBox(width: 6));
        }
        int value = _metricValue(crossResults[c], m);
        bars.add(
          Container(
            width: 28,
            height: chartHeight * value / 100,
            decoration: BoxDecoration(
              color: crossResults[c].color,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
            ),
          ),
        );
      }
      groups.add(
        SizedBox(
          width: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: bars,
          ),
        ),
      );
      labels.add(
        SizedBox(
          width: 70,
          child: Text(
            metricNames[m],
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12.5, color: AppColors.mutedDark),
          ),
        ),
      );
    }

    List<Widget> legend = [];
    for (int c = 0; c < crossResults.length; c++) {
      legend.add(
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: crossResults[c].color,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            const SizedBox(width: 6),
            Text(crossResults[c].name, style: const TextStyle(fontSize: 13)),
          ],
        ),
      );
    }

    return WhiteCard(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: chartHeight,
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFFDAD8D0), width: 1.5)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: groups,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: labels,
          ),
          const SizedBox(height: 14),
          Wrap(spacing: 18, runSpacing: 8, children: legend),
        ],
      ),
    );
  }

  Widget _resultRows() {
    List<Widget> rows = [];
    for (int c = 0; c < crossResults.length; c++) {
      CrossResult cross = crossResults[c];
      bool isLast = c == crossResults.length - 1;
      BoxBorder? border;
      if (!isLast) {
        border = const Border(bottom: BorderSide(color: AppColors.border));
      }
      rows.add(
        Container(
          constraints: const BoxConstraints(minHeight: 48),
          decoration: BoxDecoration(border: border),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                cross.name,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              Text(
                '${cross.germinated}%, ${cross.survived}%, ${cross.flowered}%',
                style: const TextStyle(fontSize: 15, color: Color(0xFF4A544A)),
              ),
            ],
          ),
        ),
      );
    }
    return Column(children: rows);
  }

  Widget _compareView(bool wide) {
    if (wide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 3, child: _chartCard()),
          const SizedBox(width: 28),
          Expanded(
            flex: 2,
            child: WhiteCard(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
              child: _resultRows(),
            ),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _chartCard(),
        const SizedBox(height: 14),
        _resultRows(),
      ],
    );
  }

  Widget _crossCard(CrossResult cross) {
    StatusKind kind = StatusKind.healthy;
    if (cross.status == 'Seedlings') {
      kind = StatusKind.bud;
    }

    return WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                cross.name,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              StatusPill(text: cross.status, kind: kind),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Germinated ${cross.germinated}%, survived ${cross.survived}%, '
            'flowered ${cross.flowered}%',
            style: const TextStyle(fontSize: 13.5, color: AppColors.muted),
          ),
        ],
      ),
    );
  }

  Widget _allCrossesView(bool wide) {
    if (wide) {
      return LayoutBuilder(
        builder: (context, constraints) {
          double gap = 16;
          double cardWidth = (constraints.maxWidth - gap) / 2;
          List<Widget> cards = [];
          for (int c = 0; c < crossResults.length; c++) {
            cards.add(SizedBox(width: cardWidth, child: _crossCard(crossResults[c])));
          }
          return Wrap(spacing: gap, runSpacing: gap, children: cards);
        },
      );
    }

    List<Widget> cards = [];
    for (int c = 0; c < crossResults.length; c++) {
      cards.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _crossCard(crossResults[c]),
        ),
      );
    }
    return Column(children: cards);
  }
}
