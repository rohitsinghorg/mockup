import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

class EmojiScreen extends StatelessWidget {
  const EmojiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emojis = Mockup.emoji.getAll();
    return Scaffold(
      appBar: AppBar(title: const Text('Emoji')),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: CodeBanner(
              'Mockup.emoji.getAll()',
              note:
                  '4,032 emoji, each with a name, short code and group. '
                  'Tap one to see its name.',
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 64,
              ),
              itemCount: emojis.length,
              itemBuilder: (context, i) {
                final e = emojis[i];
                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text('${e.emoji}  ${e.name}  ${e.shortname}'),
                      ),
                    ),
                  child: Center(
                    child: Text(
                      e.emoji ?? '',
                      style: const TextStyle(fontSize: 32),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
