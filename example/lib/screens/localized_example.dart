import 'package:flutter/material.dart';
import 'package:modern_date_picker/modern_date_picker.dart';

/// Demonstrates localization with custom labels.
class LocalizedExample extends StatefulWidget {
  const LocalizedExample({super.key});

  @override
  State<LocalizedExample> createState() => _LocalizedExampleState();
}

class _LocalizedExampleState extends State<LocalizedExample> {
  DateTime? _selectedDate;
  _LocaleOption _selectedLocale = _LocaleOption.english;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Localization'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info card
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      Icons.translate,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Customize weekday labels, month names, and button text for any language.',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Locale selector
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Language',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _LocaleOption.values.map((locale) {
                        return ChoiceChip(
                          avatar: Text(locale.flag),
                          label: Text(locale.label),
                          selected: _selectedLocale == locale,
                          onSelected: (_) {
                            setState(() {
                              _selectedLocale = locale;
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Labels preview
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Labels Preview',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    _LabelRow(
                      label: 'Weekdays',
                      value: _selectedLocale.weekDays.join(' '),
                    ),
                    const Divider(),
                    _LabelRow(
                      label: 'Months',
                      value: '${_selectedLocale.months.take(4).join(', ')}...',
                    ),
                    const Divider(),
                    _LabelRow(
                      label: 'Cancel',
                      value: _selectedLocale.cancelLabel,
                    ),
                    _LabelRow(
                      label: 'Select',
                      value: _selectedLocale.selectLabel,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Open picker button
            FilledButton.icon(
              onPressed: _showDatePicker,
              icon: const Icon(Icons.calendar_month),
              label: Text('${_selectedLocale.selectLabel} (${_selectedLocale.label})'),
            ),
            const SizedBox(height: 16),

            if (_selectedDate != null)
              Card(
                color: Theme.of(context).colorScheme.secondaryContainer,
                child: ListTile(
                  leading: Icon(
                    Icons.check_circle,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  title: Text(_selectedLocale.selectedLabel),
                  subtitle: Text(_formatDate(_selectedDate!, _selectedLocale)),
                ),
              ),
            const SizedBox(height: 24),

            // Code example
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Code Example',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const SelectableText(
                        '''final date = await CustomDatePickerDialog.show(
  context: context,
  initialDate: DateTime.now(),
  weekDayLabels: ['Do', 'Lu', 'Ma', 'Mi', 'Ju', 'Vi', 'Sa'],
  monthLabels: [
    'Enero', 'Febrero', 'Marzo', 'Abril',
    'Mayo', 'Junio', 'Julio', 'Agosto',
    'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
  ],
  cancelLabel: 'Cancelar',
  selectLabel: 'Seleccionar',
);''',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showDatePicker() async {
    final date = await CustomDatePickerDialog.show(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      weekDayLabels: _selectedLocale.weekDays,
      monthLabels: _selectedLocale.months,
      cancelLabel: _selectedLocale.cancelLabel,
      selectLabel: _selectedLocale.selectLabel,
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  String _formatDate(DateTime date, _LocaleOption locale) {
    return '${locale.months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

class _LabelRow extends StatelessWidget {
  final String label;
  final String value;

  const _LabelRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

enum _LocaleOption {
  english(
    'English',
    '\u{1F1FA}\u{1F1F8}',
    ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa'],
    ['January', 'February', 'March', 'April', 'May', 'June',
     'July', 'August', 'September', 'October', 'November', 'December'],
    'Cancel',
    'Select',
    'Selected Date',
  ),
  spanish(
    'Spanish',
    '\u{1F1EA}\u{1F1F8}',
    ['Do', 'Lu', 'Ma', 'Mi', 'Ju', 'Vi', 'Sa'],
    ['Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
     'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'],
    'Cancelar',
    'Seleccionar',
    'Fecha Seleccionada',
  ),
  french(
    'French',
    '\u{1F1EB}\u{1F1F7}',
    ['Di', 'Lu', 'Ma', 'Me', 'Je', 'Ve', 'Sa'],
    ['Janvier', 'Fevrier', 'Mars', 'Avril', 'Mai', 'Juin',
     'Juillet', 'Aout', 'Septembre', 'Octobre', 'Novembre', 'Decembre'],
    'Annuler',
    'Valider',
    'Date Selectionnee',
  ),
  german(
    'German',
    '\u{1F1E9}\u{1F1EA}',
    ['So', 'Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa'],
    ['Januar', 'Februar', 'Marz', 'April', 'Mai', 'Juni',
     'Juli', 'August', 'September', 'Oktober', 'November', 'Dezember'],
    'Abbrechen',
    'Auswahlen',
    'Ausgewahltes Datum',
  ),
  chinese(
    'Chinese',
    '\u{1F1E8}\u{1F1F3}',
    ['\u65E5', '\u4E00', '\u4E8C', '\u4E09', '\u56DB', '\u4E94', '\u516D'],
    ['\u4E00\u6708', '\u4E8C\u6708', '\u4E09\u6708', '\u56DB\u6708',
     '\u4E94\u6708', '\u516D\u6708', '\u4E03\u6708', '\u516B\u6708',
     '\u4E5D\u6708', '\u5341\u6708', '\u5341\u4E00\u6708', '\u5341\u4E8C\u6708'],
    '\u53D6\u6D88',
    '\u786E\u5B9A',
    '\u5DF2\u9009\u65E5\u671F',
  ),
  japanese(
    'Japanese',
    '\u{1F1EF}\u{1F1F5}',
    ['\u65E5', '\u6708', '\u706B', '\u6C34', '\u6728', '\u91D1', '\u571F'],
    ['1\u6708', '2\u6708', '3\u6708', '4\u6708', '5\u6708', '6\u6708',
     '7\u6708', '8\u6708', '9\u6708', '10\u6708', '11\u6708', '12\u6708'],
    '\u30AD\u30E3\u30F3\u30BB\u30EB',
    '\u9078\u629E',
    '\u9078\u629E\u3057\u305F\u65E5\u4ED8',
  );

  final String label;
  final String flag;
  final List<String> weekDays;
  final List<String> months;
  final String cancelLabel;
  final String selectLabel;
  final String selectedLabel;

  const _LocaleOption(
    this.label,
    this.flag,
    this.weekDays,
    this.months,
    this.cancelLabel,
    this.selectLabel,
    this.selectedLabel,
  );
}
