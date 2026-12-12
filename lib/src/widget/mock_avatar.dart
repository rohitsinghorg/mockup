import "package:flutter/widgets.dart";

import "../provider/user_provider.dart";
import "mock_image.dart" show stableHue;

/// A round profile picture with a person's initials, like "AT" for
/// "Ava Thompson". It works without the internet.
///
/// The same [name] always gets the same color, so a person looks the same
/// everywhere in your app. Leave [name] out to use a random name from
/// `Mockup.user`.
///
/// ```dart
/// MockAvatar(name: "${user.firstName} ${user.lastName}")
/// const MockAvatar(radius: 40) // random person
/// ```
class MockAvatar extends StatefulWidget {
  /// Creates a round avatar with initials.
  const MockAvatar({super.key, this.name, this.radius = 24});

  /// The person's name. The avatar shows the first letter of the first two
  /// words. If `null`, a random user's name is used.
  final String? name;

  /// Half the width of the circle. Defaults to 24.
  final double radius;

  /// Returns the initials of [name]: the first letter of the first two
  /// words, in capital letters.
  ///
  /// ```dart
  /// MockAvatar.initialsOf("ava thompson"); // "AT"
  /// MockAvatar.initialsOf("Cher");         // "C"
  /// MockAvatar.initialsOf("  ");           // ""
  /// ```
  static String initialsOf(String name) => name
      .trim()
      .split(RegExp(r"\s+"))
      .where((word) => word.isNotEmpty)
      .take(2)
      .map((word) => String.fromCharCode(word.runes.first).toUpperCase())
      .join();

  @override
  State<MockAvatar> createState() => _MockAvatarState();
}

class _MockAvatarState extends State<MockAvatar> {
  // Picked once, so a nameless avatar does not change on every rebuild.
  late final String _randomName = () {
    final user = UserProvider.instance.getRandomItem();
    return "${user.firstName} ${user.lastName}";
  }();

  @override
  Widget build(BuildContext context) {
    final name = widget.name ?? _randomName;
    final size = widget.radius * 2;
    return Semantics(
      label: name,
      image: true,
      child: ExcludeSemantics(
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: HSLColor.fromAHSL(1, stableHue(name).toDouble(), 0.5, 0.45)
                .toColor(),
          ),
          child: Text(
            MockAvatar.initialsOf(name),
            style: TextStyle(
              color: const Color(0xFFFFFFFF),
              fontSize: widget.radius * 0.8,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
