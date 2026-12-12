import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

class TextScreen extends StatelessWidget {
  const TextScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GeneratorScreen(
      title: 'Text',
      note:
          'Placeholder words, titles and paragraphs. '
          'Tap "New values" to make new ones.',
      generators: [
        Generator(
          '3 words',
          'Mockup.text.words(3)',
          () => Mockup.text.words(3),
        ),
        Generator('A title', 'Mockup.text.title()', Mockup.text.title),
        Generator(
          'A slug for a web link',
          'Mockup.text.slug()',
          Mockup.text.slug,
        ),
        Generator(
          '16 letters and numbers',
          'Mockup.text.alphanumeric(16)',
          () => Mockup.text.alphanumeric(16),
        ),
        Generator(
          '2 sentences',
          'Mockup.text.generateSentences(numberOfSentence: 2)',
          () => Mockup.text.generateSentences(numberOfSentence: 2),
        ),
        Generator(
          'A short paragraph',
          'Mockup.text.generateShortParagraph()',
          Mockup.text.generateShortParagraph,
        ),
      ],
    );
  }
}
