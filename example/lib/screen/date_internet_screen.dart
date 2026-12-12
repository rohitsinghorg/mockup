import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

class DateInternetScreen extends StatelessWidget {
  const DateInternetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GeneratorScreen(
      title: 'Dates & internet',
      note:
          'Dates, IDs, usernames, emails and links. Emails and links only '
          'use example.com, .org and .net, so they never reach a real person.',
      generators: [
        Generator(
          'A date in 2020',
          'Mockup.date.between(DateTime(2020), DateTime(2021))',
          () => formatDateTime(
            Mockup.date.between(DateTime(2020), DateTime(2021)),
          ),
        ),
        Generator(
          'Some time in the last 30 days',
          'Mockup.date.past(within: Duration(days: 30))',
          () => formatDateTime(
            Mockup.date.past(within: const Duration(days: 30)),
          ),
        ),
        Generator(
          'Some time in the next year',
          'Mockup.date.future()',
          () => formatDateTime(Mockup.date.future()),
        ),
        Generator(
          'A birthday (age 18 to 65)',
          'Mockup.date.birthday(minAge: 18, maxAge: 65)',
          () => formatDate(Mockup.date.birthday(minAge: 18, maxAge: 65)),
        ),
        Generator(
          'A unique ID',
          'Mockup.internet.uuid()',
          Mockup.internet.uuid,
        ),
        Generator(
          'A username',
          'Mockup.internet.username()',
          Mockup.internet.username,
        ),
        Generator('An email', 'Mockup.internet.email()', Mockup.internet.email),
        Generator('A web link', 'Mockup.internet.url()', Mockup.internet.url),
      ],
    );
  }
}
