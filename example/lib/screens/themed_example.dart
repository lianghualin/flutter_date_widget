import 'package:flutter/material.dart';
import 'package:modern_date_picker/modern_date_picker.dart';

/// Demonstrates custom theming options for the date picker.
class ThemedExample extends StatefulWidget {
  const ThemedExample({super.key});

  @override
  State<ThemedExample> createState() => _ThemedExampleState();
}

class _ThemedExampleState extends State<ThemedExample> {
  DateTime? _selectedDate;
  _ThemeOption _selectedTheme = _ThemeOption.auto;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Themes'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Theme selector
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select Theme',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _ThemeOption.values.map((theme) {
                        return ChoiceChip(
                          label: Text(theme.label),
                          selected: _selectedTheme == theme,
                          onSelected: (_) {
                            setState(() {
                              _selectedTheme = theme;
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

            // Preview button
            FilledButton.icon(
              onPressed: _showDatePicker,
              icon: const Icon(Icons.calendar_month),
              label: Text('Open ${_selectedTheme.label} Picker'),
            ),
            const SizedBox(height: 16),

            if (_selectedDate != null)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.check_circle),
                  title: const Text('Selected Date'),
                  subtitle: Text(_formatDate(_selectedDate!)),
                ),
              ),
            const SizedBox(height: 24),

            // Theme code examples
            ..._buildThemeCodeExamples(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildThemeCodeExamples() {
    return [
      _CodeCard(
        title: 'Light Theme',
        code: '''CustomDatePickerDialog.show(
  context: context,
  initialDate: DateTime.now(),
  theme: CustomDatePickerTheme.light,
);''',
      ),
      const SizedBox(height: 12),
      _CodeCard(
        title: 'Dark Theme',
        code: '''CustomDatePickerDialog.show(
  context: context,
  initialDate: DateTime.now(),
  theme: CustomDatePickerTheme.dark,
);''',
      ),
      const SizedBox(height: 12),
      _CodeCard(
        title: 'Custom Theme',
        code: '''CustomDatePickerDialog.show(
  context: context,
  initialDate: DateTime.now(),
  theme: CustomDatePickerTheme(
    backgroundColor: Colors.indigo.shade900,
    textColor: Colors.white,
    mutedColor: Colors.indigo.shade200,
    accentColor: Colors.amber,
    hoverColor: Colors.indigo.shade800,
  ),
);''',
      ),
    ];
  }

  Future<void> _showDatePicker() async {
    final date = await CustomDatePickerDialog.show(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      theme: _selectedTheme.theme,
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}

enum _ThemeOption {
  auto('Auto (System)'),
  light('Light'),
  dark('Dark'),
  purple('Purple'),
  green('Green');

  final String label;
  const _ThemeOption(this.label);

  CustomDatePickerTheme? get theme {
    switch (this) {
      case _ThemeOption.auto:
        return null; // Uses system theme
      case _ThemeOption.light:
        return CustomDatePickerTheme.light;
      case _ThemeOption.dark:
        return CustomDatePickerTheme.dark;
      case _ThemeOption.purple:
        return const CustomDatePickerTheme(
          backgroundColor: Color(0xFF2D1B69),
          textColor: Color(0xFFF3E5F5),
          mutedColor: Color(0xFFB39DDB),
          accentColor: Color(0xFFAB47BC),
          hoverColor: Color(0xFF4A148C),
        );
      case _ThemeOption.green:
        return const CustomDatePickerTheme(
          backgroundColor: Color(0xFFF1F8E9),
          textColor: Color(0xFF1B5E20),
          mutedColor: Color(0xFF81C784),
          accentColor: Color(0xFF43A047),
          hoverColor: Color(0xFFDCEDC8),
        );
    }
  }
}

class _CodeCard extends StatelessWidget {
  final String title;
  final String code;

  const _CodeCard({
    required this.title,
    required this.code,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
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
              child: SelectableText(
                code,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
