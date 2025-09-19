import 'package:flutter/material.dart';

import '../../../../core/constants/api_constants.dart';

class ChartTypeToggle extends StatelessWidget {
  final ChartType selectedChartType;
  final ValueChanged<ChartType> onTypeChanged;

  const ChartTypeToggle({
    super.key,
    required this.selectedChartType,
    required this.onTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<ChartType>(
      segments: const [
        ButtonSegment(value: ChartType.hba1c, label: Text('HbA1c')),
        ButtonSegment(value: ChartType.weight, label: Text('Weight')),
      ],
      selected: <ChartType>{selectedChartType},
      onSelectionChanged: (Set<ChartType> newSelection) {
        if (newSelection.isNotEmpty) {
          onTypeChanged(newSelection.first);
        }
      },
    );
  }
}
