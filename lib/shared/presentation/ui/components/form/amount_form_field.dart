import 'package:finan_master_app/shared/extensions/double_extension.dart';
import 'package:finan_master_app/shared/extensions/string_extension.dart';
import 'package:finan_master_app/shared/presentation/mixins/theme_context.dart';
import 'package:finan_master_app/shared/presentation/ui/app_locale.dart';
import 'package:finan_master_app/shared/presentation/ui/components/dialog/calculator/calculator_dialog.dart';
import 'package:finan_master_app/shared/presentation/ui/components/form/mask/mask_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// Campo de valor monetário com acesso à calculadora.
class AmountFormField extends StatefulWidget {
  final String label;
  final TextEditingController? controller;
  final double? initialValue;
  final FormFieldValidator<String>? validator;
  final ValueChanged<double>? onSaved;
  final TextInputAction? textInputAction;
  final AutovalidateMode? autovalidateMode;
  final bool autofocus;
  final bool enabled;

  const AmountFormField({
    Key? key,
    required this.label,
    this.controller,
    this.initialValue,
    this.validator,
    this.onSaved,
    this.textInputAction,
    this.autovalidateMode,
    this.autofocus = false,
    this.enabled = true,
  })  : assert(controller == null || initialValue == null),
        super(key: key);

  @override
  State<AmountFormField> createState() => _AmountFormFieldState();
}

class _AmountFormFieldState extends State<AmountFormField> with ThemeContext {
  late final TextEditingController controller = widget.controller ?? TextEditingController(text: widget.initialValue?.moneyWithoutSymbol);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        label: Text(widget.label),
        prefixText: NumberFormat.simpleCurrency(locale: R.locale.toString()).currencySymbol,
        suffixIcon: IconButton(
          tooltip: strings.calculator,
          icon: const Icon(Icons.calculate_outlined),
          onPressed: widget.enabled ? openCalculator : null,
        ),
      ),
      validator: widget.validator,
      autovalidateMode: widget.autovalidateMode,
      autofocus: widget.autofocus,
      keyboardType: TextInputType.number,
      textInputAction: widget.textInputAction,
      enabled: widget.enabled,
      onSaved: (String? value) => widget.onSaved?.call((value ?? '').moneyToDouble() ?? 0),
      inputFormatters: [FilteringTextInputFormatter.digitsOnly, MaskInputFormatter.currency()],
    );
  }

  Future<void> openCalculator() async {
    FocusScope.of(context).unfocus();

    final double? result = await CalculatorDialog.show(context: context, title: widget.label, initialValue: controller.text.moneyToDouble() ?? 0);
    if (result == null || !mounted) return;

    controller.text = result.moneyWithoutSymbol;
  }

  @override
  void dispose() {
    if (widget.controller == null) controller.dispose();
    super.dispose();
  }
}
