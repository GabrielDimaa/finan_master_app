import 'package:finan_master_app/features/reports/domain/entities/report_net_worth_entity.dart';
import 'package:finan_master_app/features/reports/domain/enums/report_net_worth_history_period_enum.dart';
import 'package:finan_master_app/features/reports/domain/enums/report_net_worth_projection_period_enum.dart';
import 'package:finan_master_app/features/reports/domain/use_cases/i_report_net_worth_find.dart';
import 'package:finan_master_app/shared/presentation/commands/command.dart';
import 'package:flutter/foundation.dart';

class ReportNetWorthViewModel extends ChangeNotifier {
  final IReportNetWorthFind _reportNetWorthFind;

  late final Command0<void> find;

  ReportNetWorthViewModel({required IReportNetWorthFind reportNetWorthFind}) : _reportNetWorthFind = reportNetWorthFind {
    find = Command0(_find);
  }

  ReportNetWorthEntity? _report;
  ReportNetWorthHistoryPeriodEnum _historyPeriod = ReportNetWorthHistoryPeriodEnum.oneYear;
  ReportNetWorthProjectionPeriodEnum _projectionPeriod = ReportNetWorthProjectionPeriodEnum.sixMonths;

  ReportNetWorthEntity? get report => _report;

  ReportNetWorthHistoryPeriodEnum get historyPeriod => _historyPeriod;

  ReportNetWorthProjectionPeriodEnum get projectionPeriod => _projectionPeriod;

  Future<void> applyFilters({required ReportNetWorthHistoryPeriodEnum historyPeriod, required ReportNetWorthProjectionPeriodEnum projectionPeriod}) async {
    if (find.running || (historyPeriod == _historyPeriod && projectionPeriod == _projectionPeriod)) return;

    _historyPeriod = historyPeriod;
    _projectionPeriod = projectionPeriod;

    await find.execute();
  }

  Future<void> _find() async {
    _report = await _reportNetWorthFind.find(historyPeriod: _historyPeriod, projectionPeriod: _projectionPeriod);
  }
}
