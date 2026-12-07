import 'package:finan_master_app/features/reports/domain/entities/report_monthly_balance_entity.dart';
import 'package:finan_master_app/features/reports/domain/repositories/i_report_monthly_balance_repository.dart';
import 'package:finan_master_app/features/statement/infra/data_sources/i_statement_local_data_source.dart';

class ReportMonthlyBalanceRepository implements IReportMonthlyBalanceRepository {
  final IStatementLocalDataSource _dataSource;

  ReportMonthlyBalanceRepository({required IStatementLocalDataSource dataSource}) : _dataSource = dataSource;

  @override
  Future<List<ReportMonthlyBalanceEntity>> findMonthlyBalances({required DateTime? startDate, required DateTime endDate}) async {
    final List<Map<String, dynamic>> results = await _dataSource.findMonthlyBalances(startDate: startDate ?? DateTime(1), endDate: endDate);

    return results
        .map(
          (result) => ReportMonthlyBalanceEntity(
            date: DateTime.parse(result['month'].toString()),
            balance: (result['monthly_sum'] as num).toDouble(),
            movement: (result['monthly_movements_sum'] as num).toDouble(),
          ),
        )
        .toList();
  }
}
