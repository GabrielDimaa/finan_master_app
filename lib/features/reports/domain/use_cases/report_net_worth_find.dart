import 'dart:math';

import 'package:finan_master_app/features/reports/domain/entities/report_monthly_balance_entity.dart';
import 'package:finan_master_app/features/reports/domain/entities/report_net_worth_entity.dart';
import 'package:finan_master_app/features/reports/domain/enums/report_net_worth_history_period_enum.dart';
import 'package:finan_master_app/features/reports/domain/enums/report_net_worth_projection_period_enum.dart';
import 'package:finan_master_app/features/reports/domain/use_cases/i_report_monthly_balance_find.dart';
import 'package:finan_master_app/features/reports/domain/use_cases/i_report_net_worth_find.dart';

class ReportNetWorthFind implements IReportNetWorthFind {
  static const int minMonthsToProject = 3;
  static const int trendWindowMonths = 6;

  final IReportMonthlyBalanceFind _monthlyBalanceFind;

  ReportNetWorthFind({required IReportMonthlyBalanceFind monthlyBalanceFind}) : _monthlyBalanceFind = monthlyBalanceFind;

  @override
  Future<ReportNetWorthEntity> find({required ReportNetWorthHistoryPeriodEnum historyPeriod, required ReportNetWorthProjectionPeriodEnum projectionPeriod}) async {
    // Busca desde o primeiro lançamento: o patrimônio de cada mês é o acumulado do histórico,
    // e a tendência usa os últimos meses completos independentemente do período exibido.
    final List<ReportMonthlyBalanceEntity> balances = await _monthlyBalanceFind.findMonthlyBalances(endDate: DateTime.now());

    if (balances.isEmpty) return ReportNetWorthEntity(history: [], projection: [], monthlyTrend: null, trendMonths: 0);

    final List<ReportNetWorthMonthEntity> months = _buildMonths(balances);

    // O mês atual fica fora da tendência porque ainda está incompleto.
    final List<double> completeVariations = months.where((e) => !e.isPartial).map((e) => e.variation).toList();
    final List<ReportNetWorthMonthEntity> history = historyPeriod.months == null ? months : months.sublist(max(0, months.length - historyPeriod.months!));

    if (completeVariations.length < minMonthsToProject) return ReportNetWorthEntity(history: history, projection: [], monthlyTrend: null, trendMonths: 0);

    final List<double> window = completeVariations.sublist(max(0, completeVariations.length - trendWindowMonths))..sort();

    final double trend = _percentile(window, 0.5);
    final double low = _percentile(window, 0.25);
    final double high = _percentile(window, 0.75);
    final ReportNetWorthMonthEntity last = months.last;

    final List<ReportNetWorthProjectionEntity> projection = List.generate(projectionPeriod.months, (index) {
      final int step = index + 1;

      return ReportNetWorthProjectionEntity(
        date: DateTime(last.date.year, last.date.month + step),
        expected: last.amount + trend * step,
        pessimistic: last.amount + low * step,
        optimistic: last.amount + high * step,
      );
    });

    return ReportNetWorthEntity(history: history, projection: projection, monthlyTrend: trend, trendMonths: window.length);
  }

  List<ReportNetWorthMonthEntity> _buildMonths(List<ReportMonthlyBalanceEntity> balances) {
    final DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
    double amount = 0;

    return balances.map((balance) {
      amount += balance.balance;

      return ReportNetWorthMonthEntity(date: balance.date, amount: amount, variation: balance.movement, isPartial: balance.date == currentMonth);
    }).toList();
  }

  double _percentile(List<double> sorted, double percentile) {
    final double position = (sorted.length - 1) * percentile;
    final int lower = position.floor();
    final int upper = position.ceil();

    return sorted[lower] + (sorted[upper] - sorted[lower]) * (position - lower);
  }
}
