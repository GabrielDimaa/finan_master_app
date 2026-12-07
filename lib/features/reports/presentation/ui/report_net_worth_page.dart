import 'package:finan_master_app/di/dependency_injection.dart';
import 'package:finan_master_app/features/reports/domain/entities/report_net_worth_entity.dart';
import 'package:finan_master_app/features/reports/domain/enums/report_net_worth_history_period_enum.dart';
import 'package:finan_master_app/features/reports/domain/enums/report_net_worth_projection_period_enum.dart';
import 'package:finan_master_app/features/reports/presentation/ui/components/report_net_worth_chart.dart';
import 'package:finan_master_app/features/reports/presentation/ui/components/report_net_worth_period_filter.dart';
import 'package:finan_master_app/features/reports/presentation/ui/report_net_worth_chart_page.dart';
import 'package:finan_master_app/features/reports/presentation/view_models/report_net_worth_view_model.dart';
import 'package:finan_master_app/shared/extensions/date_time_extension.dart';
import 'package:finan_master_app/shared/extensions/double_extension.dart';
import 'package:finan_master_app/shared/extensions/string_extension.dart';
import 'package:finan_master_app/shared/presentation/mixins/theme_context.dart';
import 'package:finan_master_app/shared/presentation/ui/app_locale.dart';
import 'package:finan_master_app/shared/presentation/ui/components/filters/filters_bottom_sheet.dart';
import 'package:finan_master_app/shared/presentation/ui/components/message_error_widget.dart';
import 'package:finan_master_app/shared/presentation/ui/components/no_content_widget.dart';
import 'package:finan_master_app/shared/presentation/ui/components/spacing.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class ReportNetWorthPage extends StatefulWidget {
  static const String route = 'report-net-worth';

  const ReportNetWorthPage({super.key});

  @override
  State<ReportNetWorthPage> createState() => _ReportNetWorthPageState();
}

class _ReportNetWorthPageState extends State<ReportNetWorthPage> with ThemeContext {
  final ReportNetWorthViewModel viewModel = DI.get<ReportNetWorthViewModel>();

