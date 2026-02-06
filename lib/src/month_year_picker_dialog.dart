import 'package:flutter/material.dart';
import 'date_picker_theme.dart';

/// A dialog for selecting month and year.
class MonthYearPickerDialog extends StatefulWidget {
  /// The initially selected date.
  final DateTime selectedDate;

  /// Theme configuration for the dialog.
  final CustomDatePickerTheme? theme;

  /// Callback when a month/year is selected.
  final ValueChanged<DateTime> onSelect;

  /// Custom short month labels.
  final List<String>? shortMonthLabels;

  /// Minimum selectable year.
  final int minYear;

  /// Maximum selectable year.
  final int maxYear;

  const MonthYearPickerDialog({
    super.key,
    required this.selectedDate,
    required this.onSelect,
    this.theme,
    this.shortMonthLabels,
    this.minYear = 1900,
    this.maxYear = 2100,
  });

  /// Show the dialog and return the selected date.
  static Future<DateTime?> show({
    required BuildContext context,
    required DateTime selectedDate,
    CustomDatePickerTheme? theme,
    int minYear = 1900,
    int maxYear = 2100,
  }) async {
    DateTime? result;
    await showDialog(
      context: context,
      builder: (context) => MonthYearPickerDialog(
        selectedDate: selectedDate,
        theme: theme,
        minYear: minYear,
        maxYear: maxYear,
        onSelect: (date) {
          result = date;
        },
      ),
    );
    return result;
  }

  @override
  State<MonthYearPickerDialog> createState() => _MonthYearPickerDialogState();
}

class _MonthYearPickerDialogState extends State<MonthYearPickerDialog> {
  late int _selectedYear;
  late int _selectedMonth;

  @override
  void initState() {
    super.initState();
    _selectedYear = widget.selectedDate.year;
    _selectedMonth = widget.selectedDate.month;
  }

  CustomDatePickerTheme get _theme =>
      widget.theme ??
      CustomDatePickerTheme.fromBrightness(
        Theme.of(context).brightness,
      );

  List<String> get _shortMonths =>
      widget.shortMonthLabels ??
      const [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];

  @override
  Widget build(BuildContext context) {
    final theme = _theme;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 280,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.backgroundColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Year selector
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.chevron_left, color: theme.textColor),
                  onPressed: _selectedYear > widget.minYear
                      ? () => setState(() => _selectedYear--)
                      : null,
                ),
                Text(
                  _selectedYear.toString(),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: theme.textColor,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.chevron_right, color: theme.textColor),
                  onPressed: _selectedYear < widget.maxYear
                      ? () => setState(() => _selectedYear++)
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Month grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.8,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                final month = index + 1;
                final isSelected = month == _selectedMonth;

                return InkWell(
                  onTap: () {
                    setState(() => _selectedMonth = month);
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? theme.accentColor : theme.hoverColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        _shortMonths[index],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.normal,
                          color: isSelected ? Colors.white : theme.textColor,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(foregroundColor: theme.mutedColor),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    widget.onSelect(DateTime(_selectedYear, _selectedMonth));
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.accentColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('OK'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
