import 'package:finan_master_app/features/reports/domain/entities/report_net_worth_entity.dart';
import 'package:finan_master_app/features/reports/domain/enums/report_net_worth_history_period_enum.dart';
import 'package:finan_master_app/features/reports/domain/enums/report_net_worth_projection_period_enum.dart';

abstract interface class IReportNetWorthFind {
  Future<ReportNetWorthEntity> find({required ReportNetWorthHistoryPeriodEnum historyPeriod, required ReportNetWorthProjectionPeriodEnum projectionPeriod});
}