  @override
  void initState() {
    super.initState();

    viewModel.find.execute();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(strings.netWorthEvolution),
        actions: [
          IconButton(
            tooltip: strings.filters,
            onPressed: filters,
            icon: const Icon(Icons.filter_list_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: viewModel.find,
          builder: (_, __) {
            final ReportNetWorthEntity? report = viewModel.report;

            if (viewModel.find.hasError) return MessageErrorWidget(viewModel.find.error.toString());
            if (report == null) return const Center(child: CircularProgressIndicator());
            if (report.isEmpty) return NoContentWidget(child: Text(strings.noRecordsFound));

            return ListView(
              padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 24),
              children: [
                Builder(
                  builder: (_) {
                    final double variation = report.periodVariation;
                    final String percentText = report.periodVariationPercent == null ? '' : ' (${'${report.periodVariationPercent! < 0 ? '−' : '+'}${NumberFormat.decimalPercentPattern(locale: R.locale.toString(), decimalDigits: 1).format(report.periodVariationPercent!.abs())}'})';

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(strings.currentNetWorth, style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
                        const SizedBox(height: 4),
                        Text(report.current.money, style: textTheme.headlineMedium),
                        if (report.history.length > 1) ...[
                          const SizedBox(height: 4),
                          Text(
                            '${variation < 0 ? '▼' : '▲'} ${_signedMoney(variation)}$percentText ${strings.inThePeriod}',
                            style: textTheme.labelLarge?.copyWith(color: _variationColor(variation)),
                          ),
                        ],
                      ],
                    );
                  },
                ),
                const Spacing.y(2),
                Builder(
                  builder: (_) {
                    final DateTime end = report.projection.lastOrNull?.date ?? report.history.last.date;

                    return Card(
                      color: colorScheme.surfaceContainer,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Expanded(child: Text(strings.evolution, style: textTheme.bodyLarge)),
                                Text(report.history.first.date == end ? report.history.first.date.yM() : '${report.history.first.date.yM()} – ${end.yM()}', style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                                const SizedBox(width: 4),
                                IconButton(
                                  tooltip: strings.expandChart,
                                  visualDensity: VisualDensity.compact,
                                  icon: const Icon(Icons.open_in_full_outlined, size: 20),
                                  onPressed: () => context.pushNamed(ReportNetWorthChartLandscapePage.route, extra: report),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ReportNetWorthChart(report: report),
                            const SizedBox(height: 16),
                            ReportNetWorthChartLegend(showProjection: report.hasProjection),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const Spacing.y(2),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: colorScheme.surfaceContainerHigh, borderRadius: BorderRadius.circular(18)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(color: (report.monthlyTrend == null ? colorScheme.primary : _variationColor(report.monthlyTrend!)).withValues(alpha: 0.16), shape: BoxShape.circle),
                        child: Icon(
                          report.monthlyTrend == null ? Icons.info_outline : (report.monthlyTrend! < 0 ? Icons.trending_down : Icons.trending_up),
                          color: report.monthlyTrend == null ? colorScheme.primary : _variationColor(report.monthlyTrend!),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Builder(
                              builder: (_) {
                                final String title;

                                if (report.monthlyTrend == null) {
                                  title = strings.insufficientDataToProject;
                                } else if (report.zeroBalanceDate != null) {
                                  title = strings.balanceZeroAtCurrentPace(report.zeroBalanceDate!.YMMMM().toLowerCase());
                                } else {
                                  title = strings.projectionAtCurrentPace(report.projection.last.expected.money, report.projection.last.date.YMMMM().toLowerCase());
                                }

                                return Text(title, style: textTheme.bodyMedium);
                              },
                            ),
                            if (report.monthlyTrend != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                strings.medianLastMonths(_signedMoney(report.monthlyTrend!), report.trendMonths),
                                style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacing.y(2),
                Column(
                  children: [
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: _IndicatorCard(label: strings.monthlyAverage, value: report.averageVariation == null ? '-' : _signedMoney(report.averageVariation!))),
                          const Spacing.x(),
                          Expanded(
                            child: Builder(builder: (_) {
                              final ReportNetWorthProjectionEntity? projected = report.projection.lastOrNull;

                              return _IndicatorCard(
                                label: strings.projectionInMonths(viewModel.projectionPeriod.months),
                                value: projected?.expected.money ?? '-',
                                support: projected == null ? null : _signedMoney(projected.expected - report.current),
                                supportColor: projected == null ? null : _variationColor(projected.expected - report.current),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                    const Spacing.y(),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: _IndicatorCard(
                              label: strings.worstMonth,
                              value: report.worstMonth == null ? '-' : report.worstMonth!.date.yM().capitalizeFirstLetter(),
                              support: report.worstMonth == null ? null : _signedMoney(report.worstMonth!.variation),
                              supportColor: report.worstMonth == null ? null : _variationColor(report.worstMonth!.variation),
                            ),
                          ),
                          const Spacing.x(),
                          Expanded(
                            child: _IndicatorCard(
                              label: strings.bestMonth,
                              value: report.bestMonth == null ? '-' : report.bestMonth!.date.yM().capitalizeFirstLetter(),
                              support: report.bestMonth == null ? null : _signedMoney(report.bestMonth!.variation),
                              supportColor: report.bestMonth == null ? null : _variationColor(report.bestMonth!.variation),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Spacing.y(2),
                Text(strings.monthByMonth, style: textTheme.bodyLarge),
                const SizedBox(height: 4),
                ...report.history.reversed.map(
                  (month) => Padding(
                    padding: const EdgeInsets.only(left: 16, right: 24, top: 12, bottom: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(month.date.YMMMM().capitalizeFirstLetter(), style: textTheme.bodyLarge),
                              const SizedBox(height: 2),
                              Text(
                                month.isPartial ? strings.currentMonthPartial : strings.netWorthEndOfMonth,
                                style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(month.amount.money, style: textTheme.labelLarge),
                            const SizedBox(height: 2),
                            Text(_signedMoney(month.variation), style: textTheme.labelMedium?.copyWith(color: _variationColor(month.variation))),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> filters() async {
    ReportNetWorthHistoryPeriodEnum historyPeriod = viewModel.historyPeriod;
    ReportNetWorthProjectionPeriodEnum projectionPeriod = viewModel.projectionPeriod;

    await FiltersBottomSheet.show(
      context: context,
      filter: () => viewModel.applyFilters(historyPeriod: historyPeriod, projectionPeriod: projectionPeriod),
      children: [
        ReportNetWorthPeriodFilter<ReportNetWorthHistoryPeriodEnum>(
          label: strings.history,
          values: ReportNetWorthHistoryPeriodEnum.values,
          selected: historyPeriod,
          labelOf: (period) => period.description,
          onSelected: (period) => historyPeriod = period,
        ),
        const Spacing.y(2),
        ReportNetWorthPeriodFilter<ReportNetWorthProjectionPeriodEnum>(
          label: strings.projection,
          values: ReportNetWorthProjectionPeriodEnum.values,
          selected: projectionPeriod,
          labelOf: (period) => period.description,
          onSelected: (period) => projectionPeriod = period,
        ),
      ],
    );
  }

  Color _variationColor(double value) => value < 0 ? const Color(0xFFFF5454) : const Color(0xFF3CDE87);

  String _signedMoney(double value) => '${value < 0 ? '−' : '+'}${value.abs().money}';
}

class _IndicatorCard extends StatelessWidget {
  final String label;
  final String value;
  final String? support;
  final Color? supportColor;

  const _IndicatorCard({required this.label, required this.value, this.support, this.supportColor});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: theme.colorScheme.surfaceContainer, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 4),
          Text(value, style: theme.textTheme.titleMedium),
          if (support != null) ...[
            const SizedBox(height: 4),
            Text(support!, style: theme.textTheme.labelMedium?.copyWith(color: supportColor)),
          ],
        ],
      ),
    );
  }
}
