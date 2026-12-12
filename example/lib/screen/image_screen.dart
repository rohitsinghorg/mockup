import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

class ImageScreen extends StatefulWidget {
  const ImageScreen({super.key});

  @override
  State<ImageScreen> createState() => _ImageScreenState();
}

class _ImageScreenState extends State<ImageScreen> {
  // Made once, so the photos do not change when the screen rebuilds.
  final photos = Mockup.image.urls(6, width: 300, height: 300);
  final users = Mockup.user.getItems(6);
  late final avatarUrls = [
    for (final user in users.take(3))
      Mockup.image.avatarUrl(gender: user.gender),
  ];

  String _name(UserModel user) => '${user.firstName} ${user.lastName}';

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 8);
    return Scaffold(
      appBar: AppBar(title: const Text('Pictures')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          const CodeBanner(
            'MockImage(height: 140)',
            note: 'A placeholder picture. No internet needed.',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                MockImage(height: 140, borderRadius: BorderRadius.circular(16)),
                gap,
                Row(
                  children: [
                    for (final name in ['Shoes', 'Bag', 'Watch'])
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: MockImage(
                              text: name,
                              seed: name,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const CodeBanner(
            "MockAvatar(name: 'Ava Thompson')",
            note:
                'Initials in a circle. The same name always gets the same '
                'color.',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final user in users) MockAvatar(name: _name(user)),
              ],
            ),
          ),
          gap,
          const CodeBanner(
            'Mockup.image.urls(6)',
            note: 'Links to real photos. Needs the internet.',
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              children: [
                for (final url in photos)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      url,
                      fit: BoxFit.cover,
                      // Show a placeholder while loading, or when offline.
                      loadingBuilder: (context, child, progress) =>
                          progress == null ? child : const MockImage(text: '…'),
                      errorBuilder: (context, error, stack) =>
                          const MockImage(text: 'Offline'),
                    ),
                  ),
              ],
            ),
          ),
          const CodeBanner(
            'Mockup.image.avatarUrl(gender: user.gender)',
            note:
                "A photo of a person's face. Falls back to MockAvatar when "
                'offline.',
          ),
          for (var i = 0; i < avatarUrls.length; i++)
            ListTile(
              leading: ClipOval(
                child: Image.network(
                  avatarUrls[i],
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                  // No internet? Show initials instead.
                  errorBuilder: (context, error, stack) =>
                      MockAvatar(name: _name(users[i])),
                ),
              ),
              title: Text(_name(users[i])),
              subtitle: Text(users[i].occupation ?? ''),
            ),
        ],
      ),
    );
  }
}
