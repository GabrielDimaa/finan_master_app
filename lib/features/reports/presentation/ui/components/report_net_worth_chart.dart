import 'dart:math';

import 'package:finan_master_app/features/reports/domain/entities/report_net_worth_entity.dart';
import 'package:finan_master_app/shared/extensions/date_time_extension.dart';
import 'package:finan_master_app/shared/extensions/double_extension.dart';
import 'package:finan_master_app/shared/presentation/mixins/theme_context.dart';
import 'package:finan_master_app/shared/presentation/ui/app_locale.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ReportNetWorthChart extends StatefulWidget {
  final ReportNetWorthEntity report;

  /// Altura fixa do gráfico. `null` ocupa todo o espaço disponível.
  final double? height;

  /// Quantidade aproximada de rótulos no eixo dos meses.
  final int maxMonthLabels;

  const ReportNetWorthChart({super.key, required this.report, this.height = 204, this.maxMonthLabels = 6});

  @override
  State<ReportNetWorthChart> createState() => _ReportNetWorthChartState();
}

class _ReportNetWorthChartState extends State<ReportNetWorthChart> with ThemeContext {
  static const int _historyBarIndex = 0;
  static const int _projectionBarIndex = 1;

  int? selectedIndex;

  int get lastHistoryIndex => widget.report.history.length - 1;

  int get totalPoints => widget.report.history.length + widget.report.projection.length;

