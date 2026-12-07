import 'package:finan_master_app/shared/presentation/ui/app_locale.dart';

enum ReportNetWorthHistoryPeriodEnum {
  threeMonths(3),
  sixMonths(6),
  oneYear(12),
  twoYears(24),
  all(null);

  final int? months;

  const ReportNetWorthHistoryPeriodEnum(this.months);
}

extension ReportNetWorthHistoryPeriodEnumExtension on ReportNetWorthHistoryPeriodEnum {
  String get description => switch (this) {
    ReportNetWorthHistoryPeriodEnum.threeMonths => R.strings.nMonths(3),
    ReportNetWorthHistoryPeriodEnum.sixMonths => R.strings.nMonths(6),
    ReportNetWorthHistoryPeriodEnum.oneYear => R.strings.nYears(1),
    ReportNetWorthHistoryPeriodEnum.twoYears => R.strings.nYears(2),
    ReportNetWorthHistoryPeriodEnum.all => R.strings.allPeriod,
  };
}