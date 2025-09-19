import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../domain/entity/response_entity/prediction_chart_response_entity.dart';

/// Chart to display actual vs predicted values with one data point per month
class PredictionLineChart extends StatefulWidget {
  final List<PredictionEntity> offTreatmentData;
  final List<PredictionEntity> onTreatmentOralData;
  final List<PredictionEntity> onTreatmentInjectableData;
  final Function(int index) onPointTap;
  final Color offTreatmentColor;
  final Color onTreatmentOralColor;
  final Color onTreatmentInjectableColor;
  final double minY;
  final double maxY;
  final double interval;
  final String startDate;
  final String type;

  const PredictionLineChart({
    super.key,
    required this.offTreatmentData,
    required this.onTreatmentOralData,
    required this.onTreatmentInjectableData,
    required this.onPointTap,
    required this.offTreatmentColor,
    required this.onTreatmentOralColor,
    required this.onTreatmentInjectableColor,
    required this.minY,
    required this.maxY,
    required this.interval,
    required this.startDate,
    required this.type,
  });

  @override
  State<PredictionLineChart> createState() => _PredictionLineChartState();
}

class _PredictionLineChartState extends State<PredictionLineChart>
    with SingleTickerProviderStateMixin {
  late ZoomPanBehavior _zoomPanBehavior;
  late TooltipBehavior _tooltipBehavior;

  // Month names for x-axis labels
  final List<String> _monthNames = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  // Starting date
  late DateTime _startDate;

  // Processed data with one point per month
  List<MonthlyPredictionEntity> _monthlyOffTreatmentData = [];
  List<MonthlyPredictionEntity> _monthlyOnTreatmentOralData = [];
  List<MonthlyPredictionEntity> _monthlyOnTreatmentInjectableData = [];

  // Map to store week number to date mapping
  late Map<int, DateTime> _weekToDateMap;

  @override
  void initState() {
    super.initState();

    // Parse the startDate from ISO string format
    _startDate = DateTime.parse(widget.startDate);

    // Create the week to date mapping
    _createWeekToDateMapping();

    // Initialize behaviors
    _zoomPanBehavior = ZoomPanBehavior(
      enablePanning: true,
      enablePinching: true,
      zoomMode: ZoomMode.x,
    );
    _tooltipBehavior = TooltipBehavior(
      enable: true,
      activationMode: ActivationMode.singleTap,
      tooltipPosition: TooltipPosition.pointer,
      builder: (dynamic data, dynamic point, dynamic series, int pointIndex,
          int seriesIndex) {
        if (data is MonthlyPredictionEntity) {
          return Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
              boxShadow: [
                BoxShadow(color: Colors.grey.withOpacity(0.5), blurRadius: 2)
              ],
            ),
            child: Text(
              '${data.monthLabel}: ${data.value.toStringAsFixed(1)}',
              style: const TextStyle(color: Colors.black87, fontSize: 11),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
    _processData();
  }

  /// Create a mapping of week number to calendar date
  void _createWeekToDateMapping() {
    _weekToDateMap = {};

    // Start with exact start date the user selected
    DateTime currentDate = _startDate;

    // Map weeks to actual calendar dates
    for (int weekNum = 0; weekNum < 53; weekNum++) {
      _weekToDateMap[weekNum] = currentDate;

      // Move to next week (7 days later)
      currentDate = currentDate.add(const Duration(days: 7));
    }
  }

  @override
  void didUpdateWidget(PredictionLineChart oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update the starting date if changed
    if (widget.startDate != oldWidget.startDate) {
      // Parse the new start date
      _startDate = DateTime.parse(widget.startDate);

      // Recreate week to date mapping
      _createWeekToDateMapping();
    }

    // Only recalculate if data has changed
    if (widget.offTreatmentData != oldWidget.offTreatmentData ||
        widget.onTreatmentOralData != oldWidget.onTreatmentOralData ||
        widget.onTreatmentInjectableData != oldWidget.onTreatmentInjectableData ||
        widget.startDate != oldWidget.startDate) {
      _processData();
    }
  }

  /// Process data to extract exactly one data point per month for 13 months
  void _processData() {
    // Clear previous monthly data
    _monthlyOffTreatmentData = [];
    _monthlyOnTreatmentOralData = [];
    _monthlyOnTreatmentInjectableData = [];
    // Generate expected list of 13 months from start date
    List<DateTime> targetMonths = _generateTargetMonths();

    // Process actual data to get one point per month
    _processMonthlyDataFixed(
        widget.offTreatmentData, _monthlyOffTreatmentData, targetMonths);
    _processMonthlyDataFixed(
        widget.onTreatmentOralData, _monthlyOnTreatmentOralData, targetMonths);
    _processMonthlyDataFixed(
        widget.onTreatmentInjectableData, _monthlyOnTreatmentInjectableData, targetMonths);
  }

  /// Generate list of target months (13 months from start date)
  List<DateTime> _generateTargetMonths() {
    List<DateTime> months = [];
    DateTime currentMonth = DateTime(_startDate.year, _startDate.month, 1);

    // Generate 13 months (including start month)
    for (int i = 0; i < 13; i++) {
      months.add(currentMonth);

      // Move to next month
      if (currentMonth.month == 12) {
        currentMonth = DateTime(currentMonth.year + 1, 1, 1);
      } else {
        currentMonth = DateTime(currentMonth.year, currentMonth.month + 1, 1);
      }
    }

    return months;
  }

  /// Process raw data to extract exactly one point per month for 13 months
  /// Ensures 0th value is always the first data point
  void _processMonthlyDataFixed(List<PredictionEntity> rawData,
      List<MonthlyPredictionEntity> monthlyData,
      List<DateTime> targetMonths) {
    // Skip if no data
    if (rawData.isEmpty) return;

    // Create a map of available data points by week number for quick lookup
    Map<int, PredictionEntity> dataByWeek = {};
    for (var entity in rawData) {
      dataByWeek[entity.time] = entity;
    }

    // Process each target month to ensure we get exactly 13 points
    for (int monthIndex = 0; monthIndex < targetMonths.length; monthIndex++) {
      DateTime targetMonth = targetMonths[monthIndex];
      String monthLabel = "${_monthNames[targetMonth.month - 1]} ${targetMonth
          .year}";

      PredictionEntity? selectedEntity;
      int selectedWeek = 0;

      if (monthIndex == 0) {
        // For the first month, always use week 0 if available
        selectedEntity = dataByWeek[0];
        selectedWeek = 0;
      } else {
        // For subsequent months, find the best data point

        // Calculate the expected week number for this month
        // (approximately 4.33 weeks per month)
        int expectedWeekForMonth = (monthIndex * 4.33).round();

        // Look for data points around the expected week
        List<int> candidateWeeks = [];

        // Search in a range around the expected week
        for (int offset = -2; offset <= 2; offset++) {
          int candidateWeek = expectedWeekForMonth + offset;
          if (candidateWeek >= 0 && dataByWeek.containsKey(candidateWeek)) {
            candidateWeeks.add(candidateWeek);
          }
        }

        // If no candidates found in the immediate range, expand search
        if (candidateWeeks.isEmpty) {
          for (int week in dataByWeek.keys) {
            if (week > (monthIndex - 1) * 4) { // Ensure we don't go backwards
              candidateWeeks.add(week);
            }
          }
          candidateWeeks.sort(); // Sort to get the earliest suitable week
        }

        if (candidateWeeks.isNotEmpty) {
          // Select the week closest to our expected position
          selectedWeek = candidateWeeks.reduce((a, b) {
            return (a - expectedWeekForMonth).abs() <
                (b - expectedWeekForMonth).abs() ? a : b;
          });
          selectedEntity = dataByWeek[selectedWeek];
        }
      }

      // If we still don't have an entity, use the closest available one
      if (selectedEntity == null && dataByWeek.isNotEmpty) {
        // Find the closest week to our expected position
        int expectedWeek = (monthIndex * 4.33).round();
        int closestWeek = dataByWeek.keys.reduce((a, b) {
          return (a - expectedWeek).abs() < (b - expectedWeek).abs() ? a : b;
        });
        selectedEntity = dataByWeek[closestWeek];
        selectedWeek = closestWeek;
      }

      // Add the data point (there should always be one)
      if (selectedEntity != null) {
        DateTime pointDate = _weekToDateMap[selectedWeek] ??
            _startDate.add(Duration(days: 7 * selectedWeek));

        monthlyData.add(MonthlyPredictionEntity(
          value: selectedEntity.value,
          monthLabel: monthLabel,
          originalWeek: selectedWeek,
          date: pointDate,
        ));
      } else {
        // Fallback: create a data point with interpolated value
        // This should rarely happen if data is available
        double interpolatedValue = rawData.isNotEmpty
            ? rawData.first.value
            : 0.0;

        monthlyData.add(MonthlyPredictionEntity(
          value: interpolatedValue,
          monthLabel: monthLabel,
          originalWeek: monthIndex * 4, // Approximate week
          date: targetMonth,
        ));
      }
    }

    // Ensure we have exactly 13 data points
    assert(monthlyData.length ==
        13, 'Should always have exactly 13 data points');
  }

  bool _shouldShowLabel(int index, int totalPoints) {
    // Always show first label
    if (index == 0) return true;

    // Show labels at 4-month intervals: 0, 4, 8, 12 (if available)
    return index % 4 == 0;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SfCartesianChart(
          plotAreaBorderWidth: 0,
          key: ValueKey('monthly_prediction_chart_${widget.offTreatmentData.length}_${widget.onTreatmentOralData.length}_${widget.onTreatmentInjectableData.length}'),
          zoomPanBehavior: _zoomPanBehavior,
          tooltipBehavior: _tooltipBehavior,
          primaryXAxis: const CategoryAxis(
            majorGridLines: MajorGridLines(width: 1, color: Color(0xFFEEEEEE)),
            labelStyle: TextStyle(color: Colors.black, fontSize: 12),
            axisLine: AxisLine(width: 0.5),
            majorTickLines: MajorTickLines(size: 2),
            isVisible: true,
            labelRotation: 45,
          ),
          primaryYAxis: NumericAxis(
            minimum: widget.type == 'Blood Sugar' ? 2 : widget.minY,
            maximum: widget.type == 'Blood Sugar' ? 18 : widget.maxY,
            interval: widget.type == 'Blood Sugar' ? 2 : widget.interval,
            axisLine: const AxisLine(width: 0.5),
            majorTickLines: const MajorTickLines(size: 2),
            majorGridLines: const MajorGridLines(width: 1, color: Color(0xFFEEEEEE)),
            labelStyle: const TextStyle(color: Colors.grey, fontSize: 12),
            labelPosition: ChartDataLabelPosition.outside,
            labelAlignment: LabelAlignment.center,
          ),
          series: <CartesianSeries<MonthlyPredictionEntity, String>>[
            // Off Treatment data line
            LineSeries<MonthlyPredictionEntity, String>(
              key: const ValueKey('off_treatment_data_line'),
              dataSource: _monthlyOffTreatmentData,
              xValueMapper: (data, _) => data.monthLabel,
              yValueMapper: (data, _) => data.value,
              color: widget.offTreatmentColor,
              width: 2.5,
              markerSettings: MarkerSettings(
                isVisible: true,
                color: widget.offTreatmentColor,
                shape: DataMarkerType.circle,
              ),
              name: 'Off Treatment Data',
              enableTooltip: true,
              onPointTap: (ChartPointDetails args) {
                if (args.pointIndex != null && args.pointIndex! < _monthlyOffTreatmentData.length) {
                  widget.onPointTap(_monthlyOffTreatmentData[args.pointIndex!].originalWeek);
                }
              },
            ),
            // On Treatment Oral data line
            LineSeries<MonthlyPredictionEntity, String>(
              key: const ValueKey('on_treatment_oral_data_line'),
              dataSource: _monthlyOnTreatmentOralData,
              xValueMapper: (data, _) => data.monthLabel,
              yValueMapper: (data, _) => data.value,
              color: widget.onTreatmentOralColor,
              width: 2.5,
              markerSettings: MarkerSettings(
                isVisible: true,
                color: widget.onTreatmentOralColor,
                shape: DataMarkerType.circle,
              ),
              name: 'On Treatment Oral Data',
              enableTooltip: true,
              onPointTap: (ChartPointDetails args) {
                if (args.pointIndex != null && args.pointIndex! < _monthlyOnTreatmentOralData.length) {
                  widget.onPointTap(_monthlyOnTreatmentOralData[args.pointIndex!].originalWeek);
                }
              },
            ),
            // On Treatment Injectable data line
            LineSeries<MonthlyPredictionEntity, String>(
              key: const ValueKey('on_treatment_injectable_data_line'),
              dataSource: _monthlyOnTreatmentInjectableData,
              xValueMapper: (data, _) => data.monthLabel,
              yValueMapper: (data, _) => data.value,
              color: widget.onTreatmentInjectableColor,
              width: 2.5,
              markerSettings: MarkerSettings(
                isVisible: true,
                color: widget.onTreatmentInjectableColor,
                shape: DataMarkerType.circle,
              ),
              name: 'On Treatment Injectable Data',
              enableTooltip: true,
              onPointTap: (ChartPointDetails args) {
                if (args.pointIndex != null && args.pointIndex! < _monthlyOnTreatmentInjectableData.length) {
                  widget.onPointTap(_monthlyOnTreatmentInjectableData[args.pointIndex!].originalWeek);
                }
              },
            ),
          ],
        );
      },
    );
  }
}

/// Monthly data entity for chart display
class MonthlyPredictionEntity {
  final double value;
  final String monthLabel;
  final int originalWeek;
  final DateTime date;

  MonthlyPredictionEntity({
    required this.value,
    required this.monthLabel,
    required this.originalWeek,
    required this.date,
  });
}