import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'tip_math.dart';

/// Change this to use another currency.
const String currency = '₹';

void main() => runApp(const TipCalculatorApp());

class TipCalculatorApp extends StatelessWidget {
  const TipCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tip Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F6B5C)),
      ),
      home: const TipCalculatorScreen(),
    );
  }
}

class TipCalculatorScreen extends StatefulWidget {
  const TipCalculatorScreen({super.key});

  @override
  State<TipCalculatorScreen> createState() => _TipCalculatorScreenState();
}

class _TipCalculatorScreenState extends State<TipCalculatorScreen> {
  static const int minPeople = 1;
  static const int maxPeople = 50;

  // Up to 7 digits, then an optional decimal point and 2 decimals.
  static final RegExp _amountPattern = RegExp(r'^\d{0,7}(\.\d{0,2})?$');

  final TextEditingController _billController = TextEditingController();

  // The state: when any of these change, setState redraws the screen.
  double _bill = 0;
  double _tipPercent = 10;
  int _people = minPeople;

  @override
  void dispose() {
    _billController.dispose();
    super.dispose();
  }

  void _onBillChanged(String text) {
    setState(() {
      // An empty field or a lone "." counts as zero.
      _bill = double.tryParse(text) ?? 0;
    });
  }

  void _changePeople(int change) {
    setState(() {
      _people = (_people + change).clamp(minPeople, maxPeople).toInt();
    });
  }

  void _reset() {
    setState(() {
      _billController.clear();
      _bill = 0;
      _tipPercent = 10;
      _people = minPeople;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final result = calculateTip(
      bill: _bill,
      tipPercent: _tipPercent,
      people: _people,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tip Calculator'),
        actions: [
          IconButton(
            key: const Key('reset'),
            tooltip: 'Reset',
            icon: const Icon(Icons.refresh),
            onPressed: _reset,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildResultCard(theme, result),
                const SizedBox(height: 28),
                TextField(
                  key: const Key('billField'),
                  controller: _billController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    // Reject any edit that would make the amount invalid.
                    TextInputFormatter.withFunction(
                      (oldValue, newValue) =>
                          _amountPattern.hasMatch(newValue.text)
                          ? newValue
                          : oldValue,
                    ),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Bill amount',
                    prefixText: '$currency ',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: _onBillChanged,
                ),
                const SizedBox(height: 28),
                Text(
                  'Tip: ${_tipPercent.round()}%',
                  style: theme.textTheme.titleMedium,
                ),
                Slider(
                  value: _tipPercent,
                  min: 0,
                  max: 30,
                  divisions: 30,
                  label: '${_tipPercent.round()}%',
                  onChanged: (value) => setState(() => _tipPercent = value),
                ),
                const SizedBox(height: 16),
                _buildPeopleRow(theme),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultCard(ThemeData theme, TipResult result) {
    final onColor = theme.colorScheme.onPrimary;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            'Each person pays',
            style: theme.textTheme.titleMedium?.copyWith(color: onColor),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              _money(result.perPerson),
              key: const Key('perPerson'),
              style: theme.textTheme.displayMedium?.copyWith(
                color: onColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Divider(height: 32, color: onColor.withAlpha(102)),
          _buildAmountRow(theme, 'Tip amount', result.tip, const Key('tip')),
          const SizedBox(height: 8),
          _buildAmountRow(
            theme,
            'Total with tip',
            result.total,
            const Key('total'),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountRow(
    ThemeData theme,
    String label,
    double amount,
    Key key,
  ) {
    final style = theme.textTheme.titleMedium?.copyWith(
      color: theme.colorScheme.onPrimary,
    );

    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(_money(amount), key: key, style: style),
      ],
    );
  }

  Widget _buildPeopleRow(ThemeData theme) {
    return Row(
      children: [
        Expanded(
          child: Text('Split between', style: theme.textTheme.titleMedium),
        ),
        IconButton.filledTonal(
          key: const Key('minus'),
          tooltip: 'Remove a person',
          icon: const Icon(Icons.remove),
          // A null callback disables the button.
          onPressed: _people > minPeople ? () => _changePeople(-1) : null,
        ),
        SizedBox(
          width: 56,
          child: Text(
            '$_people',
            key: const Key('people'),
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
        ),
        IconButton.filledTonal(
          key: const Key('plus'),
          tooltip: 'Add a person',
          icon: const Icon(Icons.add),
          onPressed: _people < maxPeople ? () => _changePeople(1) : null,
        ),
      ],
    );
  }

  String _money(double amount) => '$currency${amount.toStringAsFixed(2)}';
}
