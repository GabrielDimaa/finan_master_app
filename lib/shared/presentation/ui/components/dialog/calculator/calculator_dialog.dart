import 'package:finan_master_app/shared/extensions/double_extension.dart';
import 'package:finan_master_app/shared/presentation/mixins/theme_context.dart';
import 'package:finan_master_app/shared/presentation/ui/app_locale.dart';
import 'package:finan_master_app/shared/presentation/ui/components/dialog/calculator/calculator_button.dart';
import 'package:finan_master_app/shared/presentation/ui/components/dialog/calculator/classes/calculator.dart';
import 'package:finan_master_app/shared/presentation/ui/components/dialog/calculator/enums/calculator_operator.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class CalculatorDialog extends StatefulWidget {
  final String title;
  final double initialValue;

  const CalculatorDialog._({Key? key, required this.title, required this.initialValue}) : super(key: key);

  static Future<double?> show({required BuildContext context, required String title, required double initialValue}) async {
    return await showDialog<double?>(
      context: context,
      useSafeArea: false,
      builder: (_) => CalculatorDialog._(title: title, initialValue: initialValue),
    );
  }

  @override
  State<CalculatorDialog> createState() => _CalculatorDialogState();
}

class _CalculatorDialogState extends State<CalculatorDialog> with ThemeContext {
  static const double gap = 8;

  late final Calculator calculator = Calculator(widget.initialValue);

  final String decimalSeparator = NumberFormat.decimalPattern(R.locale.toString()).symbols.DECIMAL_SEP;
  final String currencySymbol = NumberFormat.simpleCurrency(locale: R.locale.toString()).currencySymbol;

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: context.pop,
            tooltip: strings.close,
            icon: const Icon(Icons.close_outlined),
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: LayoutBuilder(
              builder: (_, constraints) {
                // As teclas encolhem em telas baixas; abaixo do mínimo, o conteúdo rola.
                final Size size = Size((constraints.maxWidth - gap * 3) / 4, ((constraints.maxHeight - 200) / 6).clamp(48, 72));

                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            Text(widget.title, style: textTheme.titleLarge),
                            Semantics(
                              liveRegion: true,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: calculator.result == null
                                    ? Text(strings.invalidValue, style: textTheme.headlineLarge?.copyWith(color: colorScheme.error))
                                    : Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(text: '$currencySymbol ', style: textTheme.titleLarge?.copyWith(color: colorScheme.onSurfaceVariant)),
                                            TextSpan(text: calculator.result?.moneyWithoutSymbol, style: textTheme.displayMedium?.copyWith(color: colorScheme.onSurface)),
                                          ],
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          spacing: 24,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(calculator.expression.replaceAll('.', decimalSeparator), style: textTheme.headlineLarge?.copyWith(color: colorScheme.onSurfaceVariant)),
                            ),
                            _buildKeyboard(size),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKeyboard(Size size) {
    final Size wide = Size(size.width * 2 + gap, size.height);
    final Size tall = Size(size.width, size.height * 2 + gap);

    final double? result = calculator.result;

    return Column(
      spacing: gap,
      children: [
        Row(
          spacing: gap,
          children: [
            _buildActionKey(size, const Text('AC'), calculator.clear),
            _buildActionKey(size, const Text('%'), calculator.percent),
            _buildActionKey(wide, Icon(Icons.backspace_outlined, semanticLabel: strings.erase), calculator.backspace),
          ],
        ),
        Row(
          spacing: gap,
          children: [
            for (final operator in [CalculatorOperator.divide, CalculatorOperator.multiply, CalculatorOperator.subtract, CalculatorOperator.add]) _buildActionKey(size, Text(operator.symbol), () => calculator.operator(operator)),
          ],
        ),
        Row(
          spacing: gap,
          children: [
            Column(
              spacing: gap,
              children: [
                for (final row in const [
                  [7, 8, 9],
                  [4, 5, 6],
                  [1, 2, 3]
                ])
                  Row(
                    spacing: gap,
                    children: [for (final digit in row) _buildNumberKey(size, '$digit', () => calculator.digit(digit))],
                  ),
                Row(
                  spacing: gap,
                  children: [
                    _buildNumberKey(wide, '0', () => calculator.digit(0)),
                    _buildNumberKey(size, decimalSeparator, calculator.decimalSeparator),
                  ],
                ),
              ],
            ),
            Column(
              spacing: gap,
              children: [
                _buildActionKey(tall, const Text('='), calculator.equals),
                CalculatorButton(
                  size: tall,
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  onPressed: result == null ? null : () => context.pop(result),
                  child: Icon(Icons.check_outlined, size: 32, semanticLabel: strings.confirm),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNumberKey(Size size, String label, VoidCallback action) {
    return CalculatorButton(
      size: size,
      backgroundColor: colorScheme.surfaceContainerHigh,
      foregroundColor: colorScheme.onSurface,
      onPressed: () => setState(action),
      child: Text(label),
    );
  }

  Widget _buildActionKey(Size size, Widget child, VoidCallback action) {
    return CalculatorButton(
      size: size,
      backgroundColor: colorScheme.secondaryContainer,
      foregroundColor: colorScheme.onSecondaryContainer,
      onPressed: () => setState(action),
      child: child,
    );
  }
}
