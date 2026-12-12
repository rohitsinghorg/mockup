import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final users = Mockup.user.getAll();
    return RecordScreen(
      title: 'Users',
      code: 'Mockup.user.getAll()',
      note:
          '15 people. Each one has a name, photo, email, job, address and '
          'more. If a photo cannot load, MockAvatar shows initials.',
      itemCount: users.length,
      itemBuilder: (context, i) {
        final user = users[i];
        final name = '${user.firstName} ${user.lastName}';
        return ListTile(
          leading: ClipOval(
            child: Image.network(
              user.image ?? '',
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) => MockAvatar(name: name),
            ),
          ),
          title: Text(name),
          subtitle: Text('${user.occupation} · ${user.address?.city}'),
          trailing: Text(
            '${user.age} yrs',
            style: Theme.of(context).textTheme.labelLarge,
          ),
        );
      },
    );
  }
}
