import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final Size size;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback? onPressed;
  final Widget child;

  const CalculatorButton({super.key, required this.size, required this.backgroundColor, required this.foregroundColor, this.onPressed, required this.child});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return FilledButton(
      style: FilledButton.styleFrom(
        fixedSize: size,
        minimumSize: Size.zero,
        padding: EdgeInsets.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.standard,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
        textStyle: textTheme.headlineSmall,
        iconSize: 24,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        disabledBackgroundColor: colorScheme.surfaceContainerHigh,
        disabledForegroundColor: colorScheme.outline,
      ),
      onPressed: onPressed,
      child: child,
    );
  }
}
