[![Pub Version](https://img.shields.io/pub/v/mockup)](https://pub.dev/packages/mockup)
[![Pub Points](https://img.shields.io/pub/points/mockup)](https://pub.dev/packages/mockup/score)
[![CI](https://github.com/rohitsinghorg/mockup/actions/workflows/ci.yml/badge.svg)](https://github.com/rohitsinghorg/mockup/actions/workflows/ci.yml)
[![Likes](https://img.shields.io/pub/likes/mockup)](https://pub.dev/packages/mockup)
![Platforms](https://img.shields.io/badge/platforms-Android%20iOS%20Linux%20macOS%20web%20Windows-blue)
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

# 📦 Mockup

**Fake data for your Flutter app. It looks real, so you can build screens today.**

When you build an app, your screens need data: names, photos, prices, posts.
But often the server (the API) is not ready yet. Mockup fixes this. It gives
you fake data that looks real, so you can build and test your screens right now.

With Mockup you get:

- **Ready-made lists**: users, quotes, cars, buildings, flowers and emoji.
- **Small random values**: words, numbers, dates, emails, IDs and more.
- **Pictures**: photo links, and placeholder pictures that work offline.
- **A pretend server**: it is slow sometimes, sends data in pages, and can
  even fail on purpose, just like a real one.

It works without the internet. And in tests, it can give you the same
"random" data every time.

```dart
final users = Mockup.user.getItems(20);                         // 20 fake users
final page  = await Mockup.quote.fetchPage(1, pageSize: 10);    // pretend server call
final title = Mockup.text.title();                              // "Sapien Libero Quis"
```

<p>
  <img src="https://raw.githubusercontent.com/rohitsinghorg/mockup/master/screenshots/main.webp" width="180" alt="Example app home screen" />
  <img src="https://raw.githubusercontent.com/rohitsinghorg/mockup/master/screenshots/user.webp" width="180" alt="Users with photos" />
  <img src="https://raw.githubusercontent.com/rohitsinghorg/mockup/master/screenshots/automobile.webp" width="180" alt="Car cards" />
  <img src="https://raw.githubusercontent.com/rohitsinghorg/mockup/master/screenshots/image.webp" width="180" alt="Pictures: MockImage, MockAvatar and photos" />
  <img src="https://raw.githubusercontent.com/rohitsinghorg/mockup/master/screenshots/api.webp" width="180" alt="Pretend server with pages" />
</p>

## Contents

- [Why use Mockup?](#why-use-mockup)
- [Install](#install)
- [Your first screen](#your-first-screen)
- [Kinds of data](#kinds-of-data)
- [Pretend server](#pretend-server)
- [Same data in every test](#same-data-in-every-test)
- [Working with models](#working-with-models)
- [Small random values](#small-random-values)
- [Pictures](#pictures)
- [Recipes](#recipes)
- [Questions and answers](#questions-and-answers)
- [Moving from 1.x](#moving-from-1x)

---

## Why use Mockup?

Some packages, like [`faker`](https://pub.dev/packages/faker), give you one
fake value at a time: one name, one sentence. Mockup gives you more. It gives
you everything a whole screen needs.

| You need… | Mockup gives you |
| --- | --- |
| A list screen full of real-looking data | Full records that make sense together: `Mockup.user.getItems(20)` |
| To show loading, pages and errors | `fetchPage`, `fetchItems`… that wait a little and can fail |
| JSON for a fake server in tests | `rawJson` in every kind of data |
| Tests that give the same result every time | `Mockup.seed(42)` |
| One value for a form or a text box | Text, number, date and internet makers |
| Pictures before you have real ones | `Mockup.image.url()`, `MockImage` and `MockAvatar` |

You can use one part or all of them together.

---

## Install

Run this in your project folder:

```bash
flutter pub add mockup
```

Or add it to `pubspec.yaml` by hand:

```yaml
dependencies:
  mockup: ^2.1.0
```

Only need fake data in your tests? Then add it as a dev dependency:
`flutter pub add dev:mockup`.

---

## Your first screen

This screen shows a list of 30 fake users:

```dart
import 'package:flutter/material.dart';
import 'package:mockup/mockup.dart';

class UserList extends StatelessWidget {
  const UserList({super.key});

  @override
  Widget build(BuildContext context) {
    final users = Mockup.user.getItems(30);
    return ListView.builder(
      itemCount: users.length,
      itemBuilder: (context, i) => ListTile(
        title: Text('${users[i].firstName} ${users[i].lastName}'),
        subtitle: Text(users[i].occupation ?? ''),
      ),
    );
  }
}
```

---

## Kinds of data

| Name | Model | How many | Example |
| --- | --- | ---: | --- |
| `Mockup.user` | `UserModel` (+ `Address`) | 15 | Ava Thompson, Data Analyst, Chicago |
| `Mockup.quote` | `QuoteModel` | 43 | "Life is like riding a bicycle…" (Albert Einstein) |
| `Mockup.automobile` | `AutomobileModel` | 20 | Tesla Model S, 2023, Electric |
| `Mockup.building` | `BuildingModel` | 19 | Empire State Building, New York, 1931 |
| `Mockup.flower` | `FlowerModel` | 15 | Rose (*Rosa*), Perennial |
| `Mockup.emoji` | `EmojiModel` | 4,032 | 😂 face with tears of joy, `:joy:` |

Every kind of data has the same methods. Learn them once, use them everywhere:

| Method | What it gives you |
| --- | --- |
| `getAll()` | Every item. You can read this list, but not change it. |
| `getItems(count)` | Exactly `count` items. If you ask for more than there are, it starts again from the first one. |
| `getItemAt(index)` | The item at that place. If the number is too big, it goes round to the start. |
| `getRandomItem()` | One random item |
| `getShuffledList()` | All items, mixed up. You can change this list. |
| `getPage(page, pageSize:, totalItems:)` | One page of items, as a [`MockPage`](#pretend-server) |
| `fetchAll()`, `fetchItems()`, `fetchRandomItem()`, `fetchPage()` | The same as above, but they wait a little and can fail, like a real server |
| `rawJson` | The data as plain JSON maps |

```dart
final cars = Mockup.automobile.getAll();
final buildings = Mockup.building.getItems(10);
final third = Mockup.building.getItemAt(2);
final emojis = Mockup.emoji.getShuffledList();
final quoteOfTheDay = Mockup.quote.getRandomItem();
```

### What is inside each model

Every field can be `null` and cannot be changed (it is `final`). In the data
that comes with Mockup, every field has a value. There is one exception:
`EmojiModel.order` is only there for about 3 in 10 emoji.

<details>
<summary><b>UserModel</b> and <b>Address</b></summary>

| Field | Type | JSON key | What it is |
| --- | --- | --- | --- |
| `prefix` | `String` | `prefix` | Title before the name: "Mr.", "Ms.", "Mrs." or "Dr." |
| `firstName` | `String` | `first_name` | First name |
| `lastName` | `String` | `last_name` | Last name |
| `nickName` | `String` | `nick_name` | Nickname |
| `gender` | `String` | `gender` | "Male" or "Female" |
| `image` | `String` | `image` | Web link to a profile photo |
| `email` | `String` | `email` | Email address |
| `age` | `int` | `age` | Age in years |
| `mobile` | `String` | `mobile` | Mobile phone number |
| `address` | `Address` | `address` | Where the user lives (see below) |
| `occupation` | `String` | `occupation` | Job |
| `maritalStatus` | `String` | `marital_status` | "Single", "Married", "Divorced" or "Widowed" |
| `education` | `String` | `education` | Highest degree or school level |

**Address**

| Field | Type | JSON key | What it is |
| --- | --- | --- | --- |
| `addressLine1` | `String` | `address_line1` | House number and street |
| `addressLine2` | `String` | `address_line2` | Flat or unit number |
| `city` | `String` | `city` | City |
| `locality` | `String` | `locality` | Area of the city |
| `state` | `String` | `state` | State |
| `country` | `String` | `country` | Country |
| `zipCode` | `String` | `zip_code` | ZIP or PIN code |
| `latitude` | `double` | `latitude` | Map position (north–south) |
| `longitude` | `double` | `longitude` | Map position (east–west) |

</details>

<details>
<summary><b>QuoteModel</b></summary>

| Field | Type | JSON key | What it is |
| --- | --- | --- | --- |
| `id` | `String` | `id` | A unique ID |
| `author` | `String` | `author` | Who said or wrote it |
| `quote` | `String` | `quote` | The words of the quote |
| `themes` | `List<String>` | `themes` | What it is about, in small letters (like "life" or "perseverance") |
| `quoteType` | `String` | `quote_type` | "Motivational", "Inspirational" or "Philosophical" |

</details>

<details>
<summary><b>AutomobileModel</b></summary>

| Field | Type | JSON key | What it is |
| --- | --- | --- | --- |
| `id` | `String` | `id` | A unique ID |
| `make` | `String` | `make` | The company that made the car |
| `model` | `String` | `model` | The car's model name |
| `year` | `int` | `year` | The year it was made |
| `fuelType` | `String` | `fuel_type` | "Electric", "Gasoline", "Diesel" or "Hybrid" |
| `isEcoFriendly` | `bool` | `is_eco_friendly` | `true` if it is good for the environment |
| `horsepower` | `int` | `horsepower` | How strong the engine is |
| `mileage` | `double` | `mileage` | Miles per gallon. For electric cars: how many miles on one charge |
| `rating` | `double` | `rating` | Score from 0 to 5 |
| `shortDescription` | `String` | `short_description` | A few words about the car |
| `description` | `String` | `description` | A longer text about the car |
| `features` | `List<String>` | `features` | Special things the car has |

</details>

<details>
<summary><b>BuildingModel</b></summary>

| Field | Type | JSON key | What it is |
| --- | --- | --- | --- |
| `id` | `String` | `id` | A unique ID |
| `name` | `String` | `name` | Name of the building |
| `location` | `String` | `location` | Where it is |
| `yearBuilt` | `int` | `year_built` | The year it was built |
| `floors` | `int` | `floors` | How many floors it has |
| `areaSqm` | `double` | `area_sqm` | How much space it has, in square meters |
| `buildingType` | `String` | `building_type` | What kind of building (like "Commercial", "Museum" or "Monument") |
| `hasParking` | `bool` | `has_parking` | `true` if it has parking |
| `architect` | `String` | `architect` | The person or company that designed it |
| `elevation` | `double` | `elevation` | How tall it is, in meters |
| `description` | `String` | `description` | A longer text about the building |
| `facilities` | `List<String>` | `facilities` | Things you can use inside |

</details>

<details>
<summary><b>FlowerModel</b></summary>

| Field | Type | JSON key | What it is |
| --- | --- | --- | --- |
| `id` | `String` | `id` | A unique ID |
| `commonName` | `String` | `common_name` | The name most people use |
| `scientificName` | `String` | `scientific_name` | The science (Latin) name |
| `colors` | `List<String>` | `colors` | Colors it comes in |
| `bloomingSeason` | `String` | `blooming_season` | When it flowers |
| `symbolism` | `List<String>` | `symbolism` | What the flower means to people |
| `nativeRegion` | `String` | `native_region` | Where it grows in nature |
| `fragrance` | `bool` | `fragrance` | `true` if it smells nice |
| `sunRequirements` | `String` | `sun_requirements` | How much sun it needs |
| `waterRequirements` | `String` | `water_requirements` | How much water it needs |
| `plantType` | `String` | `plant_type` | "Perennial", "Annual" or "Deciduous Shrub" |
| `price` | `double` | `price` | About how much one plant costs (no currency) |
| `shortDescription` | `String` | `short_description` | A few words about the flower |
| `description` | `String` | `description` | A longer text about the flower |

</details>

<details>
<summary><b>EmojiModel</b></summary>

| Field | Type | JSON key | What it is |
| --- | --- | --- | --- |
| `emoji` | `String` | `emoji` | The emoji itself |
| `name` | `String` | `name` | Its full name |
| `shortname` | `String` | `shortname` | Short code some apps use (like `:smile:`) |
| `unicode` | `String` | `unicode` | Its Unicode code points, with spaces between (like "1f602") |
| `html` | `String` | `html` | How to write it in HTML |
| `category` | `String` | `category` | Its group (like "Smileys & Emotion (face-smiling)") |
| `order` | `int` | `order` | Its place in the official Unicode emoji list |

</details>

---

## Pretend server

A real server is slow sometimes. Sometimes it fails. Your app must show a
loading spinner and an error message. Mockup can act like that server, so
you can build those screens before the real one exists.

```dart
// Waits for Mockup.defaultDelay (half a second by default), then returns
final users = await Mockup.user.fetchItems(20);

// Waits 2 seconds, and fails 2 times out of 10 with a MockupException
try {
  final quotes = await Mockup.quote.fetchAll(
    delay: const Duration(seconds: 2),
    failureRate: 0.2,
  );
} on MockupException catch (e) {
  print(e.message); // Simulated network error
}
```

### Pages

Big lists come in pages, a few items at a time. Here we get page 1, with 20
users on each page, from a pretend list of 200 users:

```dart
final page = await Mockup.user.fetchPage(1, pageSize: 20, totalItems: 200);

page.items;       // List<UserModel>, 20 items
page.totalPages;  // 10
page.hasNextPage; // true
page.nextPage;    // 2 (null on the last page)
print(page);      // MockPage(page: 1/10, items: 20, totalItems: 200)
```

* The first page is **page 1** (not 0). A page after the last one is empty.
* `totalItems` can be bigger than the real data. Items then repeat, the same
  way as `getItems`.
* `getPage` does the same thing without waiting.

Want to see it all working? The example app's
[API Simulation screen](https://github.com/rohitsinghorg/mockup/blob/master/example/lib/screen/api_simulation_screen.dart)
has a list that loads more as you scroll, a loading spinner at the bottom,
random errors and a Retry button.

---

## Same data in every test

Random data is a problem in tests: a test should give the same result every
time. Call `Mockup.seed` with any number, and the "random" data will be the
same on every run:

```dart
setUp(() {
  Mockup.seed(42);                     // same data every time
  Mockup.defaultDelay = Duration.zero; // fetch* calls do not wait
});

tearDown(() => Mockup.seed());         // back to truly random
```

Same seed + same calls in the same order = same values. But the values can
change between Dart versions, and between mobile and web. So make your golden
files on the same platform that runs the tests.

> In `testWidgets`, the waiting uses a fake clock. Move the clock forward with
> `await tester.pump(const Duration(milliseconds: 500))`, or set
> `Mockup.defaultDelay = Duration.zero`.

---

## Working with models

You cannot change a model after it is made. But you can:

- print it in a readable way,
- check if two models are equal,
- make a copy with some fields changed (`copyWith`),
- turn it into JSON and back.

```dart
final user = Mockup.user.getItemAt(0);
print(user);
// UserModel(prefix: Ms., firstName: Ava, lastName: Thompson, nickName: Avie, ...)

final renamed = user.copyWith(firstName: 'Jane');
print(user == Mockup.user.getItemAt(0)); // true
print(user == renamed);                  // false

final json = user.toJson();              // keys use snake_case, like "first_name"
final copy = UserModel.fromJson(json);   // == user
```

---

## Small random values

Sometimes you need just one value, not a full record. All example outputs
below are real results.

### Text

```dart
Mockup.text.words(3);              // "sollicitudin ultricies habitasse"
Mockup.text.title();               // "Egestas Tincidunt A"
Mockup.text.slug();                // "sodales-aliquam-turpis"
Mockup.text.alphanumeric(16);      // "EvPXZbR21lbJI4fW"
Mockup.text.generateSentences(numberOfSentence: 2);
// "Lorem ipsum dolor sit amet consectetur adipiscing. Enim blandit volutpat ..."
Mockup.text.generateShortParagraph();   // 3 to 5 sentences
Mockup.text.generateMediumParagraph(2); // 2 paragraphs of 5 to 8 sentences
Mockup.text.generateLongParagraph();    // 8 to 15 sentences
```

### Numbers

```dart
Mockup.number.randomDigit(100, 999);   // 966 (100 and 999 can both come)
Mockup.number.randomDouble(0, 5);      // 3.548596531926452
Mockup.number.randomBool(0.8);         // true 8 times out of 10
Mockup.number.randomPrice(max: 500);   // 57.5 (up to 2 decimal places)
Mockup.number.randomHexString(5);      // "6426F"
Mockup.number.randomBinaryString(8);   // "10110010"
Mockup.number.randomIPv4();            // "174.90.134.248"
Mockup.number.randomIPv6();            // "c25a:ca67:137b:e275:6a25:813b:9740:4acf"
Mockup.number.randomPhoneNumber();     // "+1-396-555-0111"
Mockup.number.randomHexColor();        // "#464D55"
Color(Mockup.number.randomColor());    // a solid color, like 0xFF811499
```

The phone numbers use 555-0100 to 555-0199. These numbers are kept for films
and books, so they never call a real person.

### Dates

```dart
Mockup.date.between(DateTime(2020), DateTime(2021)); // 2020-08-31 15:42:19.548
Mockup.date.past(within: const Duration(days: 30));  // some time in the last 30 days
Mockup.date.future();                                // some time in the next year
Mockup.date.birthday(minAge: 18, maxAge: 65);        // 2008-02-19 (date only, no time)
```

`past`, `future` and `birthday` normally count from "now". In tests, pass
`from:` so they count from a fixed date and give the same result every time.

### Internet

```dart
Mockup.internet.uuid();      // "fde33dcb-9cf7-49e1-b32b-8b100d98d0e7" (a random ID)
Mockup.internet.username();  // "ava_garcia97"
Mockup.internet.email();     // "satoshi.mthembu54@example.org"
Mockup.internet.url();       // "https://www.example.com/ac-ante-ac"
```

Emails and links only use `example.com`, `example.org` and `example.net`.
These names are kept for examples, so an email never reaches a real person.

---

## Pictures

There are two kinds of pictures:

| | Needs the internet? | Use it for |
| --- | --- | --- |
| `Mockup.image` | Yes | Real-looking photos |
| `MockImage`, `MockAvatar` | No | Colorful placeholders, tests, working offline |

### Photo links

`Mockup.image` gives you web links to photos. Give the link to
`Image.network`.

```dart
Mockup.image.url();                          // a 640 × 480 photo
Mockup.image.url(width: 300, height: 200);   // pick the size
Mockup.image.url(seed: 'cat');               // same photo every time
Mockup.image.url(grayscale: true, blur: 2);  // black and white, a bit blurry
Mockup.image.square(size: 200);              // 200 × 200
Mockup.image.urls(12);                       // 12 different photos, for a grid
Mockup.image.avatarUrl();                    // a person's face
Mockup.image.avatarUrl(gender: user.gender); // a man's or woman's face
```

The photos come from [picsum.photos](https://picsum.photos), and the faces
from [randomuser.me](https://randomuser.me). `Mockup.seed(42)` gives the same
links every time.

Make the links **once** (for example in a field of your `State` class), not
inside `build`. Otherwise you get new photos every time the screen rebuilds.

The internet is not always there. So tell `Image.network` what to show when a
photo cannot load:

```dart
Image.network(
  photoUrl,
  errorBuilder: (context, error, stack) => const MockImage(text: 'Offline'),
)
```

### Placeholder pictures (no internet needed)

`MockImage` draws a colorful box with its size written on it, like
"300 × 200". Put it where a real photo will go later.

```dart
const MockImage(width: 300, height: 200)          // shows "300 × 200"
const MockImage(height: 160)                      // as wide as its parent
MockImage(width: 80, height: 80, text: 'Shoes')   // your own words
MockImage(width: 80, height: 80, seed: product.id) // same colors every time
MockImage(height: 160, borderRadius: BorderRadius.circular(12)) // round corners
```

`MockAvatar` draws a circle with a person's initials:

```dart
const MockAvatar(name: 'Ava Thompson')  // shows "AT"
const MockAvatar(name: 'Ava Thompson', radius: 40) // bigger
const MockAvatar()                      // a random user from Mockup.user
```

The same name always gets the same color. So a person looks the same
everywhere in your app.

Both widgets keep their colors when the screen rebuilds. They work in widget
and golden tests too, because they never use the internet.

---

## Recipes

### A fake repository you can swap out later

Write your app against an interface. Use Mockup for now. When the real server
is ready, swap in the real class. The rest of your app does not change.

```dart
abstract interface class UserRepository {
  Future<MockPage<UserModel>> users(int page);
}

class FakeUserRepository implements UserRepository {
  @override
  Future<MockPage<UserModel>> users(int page) =>
      Mockup.user.fetchPage(page, pageSize: 20, totalItems: 100, failureRate: 0.1);
}
```

### A fake HTTP client for tests

`rawJson` looks just like what a server sends. For example, with `MockClient`
from [`package:http`](https://pub.dev/packages/http):

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

final client = MockClient((request) async => http.Response(
      jsonEncode(Mockup.quote.rawJson),
      200,
      headers: {'content-type': 'application/json'},
    ));
```

### Loading and error states with FutureBuilder

Make the future **once**, in a field of your `State` class. Do not make it
inside `build`. If you do, every rebuild starts a new request.

```dart
// In your State class
late final _quotes = Mockup.quote.fetchItems(10, failureRate: 0.3);

// In build()
FutureBuilder<List<QuoteModel>>(
  future: _quotes,
  builder: (context, snapshot) {
    if (snapshot.hasError) return const Text('Something went wrong');
    if (!snapshot.hasData) return const CircularProgressIndicator();
    return Column(
      children: [for (final q in snapshot.data!) Text(q.quote ?? '')],
    );
  },
)
```

### One widget for every kind of data

Every kind of data is a `JsonDataProvider<T>`. So you can write one function
that works with all of them:

```dart
List<T> preview<T>(JsonDataProvider<T> source) => source.getItems(3);

preview(Mockup.user);   // List<UserModel>
preview(Mockup.flower); // List<FlowerModel>
```

---

## Questions and answers

**Do I need the internet?**
No. All the data is inside the package. Only photos need the internet: the
links from `Mockup.image` and the photos in `UserModel.image`. For pictures
without the internet, use `MockImage` and `MockAvatar`.

**Will the emoji data make my app bigger?**
Only if you use it. When you build your app for release, Flutter removes code
you never use. So if you use `Mockup.user` but not `Mockup.emoji`, the emoji
data (about 1 MB) is left out. Also, each kind of data is only loaded the
first time you use it.

**Why does `getAll().add(...)` give an error?**
`getAll()` gives you a list you can only read. To get a list you can change,
use `getShuffledList()` or `getAll().toList()`.

**Is the data good enough for a demo?**
Yes, the records look real and make sense together (for example, each user's
email matches their name). But each list is small. To fill a long list, use
`getItems(n)` or `totalItems`. Items repeat when the data runs out.

**Can I make the pretend server faster in tests?**
Yes. Set `Mockup.defaultDelay = Duration.zero`, or pass `delay:` to one call.

---

## Moving from 1.x

- **You cannot change model fields any more.** Instead of
  `user.firstName = 'x'`, write `user.copyWith(firstName: 'x')`.
- **User JSON keys now use snake_case** (`first_name`, `last_name`,
  `nick_name`, `marital_status`, `address_line1`, `address_line2`,
  `zip_code`), like all other kinds of data. This changes
  `Mockup.user.rawJson`, `UserModel.toJson()` and `UserModel.fromJson()`.
  The Dart names (like `firstName`) are the same as before.
- `getAll()` gives a list you can only read (since 1.1.0).

See the [changelog](CHANGELOG.md) for everything new in 2.0.0.

---

## Help make Mockup better

Found a bug? Have an idea? Issues and pull requests are welcome! See
[CONTRIBUTING.md](CONTRIBUTING.md) to learn how to set up the project, run
the tests and add a new kind of data.

## License

[MIT](LICENSE)

## Like it?

If Mockup saves you time, please ⭐ the repo on
[GitHub](https://github.com/rohitsinghorg/mockup) and 👍 like it on
[pub.dev](https://pub.dev/packages/mockup). It really helps!
