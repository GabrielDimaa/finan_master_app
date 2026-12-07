import 'package:finan_master_app/shared/presentation/ui/app_locale.dart';

enum ReportNetWorthProjectionPeriodEnum {
  threeMonths(3),
  sixMonths(6),
  oneYear(12);

  final int months;

  const ReportNetWorthProjectionPeriodEnum(this.months);
}

extension ReportNetWorthProjectionPeriodEnumExtension on ReportNetWorthProjectionPeriodEnum {
  String get description => switch (this) {
        ReportNetWorthProjectionPeriodEnum.threeMonths => R.strings.nMonths(3),
        ReportNetWorthProjectionPeriodEnum.sixMonths => R.strings.nMonths(6),
        ReportNetWorthProjectionPeriodEnum.oneYear => R.strings.nYears(1),
      };
}
