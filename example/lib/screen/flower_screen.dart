import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

class FlowerScreen extends StatelessWidget {
  const FlowerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final flowers = Mockup.flower.getAll();
    final text = Theme.of(context).textTheme;
    return RecordScreen(
      title: 'Flowers',
      code: 'Mockup.flower.getAll()',
      note: '15 flowers with colors, season, meaning, care and price.',
      itemCount: flowers.length,
      itemBuilder: (context, i) {
        final f = flowers[i];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(f.commonName ?? '', style: text.titleMedium),
                    ),
                    Text(
                      '\$${f.price?.toStringAsFixed(2)}',
                      style: text.titleMedium,
                    ),
                  ],
                ),
                Text(
                  f.scientificName ?? '',
                  style: text.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 6),
                Text(f.shortDescription ?? '', style: text.bodyMedium),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    InfoChip(f.bloomingSeason ?? '', icon: Icons.wb_sunny),
                    for (final color in f.colors ?? const <String>[])
                      InfoChip(color),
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
