import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

class QuoteScreen extends StatelessWidget {
  const QuoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quotes = Mockup.quote.getAll();
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return RecordScreen(
      title: 'Quotes',
      code: 'Mockup.quote.getAll()',
      note: '43 famous quotes, each with its author and themes.',
      itemCount: quotes.length,
      itemBuilder: (context, i) {
        final q = quotes[i];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.format_quote, color: scheme.primary, size: 28),
                Text(q.quote ?? '', style: text.titleMedium),
                const SizedBox(height: 8),
                Text(
                  '— ${q.author}',
                  style: text.bodyMedium?.copyWith(color: scheme.primary),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final theme in q.themes ?? const <String>[])
                      InfoChip(theme),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
