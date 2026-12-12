import 'package:material_ui/material_ui.dart';

const _mono = TextStyle(
  fontFamily: 'monospace',
  fontFamilyFallback: ['Menlo', 'Courier New', 'Courier'],
);

/// Shows the Mockup code that made the data on a screen, so readers can
/// connect what they see with what they write.
class CodeBanner extends StatelessWidget {
  const CodeBanner(this.code, {super.key, this.note});

  /// The Dart code, like `Mockup.user.getAll()`.
  final String code;

  /// A short explanation in plain words.
  final String? note;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.code, size: 18, color: scheme.onPrimaryContainer),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  code,
                  style: _mono.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
          if (note != null) ...[
            const SizedBox(height: 6),
            Text(
              note!,
              style: text.bodySmall?.copyWith(color: scheme.onPrimaryContainer),
            ),
          ],
        ],
      ),
    );
  }
}

/// A screen that shows a list of records, with a [CodeBanner] on top.
class RecordScreen extends StatelessWidget {
  const RecordScreen({
    super.key,
    required this.title,
    required this.code,
    required this.note,
    required this.itemCount,
    required this.itemBuilder,
  });

  final String title;
  final String code;
  final String note;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView.builder(
        padding: const EdgeInsets.only(bottom: 24),
        itemCount: itemCount + 1,
        itemBuilder: (context, index) => index == 0
            ? CodeBanner(code, note: note)
            : itemBuilder(context, index - 1),
      ),
    );
  }
}

/// One value maker on a [GeneratorScreen].
class Generator {
  const Generator(this.label, this.code, this.make, {this.preview});

  /// What the value is, in plain words.
  final String label;

  /// The code that makes it.
  final String code;

  /// Makes a new value.
  final String Function() make;

  /// Draws something next to the value, like a color swatch.
  final Widget Function(String value)? preview;
}

/// A screen that shows one card per [Generator], and a button that makes
/// new values.
class GeneratorScreen extends StatefulWidget {
  const GeneratorScreen({
    super.key,
    required this.title,
    required this.note,
    required this.generators,
  });

  final String title;
  final String note;
  final List<Generator> generators;

  @override
  State<GeneratorScreen> createState() => _GeneratorScreenState();
}

class _GeneratorScreenState extends State<GeneratorScreen> {
  // Made here, not in build, so values only change when the button is tapped.
  late List<String> _values = _makeAll();

  List<String> _makeAll() => [for (final g in widget.generators) g.make()];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => setState(() => _values = _makeAll()),
        icon: const Icon(Icons.refresh),
        label: const Text('New values'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Text(widget.note, style: text.bodyMedium),
          ),
          for (var i = 0; i < widget.generators.length; i++)
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.generators[i].label,
                            style: text.labelLarge?.copyWith(
                              color: scheme.primary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          SelectableText(_values[i], style: text.bodyLarge),
                          const SizedBox(height: 6),
                          Text(
                            widget.generators[i].code,
                            style: _mono.copyWith(
                              fontSize: 12,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.generators[i].preview case final preview?) ...[
                      const SizedBox(width: 12),
                      preview(_values[i]),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A small rounded label, like "Electric" or "★ 4.8".
class InfoChip extends StatelessWidget {
  const InfoChip(this.label, {super.key, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: scheme.onSecondaryContainer),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: scheme.onSecondaryContainer),
          ),
        ],
      ),
    );
  }
}

/// Formats a date as "Aug 31, 2020".
String formatDate(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${months[d.month - 1]} ${d.day}, ${d.year}';
}

/// Formats a date and time as "Aug 31, 2020 · 15:42".
String formatDateTime(DateTime d) =>
    '${formatDate(d)} · ${d.hour.toString().padLeft(2, '0')}:'
    '${d.minute.toString().padLeft(2, '0')}';