  @override
  void didUpdateWidget(covariant ReportNetWorthChart oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.report != widget.report) selectedIndex = null;
  }

  @override
  Widget build(BuildContext context) {
    final List<FlSpot> historySpots = [for (int i = 0; i < widget.report.history.length; i++) FlSpot(i.toDouble(), widget.report.history[i].amount)];
    final FlSpot lastHistorySpot = historySpots.last;

    List<FlSpot> projectionSpots(double Function(ReportNetWorthProjectionEntity) value) => [
          if (widget.report.hasProjection) lastHistorySpot,
          for (int i = 0; i < widget.report.projection.length; i++) FlSpot((widget.report.history.length + i).toDouble(), value(widget.report.projection[i])),
        ];

    final LineChartBarData historyBar = LineChartBarData(
      spots: historySpots,
      color: colorScheme.primary,
      barWidth: 2.5,
      isStrokeCapRound: true,
      dotData: FlDotData(
        checkToShowDot: (spot, _) => spot.x == lastHistoryIndex,
        getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(radius: 5, color: colorScheme.primary, strokeWidth: 2, strokeColor: colorScheme.surfaceContainer),
      ),
      belowBarData: BarAreaData(
        show: true,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [colorScheme.primary.withValues(alpha: 0.28), colorScheme.primary.withValues(alpha: 0)],
        ),
      ),
    );

    final LineChartBarData projectionBar = LineChartBarData(
      show: widget.report.hasProjection,
      spots: widget.report.hasProjection ? projectionSpots((e) => e.expected) : [lastHistorySpot],
      color: colorScheme.primary,
      barWidth: 2.5,
      dashArray: const [6, 5],
      isStrokeCapRound: true,
      dotData: FlDotData(
        checkToShowDot: (spot, _) => spot.x == totalPoints - 1,
        getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(radius: 4, color: colorScheme.surfaceContainer, strokeWidth: 2, strokeColor: colorScheme.primary),
      ),
    );

    LineChartBarData scenarioBar(double Function(ReportNetWorthProjectionEntity) value) => LineChartBarData(
          show: widget.report.hasProjection,
          spots: widget.report.hasProjection ? projectionSpots(value) : [lastHistorySpot],
          color: Colors.transparent,
          barWidth: 0,
          dotData: const FlDotData(show: false),
        );

    final List<LineChartBarData> bars = [historyBar, projectionBar, scenarioBar((e) => e.optimistic), scenarioBar((e) => e.pessimistic)];

    final int selected = selectedIndex ?? lastHistoryIndex;
    final bool selectedInHistory = selected <= lastHistoryIndex;
    final LineChartBarData selectedBar = selectedInHistory ? historyBar : projectionBar;
    final int selectedSpotIndex = selectedInHistory ? selected : selected - lastHistoryIndex;

    final ({double min, double max, double interval}) scale = _axisScale(bars.where((e) => e.show).expand((e) => e.spots).map((e) => e.y));
    final int xStep = max(1, ((totalPoints - 1) / max(1, widget.maxMonthLabels - 1)).ceil());

    final Widget chart = LineChart(
      LineChartData(
        minX: totalPoints == 1 ? -1 : 0,
        maxX: totalPoints == 1 ? 1 : (totalPoints - 1).toDouble(),
        minY: scale.min,
        maxY: scale.max,
        lineBarsData: bars,
        betweenBarsData: widget.report.hasProjection ? [BetweenBarsData(fromIndex: 2, toIndex: 3, color: colorScheme.primary.withValues(alpha: 0.14))] : [],
        showingTooltipIndicators: [
          ShowingTooltipIndicators([LineBarSpot(selectedBar, selectedInHistory ? _historyBarIndex : _projectionBarIndex, selectedBar.spots[selectedSpotIndex])]),
        ],
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: scale.interval,
          getDrawingHorizontalLine: (_) => FlLine(color: colorScheme.outlineVariant.withValues(alpha: 0.6), strokeWidth: 1),
        ),
        extraLinesData: ExtraLinesData(
          verticalLines: [
            if (widget.report.hasProjection)
              VerticalLine(
                x: lastHistoryIndex.toDouble(),
                color: colorScheme.outline,
                strokeWidth: 1,
                dashArray: const [3, 3],
                label: VerticalLineLabel(
                  show: true,
                  alignment: Alignment.topRight,
                  labelResolver: (_) => strings.today,
                  style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ),
          ],
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 64,
              interval: scale.interval,
              getTitlesWidget: (value, _) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      NumberFormat.compactCurrency(locale: R.locale.toString(), symbol: NumberFormat.simpleCurrency(locale: R.locale.toString()).currencySymbol).format(value),
                      style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant),
                      maxLines: 1,
                      softWrap: false,
                    ),
                  ),
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 24,
              interval: 1,
              getTitlesWidget: (value, _) {
                final int index = value.toInt();

                if (value != index || index < 0 || index >= totalPoints || index % xStep != 0) return const SizedBox.shrink();

                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(_dateAt(index).MMM(), style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                );
              },
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          handleBuiltInTouches: false,
          touchCallback: (event, response) {
            if (!event.isInterestedForInteractions) return;

            final int? index = response?.lineBarSpots?.firstOrNull?.x.toInt();

            if (index != null && index != selectedIndex) setState(() => selectedIndex = index);
          },
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => colorScheme.inverseSurface,
            tooltipRoundedRadius: 8,
            tooltipHorizontalAlignment: FLHorizontalAlignment.left,
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            getTooltipItems: (spots) => spots.map((spot) {
              return LineTooltipItem(
                '${_dateAt(spot.x.toInt()).MMM()}/${_dateAt(spot.x.toInt()).year}\n',
                textTheme.labelSmall!.copyWith(color: colorScheme.onInverseSurface),
                children: [TextSpan(text: spot.y.money, style: textTheme.labelLarge?.copyWith(color: colorScheme.onInverseSurface))],
              );
            }).toList(),
          ),
        ),
      ),
    );

    return widget.height == null ? chart : SizedBox(height: widget.height, child: chart);
  }

  DateTime _dateAt(int index) => index <= lastHistoryIndex ? widget.report.history[index].date : widget.report.projection[index - widget.report.history.length].date;

  ({double min, double max, double interval}) _axisScale(Iterable<double> values) {
    double minValue = values.reduce(min);
    double maxValue = values.reduce(max);

    if (minValue == maxValue) {
      final double padding = max(1, minValue.abs() * 0.1);
      minValue -= padding;
      maxValue += padding;
    }

    final double rawInterval = (maxValue - minValue) / 4;
    final double magnitude = pow(10, (log(rawInterval) / ln10).floor()).toDouble();
    final double interval = [1, 2, 2.5, 5, 10, 20].map((e) => e * magnitude).firstWhere((e) => e >= rawInterval);

    return (min: (minValue / interval).floor() * interval, max: (maxValue / interval).ceil() * interval, interval: interval);
  }
}

class ReportNetWorthChartLegend extends StatelessWidget {
  final bool showProjection;

  const ReportNetWorthChartLegend({super.key, required this.showProjection});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color primary = theme.colorScheme.primary;
    final TextStyle? style = theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);

    Widget item(String label, Widget sample) => Row(mainAxisSize: MainAxisSize.min, children: [sample, const SizedBox(width: 6), Text(label, style: style)]);
    Widget line({bool dashed = false}) => dashed ? Row(mainAxisSize: MainAxisSize.min, children: [Container(width: 7, height: 2.5, color: primary), const SizedBox(width: 2), Container(width: 7, height: 2.5, color: primary)]) : Container(width: 16, height: 2.5, decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(2)));

    return Wrap(
      spacing: 16,
      runSpacing: 4,
      children: [
        item(R.strings.history, line()),
        if (showProjection) ...[
          item(R.strings.projection, line(dashed: true)),
          item(R.strings.scenarios, Container(width: 16, height: 10, decoration: BoxDecoration(color: primary.withValues(alpha: 0.25), borderRadius: BorderRadius.circular(2)))),
        ],
      ],
    );
  }
}
