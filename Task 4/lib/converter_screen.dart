import 'package:flutter/material.dart';

import 'conversions.dart';

/// One screen reused for length, weight and temperature.
class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key, required this.category});

  final UnitCategory category;

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final _controller = TextEditingController();
  late Unit _from = widget.category.units[0];
  late Unit _to = widget.category.units[1];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _result {
    final text = _controller.text.trim();
    if (text.isEmpty) return 'Enter a value';
    final value = double.tryParse(text);
    if (value == null || !value.isFinite) return 'Enter a valid number';
    final output = convert(value, _from, _to);
    return '${formatNumber(value)} ${_from.symbol} = '
        '${formatNumber(output)} ${_to.symbol}';
  }

  Widget _dropdown(
    String key,
    String label,
    Unit selected,
    void Function(Unit) onPicked,
  ) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Unit>(
          key: Key(key),
          value: selected,
          isExpanded: true,
          isDense: true,
          items: [
            for (final unit in widget.category.units)
              DropdownMenuItem(
                value: unit,
                child: Text('${unit.name} (${unit.symbol})'),
              ),
          ],
          onChanged: (unit) {
            if (unit != null) setState(() => onPicked(unit));
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.category.title} Converter')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _controller,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),
            decoration: const InputDecoration(
              labelText: 'Value',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          _dropdown('fromUnit', 'From', _from, (u) => _from = u),
          const SizedBox(height: 16),
          _dropdown('toUnit', 'To', _to, (u) => _to = u),
          const SizedBox(height: 24),
          Text(
            _result,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          // POP: return to the home menu.
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Back to menu'),
          ),
        ],
      ),
    );
  }
}
