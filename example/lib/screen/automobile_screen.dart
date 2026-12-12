import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

class AutomobileScreen extends StatelessWidget {
  const AutomobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cars = Mockup.automobile.getAll();
    final text = Theme.of(context).textTheme;
    return RecordScreen(
      title: 'Cars',
      code: 'Mockup.automobile.getAll()',
      note:
          '20 cars with make, model, year, fuel, power and rating. '
          'The pictures are MockImage placeholders.',
      itemCount: cars.length,
      itemBuilder: (context, i) {
        final car = cars[i];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MockImage(height: 110, seed: car.id, text: car.make),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${car.make} ${car.model}', style: text.titleMedium),
                    const SizedBox(height: 4),
                    Text(car.shortDescription ?? '', style: text.bodyMedium),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        InfoChip('${car.year}', icon: Icons.event),
                        InfoChip(
                          car.fuelType ?? '',
                          icon: car.fuelType == 'Electric'
                              ? Icons.bolt
                              : Icons.local_gas_station,
                        ),
                        InfoChip('${car.horsepower} hp', icon: Icons.speed),
                        InfoChip('${car.rating}', icon: Icons.star),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
