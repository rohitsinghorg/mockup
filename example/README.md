# Mockup example

A Flutter app that shows every part of [`mockup`](https://pub.dev/packages/mockup).
Every screen shows the code that made its data, in a purple box at the top,
so you can see what to write in your own app.

<p>
  <img src="https://raw.githubusercontent.com/rohitsinghorg/mockup/master/screenshots/main.webp" width="180" alt="Home screen" />
  <img src="https://raw.githubusercontent.com/rohitsinghorg/mockup/master/screenshots/quote.webp" width="180" alt="Quotes screen" />
  <img src="https://raw.githubusercontent.com/rohitsinghorg/mockup/master/screenshots/number.webp" width="180" alt="Numbers screen" />
  <img src="https://raw.githubusercontent.com/rohitsinghorg/mockup/master/screenshots/image.webp" width="180" alt="Pictures screen" />
</p>

## Run it

Requires Flutter 3.47 or newer (the app uses the
[`material_ui`](https://pub.dev/packages/material_ui) package).

```bash
git clone https://github.com/rohitsinghorg/mockup.git
cd mockup/example
flutter run
```

## Screens

| Screen | What it shows | Source |
| --- | --- | --- |
| Users, Quotes, Cars, Buildings, Flowers, Emoji | Every record from `getAll()`, shown as lists and cards | [`lib/screen/`](lib/screen/) |
| Text | Words, titles, slugs, sentences and paragraphs | [`text_screen.dart`](lib/screen/text_screen.dart) |
| Numbers | Numbers, prices, colors, phone numbers and IP addresses | [`number_screen.dart`](lib/screen/number_screen.dart) |
| Dates & internet | Dates, birthdays, IDs, usernames, emails and links | [`date_internet_screen.dart`](lib/screen/date_internet_screen.dart) |
| Pictures | `MockImage` and `MockAvatar`, photos from `Mockup.image`, and an offline fallback | [`image_screen.dart`](lib/screen/image_screen.dart) |
| API simulation | Pages that load as you scroll, with loading, errors and Retry | [`api_simulation_screen.dart`](lib/screen/api_simulation_screen.dart) |

On the Text, Numbers and Dates & internet screens, tap **New values** to make
new ones.

### How the app is built

* [`lib/demos.dart`](lib/demos.dart) is the list of screens. The home screen
  and the tests both read it. To add a screen, add one `Demo` here.
* [`lib/widgets/demo_widgets.dart`](lib/widgets/demo_widgets.dart) has the
  shared parts: `CodeBanner` (the code box), `RecordScreen` (a list of
  records) and `GeneratorScreen` (cards of values with a New values button).

## The essentials

```dart
import 'package:mockup/mockup.dart';

// Typed records
final users = Mockup.user.getItems(20);       // List<UserModel>
final quote = Mockup.quote.getRandomItem();   // QuoteModel
print('${quote.quote} (${quote.author})');

// Simulated API: 500 ms latency, paginated, fails 20% of the time
try {
  final page = await Mockup.user.fetchPage(1, pageSize: 10, failureRate: 0.2);
  print('Loaded ${page.items.length} of ${page.totalItems}');
} on MockupException catch (e) {
  print(e.message);
}

// Value generators
Mockup.text.title();          // "Sapien Libero Quis"
Mockup.internet.email();      // "satoshi.mthembu54@example.org"
Mockup.number.randomPrice();  // 348.27
Mockup.date.birthday();       // a date of birth for an 18–80 year old

// Pictures
Image.network(Mockup.image.url(width: 300, height: 200)); // needs the internet
const MockImage(width: 300, height: 200);                 // works offline
const MockAvatar(name: 'Ava Thompson');                   // shows "AT"

// Reproducible output for tests
Mockup.seed(42);
```

### Infinite scroll in a nutshell

From [`api_simulation_screen.dart`](lib/screen/api_simulation_screen.dart):

```dart
Future<void> _fetch(int page) async {
  try {
    final result = await Mockup.user.fetchPage(
      page,
      pageSize: 10,
      totalItems: 60,
      failureRate: 0.2,
    );
    setState(() {
      _users.addAll(result.items);
      _nextPage = result.nextPage; // null once everything is loaded
    });
  } on MockupException catch (e) {
    setState(() => _error = e.message); // shows a Retry button
  }
}
```

### A photo with an offline fallback

From [`image_screen.dart`](lib/screen/image_screen.dart). If the photo cannot
load (no internet, or in a widget test), the initials show instead:

```dart
ClipOval(
  child: Image.network(
    avatarUrl,
    width: 48,
    height: 48,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stack) => MockAvatar(name: name),
  ),
)
```

## Tests

[`test/widget_test.dart`](test/widget_test.dart) opens every screen, checks
the New values button, and walks through the API simulation, including
retrying failed requests:

```bash
flutter test
```

See the [package README](https://github.com/rohitsinghorg/mockup#readme) for
the full documentation.
