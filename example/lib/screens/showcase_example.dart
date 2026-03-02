import 'package:flutter/material.dart';
import 'package:modern_date_picker/modern_date_picker.dart';

/// A showcase page displaying all widget variants in a 2-column wrap layout.
class ShowcaseExample extends StatelessWidget {
  const ShowcaseExample({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final examples = <_ShowcaseItem>[
      _ShowcaseItem(
        title: 'Basic',
        child: CustomDatePickerDialog(
          initialDate: now,
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
        ),
      ),
      _ShowcaseItem(
        title: 'Dark Theme',
        background: const Color(0xFF121212),
        child: CustomDatePickerDialog(
          initialDate: now,
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
          theme: CustomDatePickerTheme.dark,
        ),
      ),
      _ShowcaseItem(
        title: 'With Time Picker',
        child: CustomDatePickerDialog(
          initialDate: now,
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
          showTimePicker: true,
        ),
      ),
      _ShowcaseItem(
        title: 'Purple Accent',
        child: CustomDatePickerDialog(
          initialDate: now,
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
          theme: CustomDatePickerTheme.light.copyWith(
            accentColor: Colors.purple,
          ),
        ),
      ),
      _ShowcaseItem(
        title: 'Next 7 Days Only',
        child: CustomDatePickerDialog(
          initialDate: now,
          firstDate: now,
          lastDate: now.add(const Duration(days: 7)),
        ),
      ),
      _ShowcaseItem(
        title: 'Green Accent (Dark)',
        background: const Color(0xFF121212),
        child: CustomDatePickerDialog(
          initialDate: now,
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
          theme: CustomDatePickerTheme.dark.copyWith(
            accentColor: Colors.green,
          ),
        ),
      ),
      _ShowcaseItem(
        title: 'Chinese Labels',
        child: CustomDatePickerDialog(
          initialDate: now,
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
          weekDayLabels: const ['\u65E5', '\u4E00', '\u4E8C', '\u4E09', '\u56DB', '\u4E94', '\u516D'],
          monthLabels: const [
            '\u4E00\u6708', '\u4E8C\u6708', '\u4E09\u6708', '\u56DB\u6708',
            '\u4E94\u6708', '\u516D\u6708', '\u4E03\u6708', '\u516B\u6708',
            '\u4E5D\u6708', '\u5341\u6708', '\u5341\u4E00\u6708', '\u5341\u4E8C\u6708',
          ],
          cancelLabel: '\u53D6\u6D88',
          selectLabel: '\u786E\u5B9A',
        ),
      ),
      _ShowcaseItem(
        title: 'Japanese Labels',
        background: const Color(0xFF121212),
        child: CustomDatePickerDialog(
          initialDate: now,
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
          theme: CustomDatePickerTheme.dark.copyWith(
            accentColor: const Color(0xFFE91E63),
          ),
          weekDayLabels: const ['\u65E5', '\u6708', '\u706B', '\u6C34', '\u6728', '\u91D1', '\u571F'],
          monthLabels: const [
            '1\u6708', '2\u6708', '3\u6708', '4\u6708', '5\u6708', '6\u6708',
            '7\u6708', '8\u6708', '9\u6708', '10\u6708', '11\u6708', '12\u6708',
          ],
          cancelLabel: '\u30AD\u30E3\u30F3\u30BB\u30EB',
          selectLabel: '\u9078\u629E',
        ),
      ),
      _ShowcaseItem(
        title: 'Dark + Time Picker',
        background: const Color(0xFF121212),
        child: CustomDatePickerDialog(
          initialDate: now,
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
          theme: CustomDatePickerTheme.dark,
          showTimePicker: true,
        ),
      ),
      _ShowcaseItem(
        title: 'Orange Accent',
        child: CustomDatePickerDialog(
          initialDate: now,
          firstDate: DateTime(1900),
          lastDate: DateTime(2100),
          theme: CustomDatePickerTheme.light.copyWith(
            accentColor: Colors.deepOrange,
          ),
        ),
      ),
    ];

    // Pair items into rows of 2
    final rows = <Widget>[];
    for (int i = 0; i < examples.length; i += 2) {
      final left = examples[i];
      final right = i + 1 < examples.length ? examples[i + 1] : null;
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _ShowcaseCard(item: left)),
              const SizedBox(width: 8),
              Expanded(
                child: right != null
                    ? _ShowcaseCard(item: right)
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Showcase'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemCount: rows.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, index) => rows[index],
      ),
    );
  }
}

class _ShowcaseItem {
  final String title;
  final Widget child;
  final Color? background;

  const _ShowcaseItem({
    required this.title,
    required this.child,
    this.background,
  });
}

class _ShowcaseCard extends StatelessWidget {
  final _ShowcaseItem item;

  const _ShowcaseCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Title bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Text(
              item.title,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          // Widget preview — strip the Dialog shell via zero insetPadding
          Container(
            color: item.background ?? Colors.grey.shade100,
            child: Theme(
              data: Theme.of(context).copyWith(
                dialogTheme: const DialogThemeData(
                  insetPadding: EdgeInsets.zero,
                ),
              ),
              child: AbsorbPointer(
                child: MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaler: TextScaler.noScaling,
                  ),
                  child: item.child,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
