import 'package:flutter/material.dart';

import 'conversions.dart';
import 'converter_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (length, Icons.straighten),
      (weight, Icons.monitor_weight_outlined),
      (temperature, Icons.thermostat),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Unit Converter')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final (category, icon) in items)
            Card(
              child: ListTile(
                leading: Icon(icon),
                title: Text(category.title),
                trailing: const Icon(Icons.chevron_right),
                // PUSH: open the shared screen with this category's units.
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => ConverterScreen(category: category),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
