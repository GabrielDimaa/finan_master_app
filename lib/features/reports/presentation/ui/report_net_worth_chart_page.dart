import 'package:finan_master_app/features/reports/domain/entities/report_net_worth_entity.dart';
import 'package:finan_master_app/features/reports/presentation/ui/components/report_net_worth_chart.dart';
import 'package:finan_master_app/shared/presentation/mixins/theme_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class ReportNetWorthChartLandscapePage extends StatefulWidget {
  static const String route = 'report-net-worth-chart-landscape';

  final ReportNetWorthEntity report;

  const ReportNetWorthChartLandscapePage({super.key, required this.report});

  @override
  State<ReportNetWorthChartLandscapePage> createState() => _ReportNetWorthChartLandscapePageState();
}

class _ReportNetWorthChartLandscapePageState extends State<ReportNetWorthChartLandscapePage> with ThemeContext {
  @override
  void initState() {
    super.initState();

    SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 48,
        leading: IconButton(
          tooltip: strings.close,
          icon: const Icon(Icons.close),
          onPressed: context.pop,
        ),
        title: Text(strings.netWorthEvolution),
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 24, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: ReportNetWorthChart(report: widget.report, height: null, maxMonthLabels: 12)),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: ReportNetWorthChartLegend(showProjection: widget.report.hasProjection),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([]);
    super.dispose();
  }
}
