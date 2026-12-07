import 'package:finan_master_app/shared/presentation/mixins/theme_context.dart';
import 'package:finan_master_app/shared/presentation/ui/components/spacing.dart';
import 'package:flutter/material.dart';

class ReportNetWorthPeriodFilter<T> extends StatefulWidget {
  final String label;
  final List<T> values;
  final T selected;
  final String Function(T value) labelOf;
  final ValueChanged<T> onSelected;

  const ReportNetWorthPeriodFilter({super.key, required this.label, required this.values, required this.selected, required this.labelOf, required this.onSelected});

  @override
  State<ReportNetWorthPeriodFilter<T>> createState() => _ReportNetWorthPeriodFilterState<T>();
}

class _ReportNetWorthPeriodFilterState<T> extends State<ReportNetWorthPeriodFilter<T>> with ThemeContext {
  late T selected = widget.selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.label),
        const Spacing.y(),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.values.map((value) {
            return Theme(
              data: theme.copyWith(canvasColor: Colors.transparent),
              child: FilterChip(
                selected: selected == value,
                backgroundColor: Colors.transparent,
                label: Text(widget.labelOf(value)),
                onSelected: (_) {
                  setState(() => selected = value);
                  widget.onSelected(value);
                },
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
