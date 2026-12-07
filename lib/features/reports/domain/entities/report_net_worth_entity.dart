import 'package:collection/collection.dart';

class ReportNetWorthMonthEntity {
  final DateTime date;
  final double amount;
  final double variation;
  final bool isPartial;

  ReportNetWorthMonthEntity({required this.date, required this.amount, required this.variation, required this.isPartial});
}

class ReportNetWorthProjectionEntity {
  final DateTime date;
  final double expected;
  final double pessimistic;
  final double optimistic;

  ReportNetWorthProjectionEntity({required this.date, required this.expected, required this.pessimistic, required this.optimistic});
}

class ReportNetWorthEntity {
  /// Meses do período selecionado, do mais antigo para o mais recente.
  final List<ReportNetWorthMonthEntity> history;
  final List<ReportNetWorthProjectionEntity> projection;

  /// Mediana da variação mensal. `null` quando não há dados suficientes para projetar.
  final double? monthlyTrend;
  final int trendMonths;

  ReportNetWorthEntity({required this.history, required this.projection, required this.monthlyTrend, required this.trendMonths});

  bool get isEmpty => history.isEmpty;

  bool get hasProjection => projection.isNotEmpty;

  double get current => history.lastOrNull?.amount ?? 0;

  double get periodVariation => history.map((e) => e.variation).sum;

  double? get periodVariationPercent {
    final double? base = history.isEmpty ? null : history.first.amount - history.first.variation;

    return base == null || base <= 0 ? null : periodVariation / base;
  }

  List<ReportNetWorthMonthEntity> get completeMonths => history.where((e) => !e.isPartial).toList();

  double? get averageVariation => completeMonths.isEmpty ? null : completeMonths.map((e) => e.variation).average;

  ReportNetWorthMonthEntity? get bestMonth => completeMonths.isEmpty ? null : completeMonths.reduce((a, b) => b.variation > a.variation ? b : a);

  ReportNetWorthMonthEntity? get worstMonth => completeMonths.isEmpty ? null : completeMonths.reduce((a, b) => b.variation < a.variation ? b : a);

  /// Mês em que o saldo chega a zero mantendo a tendência atual de queda, se isso ocorrer dentro da projeção.
  DateTime? get zeroBalanceDate {
    final double? trend = monthlyTrend;

    if (trend == null || trend >= 0 || current <= 0 || history.isEmpty) return null;

    final int months = (current / trend.abs()).ceil();

    if (months > projection.length) return null;

    final DateTime last = history.last.date;

    return DateTime(last.year, last.month + months);
  }
}
