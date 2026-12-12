import 'package:material_ui/material_ui.dart';

import 'screen/api_simulation_screen.dart';
import 'screen/automobile_screen.dart';
import 'screen/building_screen.dart';
import 'screen/date_internet_screen.dart';
import 'screen/emoji_screen.dart';
import 'screen/flower_screen.dart';
import 'screen/image_screen.dart';
import 'screen/number_screen.dart';
import 'screen/quote_screen.dart';
import 'screen/text_screen.dart';
import 'screen/user_screen.dart';

/// One card on the home screen.
class Demo {
  const Demo({
    required this.group,
    required this.title,
    required this.description,
    required this.code,
    required this.icon,
    required this.builder,
  });

  final String group;
  final String title;
  final String description;
  final String code;
  final IconData icon;
  final WidgetBuilder builder;
}

const records = 'Ready-made records';
const values = 'Small random values';
const pictures = 'Images';
const server = 'Pretend server';

/// Every demo in the app, in the order shown on the home screen.
final demos = <Demo>[
  Demo(
    group: records,
    title: 'Users',
    description: 'Names, photos, jobs and addresses',
    code: 'Mockup.user',
    icon: Icons.people,
    builder: (_) => const UserScreen(),
  ),
  Demo(
    group: records,
    title: 'Quotes',
    description: 'Famous quotes with their authors',
    code: 'Mockup.quote',
    icon: Icons.format_quote,
    builder: (_) => const QuoteScreen(),
  ),
  Demo(
    group: records,
    title: 'Cars',
    description: 'Make, model, year, fuel and rating',
    code: 'Mockup.automobile',
    icon: Icons.directions_car,
    builder: (_) => const AutomobileScreen(),
  ),
  Demo(
    group: records,
    title: 'Buildings',
    description: 'Famous buildings around the world',
    code: 'Mockup.building',
    icon: Icons.apartment,
    builder: (_) => const BuildingScreen(),
  ),
  Demo(
    group: records,
    title: 'Flowers',
    description: 'Colors, seasons, care and price',
    code: 'Mockup.flower',
    icon: Icons.local_florist,
    builder: (_) => const FlowerScreen(),
  ),
  Demo(
    group: records,
    title: 'Emoji',
    description: 'All 4,032 emoji with names',
    code: 'Mockup.emoji',
    icon: Icons.emoji_emotions,
    builder: (_) => const EmojiScreen(),
  ),
  Demo(
    group: values,
    title: 'Text',
    description: 'Words, titles and paragraphs',
    code: 'Mockup.text',
    icon: Icons.text_fields,
    builder: (_) => const TextScreen(),
  ),
  Demo(
    group: values,
    title: 'Numbers',
    description: 'Prices, colors, phone numbers, IPs',
    code: 'Mockup.number',
    icon: Icons.pin,
    builder: (_) => const NumberScreen(),
  ),
  Demo(
    group: values,
    title: 'Dates & internet',
    description: 'Birthdays, IDs, emails and links',
    code: 'Mockup.date  ·  Mockup.internet',
    icon: Icons.event,
    builder: (_) => const DateInternetScreen(),
  ),
  Demo(
    group: pictures,
    title: 'Pictures',
    description: 'Photo links and offline placeholders',
    code: 'Mockup.image  ·  MockImage  ·  MockAvatar',
    icon: Icons.image,
    builder: (_) => const ImageScreen(),
  ),
  Demo(
    group: server,
    title: 'API simulation',
    description: 'Loading, pages, errors and retry',
    code: 'Mockup.user.fetchPage(...)',
    icon: Icons.cloud_sync,
    builder: (_) => const ApiSimulationScreen(),
  ),
];
