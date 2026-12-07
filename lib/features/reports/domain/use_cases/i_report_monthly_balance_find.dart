import 'package:finan_master_app/features/reports/domain/entities/report_monthly_balance_entity.dart';

abstract interface class IReportMonthlyBalanceFind {
  Future<List<ReportMonthlyBalanceEntity>> findMonthlyBalances({DateTime? startDate, required DateTime endDate});
}
