import 'package:finan_master_app/features/reports/domain/entities/report_monthly_balance_entity.dart';

abstract interface class IReportMonthlyBalanceRepository {
  Future<List<ReportMonthlyBalanceEntity>> findMonthlyBalances({required DateTime? startDate, required DateTime endDate});
}
