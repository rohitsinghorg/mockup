import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

class BuildingScreen extends StatelessWidget {
  const BuildingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final buildings = Mockup.building.getAll();
    return RecordScreen(
      title: 'Buildings',
      code: 'Mockup.building.getAll()',
      note: '19 famous buildings with place, year, floors, height and more.',
      itemCount: buildings.length,
      itemBuilder: (context, i) {
        final b = buildings[i];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: ListTile(
            leading: CircleAvatar(child: Icon(Icons.apartment)),
            title: Text(b.name ?? ''),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  InfoChip(b.location ?? '', icon: Icons.place),
                  InfoChip('${b.yearBuilt}', icon: Icons.event),
                  InfoChip('${b.floors} floors', icon: Icons.layers),
                  InfoChip(b.buildingType ?? ''),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
