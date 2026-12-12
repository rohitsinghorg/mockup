import 'package:material_ui/material_ui.dart';
import 'package:mockup/mockup.dart';

import '../widgets/demo_widgets.dart';

class NumberScreen extends StatelessWidget {
  const NumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GeneratorScreen(
      title: 'Numbers',
      note:
          'Numbers, prices, colors, phone numbers and IP addresses. '
          'Tap "New values" to make new ones.',
      generators: [
        Generator(
          'A number from 100 to 999',
          'Mockup.number.randomDigit(100, 999)',
          () => '${Mockup.number.randomDigit(100, 999)}',
        ),
        Generator(
          'A price up to 500',
          'Mockup.number.randomPrice(max: 500)',
          () => Mockup.number.randomPrice(max: 500).toStringAsFixed(2),
        ),
        Generator(
          'Yes or no (true 8 times out of 10)',
          'Mockup.number.randomBool(0.8)',
          () => '${Mockup.number.randomBool(0.8)}',
        ),
        Generator(
          'A color',
          'Mockup.number.randomHexColor()',
          Mockup.number.randomHexColor,
          preview: (hex) => Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Color(int.parse('FF${hex.substring(1)}', radix: 16)),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        Generator(
          'A phone number (never a real one)',
          'Mockup.number.randomPhoneNumber()',
          Mockup.number.randomPhoneNumber,
        ),
        Generator(
          '8 binary digits',
          'Mockup.number.randomBinaryString(8)',
          () => Mockup.number.randomBinaryString(8),
        ),
        Generator(
          '6 hex digits',
          'Mockup.number.randomHexString(6)',
          () => Mockup.number.randomHexString(6),
        ),
        Generator(
          'An IPv4 address',
          'Mockup.number.randomIPv4()',
          Mockup.number.randomIPv4,
        ),
        Generator(
          'An IPv6 address',
          'Mockup.number.randomIPv6()',
          Mockup.number.randomIPv6,
        ),
      ],
    );
  }
}
