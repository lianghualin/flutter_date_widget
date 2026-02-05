import 'package:flutter/material.dart';
import 'date_picker_theme.dart';
import 'month_year_picker_dialog.dart';

/// A beautiful, customizable date picker dialog.
///
/// Features:
/// - Modern calendar UI with smooth navigation
/// - Month/year quick selector
/// - Today highlighting
/// - Date range constraints
/// - Dark/light theme support
class CustomDatePickerDialog extends StatefulWidget {
  /// The initially selected date.
  final DateTime initialDate;

  /// The earliest selectable date.
  final DateTime firstDate;

  /// The latest selectable date.
  final DateTime lastDate;

  /// Theme configuration for the dialog.
  final CustomDatePickerTheme? theme;

  /// Custom weekday labels (starting from Sunday).
  final List<String>? weekDayLabels;

  /// Custom month labels.
  final List<String>? monthLabels;

  /// Label for the cancel button.
  final String cancelLabel;

  /// Label for the select button.
  final String selectLabel;

  const CustomDatePickerDialog({
    super.key,
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
    this.theme,
    this.weekDayLabels,
    this.monthLabels,
    this.cancelLabel = 'Cancel',
    this.selectLabel = 'Select',
  });

  /// Show the dialog and return the selected date.
  static Future<DateTime?> show({
    required BuildContext context,
    required DateTime initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    CustomDatePickerTheme? theme,
    List<String>? weekDayLabels,
    List<String>? monthLabels,
    String cancelLabel = 'Cancel',
    String selectLabel = 'Select',
  }) {
    return showDialog<DateTime>(
      context: context,
      builder: (context) => CustomDatePickerDialog(
        initialDate: initialDate,
        firstDate: firstDate ?? DateTime(1900),
        lastDate: lastDate ?? DateTime(2100),
        theme: theme,
        weekDayLabels: weekDayLabels,
        monthLabels: monthLabels,
        cancelLabel: cancelLabel,
        selectLabel: selectLabel,
      ),
    );
  }

  @override
  State<CustomDatePickerDialog> createState() => _CustomDatePickerDialogState();
}

class _CustomDatePickerDialogState extends State<CustomDatePickerDialog> {
  late DateTime _selectedDate;
  late DateTime _displayedMonth;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _displayedMonth = DateTime(widget.initialDate.year, widget.initialDate.month);
  }

  CustomDatePickerTheme get _theme =>
      widget.theme ??
      CustomDatePickerTheme.fromBrightness(
        Theme.of(context).brightness,
      );

  List<String> get _weekDays =>
      widget.weekDayLabels ?? ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'];

  List<String> get _months =>
      widget.monthLabels ??
      [
        'January', 'February', 'March', 'April', 'May', 'June',
        'July', 'August', 'September', 'October', 'November', 'December'
      ];

  void _previousMonth() {
    setState(() {
      _displayedMonth = DateTime(_displayedMonth.year, _displayedMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _displayedMonth = DateTime(_displayedMonth.year, _displayedMonth.month + 1);
    });
  }

  void _selectDate(DateTime date) {
    if (date.isBefore(widget.firstDate) || date.isAfter(widget.lastDate)) return;
    setState(() {
      _selectedDate = date;
    });
  }

  List<DateTime?> _getDaysInMonth() {
    final firstDayOfMonth = DateTime(_displayedMonth.year, _displayedMonth.month, 1);
    final lastDayOfMonth = DateTime(_displayedMonth.year, _displayedMonth.month + 1, 0);
    final daysInMonth = lastDayOfMonth.day;
    final startWeekday = firstDayOfMonth.weekday % 7;

    final days = <DateTime?>[];

    // Add empty slots for days before the first day
    for (int i = 0; i < startWeekday; i++) {
      days.add(null);
    }

    // Add the days of the month
    for (int day = 1; day <= daysInMonth; day++) {
      days.add(DateTime(_displayedMonth.year, _displayedMonth.month, day));
    }

    return days;
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return _isSameDay(date, now);
  }

  @override
  Widget build(BuildContext context) {
    final theme = _theme;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 320,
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
            // Header with month/year and navigation
            _buildHeader(theme),
            const SizedBox(height: 16),

            // Weekday labels
            _buildWeekdayLabels(theme),
            const SizedBox(height: 8),

            // Calendar grid
            _buildCalendarGrid(theme),
            const SizedBox(height: 20),

            // Action buttons
            _buildActions(theme),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(CustomDatePickerTheme theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Month/Year selector
        InkWell(
          onTap: () => _showMonthYearPicker(theme),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                Text(
                  '${_months[_displayedMonth.month - 1]} ${_displayedMonth.year}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.keyboard_arrow_down, size: 20, color: theme.mutedColor),
              ],
            ),
          ),
        ),

        // Navigation arrows
        Row(
          children: [
            _buildNavButton(theme, Icons.chevron_left, _previousMonth),
            const SizedBox(width: 4),
            _buildNavButton(theme, Icons.chevron_right, _nextMonth),
          ],
        ),
      ],
    );
  }

  Widget _buildNavButton(CustomDatePickerTheme theme, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: theme.hoverColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 20, color: theme.textColor),
      ),
    );
  }

  Widget _buildWeekdayLabels(CustomDatePickerTheme theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: _weekDays.map((day) {
        return SizedBox(
          width: 36,
          child: Center(
            child: Text(
              day,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: theme.mutedColor,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCalendarGrid(CustomDatePickerTheme theme) {
    final days = _getDaysInMonth();
    final rows = <Widget>[];

    for (int i = 0; i < days.length; i += 7) {
      var weekDays = days.sublist(i, (i + 7).clamp(0, days.length));
      // Pad incomplete weeks with nulls to maintain alignment
      while (weekDays.length < 7) {
        weekDays = [...weekDays, null];
      }
      rows.add(_buildWeekRow(theme, weekDays));
    }

    return Column(children: rows);
  }

  Widget _buildWeekRow(CustomDatePickerTheme theme, List<DateTime?> days) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: days.map((date) => _buildDayCell(theme, date)).toList(),
      ),
    );
  }

  Widget _buildDayCell(CustomDatePickerTheme theme, DateTime? date) {
    if (date == null) {
      return const SizedBox(width: 36, height: 36);
    }

    final isSelected = _isSameDay(date, _selectedDate);
    final isToday = _isToday(date);
    final isDisabled =
        date.isBefore(widget.firstDate) || date.isAfter(widget.lastDate);

    return InkWell(
      onTap: isDisabled ? null : () => _selectDate(date),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: isSelected
              ? theme.accentColor
              : isToday
                  ? theme.accentColor.withValues(alpha: 0.1)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isToday && !isSelected
              ? Border.all(color: theme.accentColor, width: 1)
              : null,
        ),
        child: Center(
          child: Text(
            date.day.toString(),
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected || isToday ? FontWeight.w600 : FontWeight.normal,
              color: isDisabled
                  ? theme.mutedColor.withValues(alpha: 0.5)
                  : isSelected
                      ? Colors.white
                      : theme.textColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActions(CustomDatePickerTheme theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: theme.mutedColor,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
          child: Text(widget.cancelLabel),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, _selectedDate),
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.accentColor,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(widget.selectLabel),
        ),
      ],
    );
  }

  void _showMonthYearPicker(CustomDatePickerTheme theme) {
    showDialog(
      context: context,
      builder: (context) => MonthYearPickerDialog(
        selectedDate: _displayedMonth,
        theme: theme,
        onSelect: (date) {
          setState(() {
            _displayedMonth = date;
          });
        },
      ),
    );
  }
}
