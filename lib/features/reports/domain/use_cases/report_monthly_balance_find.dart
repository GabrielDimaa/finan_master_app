import 'package:finan_master_app/features/reports/domain/entities/report_monthly_balance_entity.dart';
import 'package:finan_master_app/features/reports/domain/repositories/i_report_monthly_balance_repository.dart';
import 'package:finan_master_app/features/reports/domain/use_cases/i_report_monthly_balance_find.dart';
import 'package:finan_master_app/shared/presentation/ui/app_locale.dart';

class ReportMonthlyBalanceFind implements IReportMonthlyBalanceFind {
  final IReportMonthlyBalanceRepository _repository;

  ReportMonthlyBalanceFind({required IReportMonthlyBalanceRepository repository}) : _repository = repository;

  @override
  Future<List<ReportMonthlyBalanceEntity>> findMonthlyBalances({DateTime? startDate, required DateTime endDate}) async {
    if (startDate != null && startDate.isAfter(endDate)) throw Exception(R.strings.errorStartDateAfterEndDate);

    final List<ReportMonthlyBalanceEntity> results = await _repository.findMonthlyBalances(startDate: startDate, endDate: endDate);

    // Sem data inicial não há referência de onde começar a preencher os meses.
    if (startDate == null && results.isEmpty) return [];

    final Map<DateTime, ReportMonthlyBalanceEntity> byMonth = {for (final e in results) DateTime(e.date.year, e.date.month): e};
    final DateTime firstMonth = startDate != null ? DateTime(startDate.year, startDate.month) : byMonth.keys.reduce((a, b) => a.isBefore(b) ? a : b);
    final DateTime lastMonth = DateTime(endDate.year, endDate.month);

    return [
      for (DateTime month = firstMonth; !month.isAfter(lastMonth); month = DateTime(month.year, month.month + 1)) byMonth[month] ?? ReportMonthlyBalanceEntity(date: DateTime(month.year, month.month), balance: 0, movement: 0),
    ];
  }
}
