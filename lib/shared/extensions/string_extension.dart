import 'package:finan_master_app/shared/presentation/ui/app_locale.dart';
import 'package:intl/intl.dart';

extension StringExtension on String {
  int? toColor() => int.tryParse("0xFF$this");

  double? moneyToDouble() => NumberFormat.decimalPattern(R.locale.toString()).tryParse(this)?.toDouble();

  String capitalizeFirstLetter() {
    if (isEmpty) return this;

    return substring(0, 1).toUpperCase() + substring(1);
  }
}
