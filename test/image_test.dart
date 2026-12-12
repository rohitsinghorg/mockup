import "package:flutter/widgets.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mockup/mockup.dart";

void main() {
  tearDown(() => Mockup.seed());

  group("Mockup.image", () {
    test("url uses picsum with the given size and seed", () {
      expect(
        Mockup.image.url(width: 300, height: 200, seed: "cat"),
        "https://picsum.photos/seed/cat/300/200",
      );
    });

    test("url adds grayscale and blur options", () {
      expect(Mockup.image.url(seed: "a", grayscale: true),
          "https://picsum.photos/seed/a/640/480?grayscale");
      expect(Mockup.image.url(seed: "a", blur: 3),
          "https://picsum.photos/seed/a/640/480?blur=3");
      expect(Mockup.image.url(seed: "a", grayscale: true, blur: 3),
          "https://picsum.photos/seed/a/640/480?grayscale&blur=3");
    });

    test("url encodes the seed", () {
      expect(Mockup.image.url(seed: "a b/c"),
          "https://picsum.photos/seed/a%20b%2Fc/640/480");
    });

    test("url checks its arguments", () {
      expect(() => Mockup.image.url(width: 0), throwsRangeError);
      expect(() => Mockup.image.url(height: -1), throwsRangeError);
      expect(() => Mockup.image.url(blur: 11), throwsRangeError);
      expect(() => Mockup.image.url(blur: 0), throwsRangeError);
    });

    test("square has equal sides", () {
      expect(Mockup.image.square(size: 120, seed: "s"),
          "https://picsum.photos/seed/s/120/120");
    });

    test("urls gives different links", () {
      final links = Mockup.image.urls(20, width: 100, height: 100);
      expect(links, hasLength(20));
      expect(links.toSet(), hasLength(20));
      expect(links, everyElement(endsWith("/100/100")));
      expect(Mockup.image.urls(0), isEmpty);
      expect(() => Mockup.image.urls(-1), throwsRangeError);
    });

    test("links are the same with the same seed", () {
      Mockup.seed(7);
      final first = [Mockup.image.url(), Mockup.image.avatarUrl()];
      Mockup.seed(7);
      expect([Mockup.image.url(), Mockup.image.avatarUrl()], first);
    });

    test("avatarUrl follows gender in any letter case", () {
      final avatar = RegExp(
          r"^https://randomuser\.me/api/portraits/(men|women)/\d{1,2}\.jpg$");
      for (var i = 0; i < 100; i++) {
        expect(Mockup.image.avatarUrl(), matches(avatar));
        expect(Mockup.image.avatarUrl(gender: "Female"), contains("/women/"));
        expect(Mockup.image.avatarUrl(gender: "MALE"), contains("/men/"));
      }
      expect(
          () => Mockup.image.avatarUrl(gender: "robot"), throwsArgumentError);
    });

    test("avatarUrl accepts every UserModel gender", () {
      for (final user in Mockup.user.getAll()) {
        expect(
            () => Mockup.image.avatarUrl(gender: user.gender), returnsNormally);
      }
    });
  });

  group("MockImage", () {
    Widget wrap(Widget child) => Directionality(
          textDirection: TextDirection.ltr,
          child: Center(child: child),
        );

    testWidgets("shows its size when there is no text", (tester) async {
      await tester.pumpWidget(wrap(const MockImage(width: 300, height: 200)));
      expect(find.text("300 × 200"), findsOneWidget);
      expect(tester.getSize(find.byType(MockImage)), const Size(300, 200));
    });

    testWidgets("shows custom text", (tester) async {
      await tester.pumpWidget(
          wrap(const MockImage(width: 100, height: 100, text: "Banner")));
      expect(find.text("Banner"), findsOneWidget);
    });

    testWidgets("fills the width its parent gives", (tester) async {
      await tester.pumpWidget(wrap(const SizedBox(
        width: 250,
        child: MockImage(height: 80),
      )));
      expect(find.text("250 × 80"), findsOneWidget);
    });

    testWidgets("uses 4:3 when the height is unbounded", (tester) async {
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: ListView(children: const [MockImage()]),
      ));
      // The test screen is 800 wide.
      expect(find.text("800 × 600"), findsOneWidget);
    });

    testWidgets("keeps its colors when rebuilt", (tester) async {
      Color firstColor() {
        final box = tester.widget<DecoratedBox>(find.descendant(
            of: find.byType(MockImage), matching: find.byType(DecoratedBox)));
        return ((box.decoration as BoxDecoration).gradient as LinearGradient)
            .colors
            .first;
      }

      await tester.pumpWidget(wrap(const MockImage(width: 50, height: 50)));
      final before = firstColor();
      await tester
          .pumpWidget(wrap(const MockImage(width: 50, height: 50, text: "x")));
      expect(firstColor(), before);
    });

    testWidgets("has a screen reader label", (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(wrap(const MockImage(width: 50, height: 50)));
      expect(find.bySemanticsLabel("Placeholder image"), findsOneWidget);
      handle.dispose();
    });
  });

  group("MockAvatar", () {
    test("initialsOf", () {
      expect(MockAvatar.initialsOf("ava thompson"), "AT");
      expect(MockAvatar.initialsOf("  Mary  Jane Watson "), "MJ");
      expect(MockAvatar.initialsOf("Cher"), "C");
      expect(MockAvatar.initialsOf("   "), "");
      expect(MockAvatar.initialsOf("😀 Smile"), "😀S");
    });

    testWidgets("shows initials at the right size", (tester) async {
      await tester.pumpWidget(const Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: MockAvatar(name: "Ava Thompson", radius: 30)),
      ));
      expect(find.text("AT"), findsOneWidget);
      expect(tester.getSize(find.byType(MockAvatar)), const Size(60, 60));
    });

    testWidgets("uses a random user's name when none is given", (tester) async {
      await tester.pumpWidget(const Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: MockAvatar()),
      ));
      final initials = tester.widget<Text>(find.byType(Text)).data!;
      final allInitials = Mockup.user
          .getAll()
          .map((u) => MockAvatar.initialsOf("${u.firstName} ${u.lastName}"));
      expect(allInitials, contains(initials));
    });
  });
}
