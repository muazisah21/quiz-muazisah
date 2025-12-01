import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'calculator_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CalculatorProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Sederhana',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  @override
  Widget build(BuildContext context) {
    final calculator = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                calculator.display,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            flex: 2,
            child: GridView.count(
              crossAxisCount: 4,
              padding: const EdgeInsets.all(16),
              children: [
                _buildButton('7', Colors.grey[800]!, () => calculator.appendNumber('7')),
                _buildButton('8', Colors.grey[800]!, () => calculator.appendNumber('8')),
                _buildButton('9', Colors.grey[800]!, () => calculator.appendNumber('9')),
                _buildButton('÷', Colors.orange, () => calculator.setOperator('/')),
                _buildButton('4', Colors.grey[800]!, () => calculator.appendNumber('4')),
                _buildButton('5', Colors.grey[800]!, () => calculator.appendNumber('5')),
                _buildButton('6', Colors.grey[800]!, () => calculator.appendNumber('6')),
                _buildButton('×', Colors.orange, () => calculator.setOperator('*')),
                _buildButton('1', Colors.grey[800]!, () => calculator.appendNumber('1')),
                _buildButton('2', Colors.grey[800]!, () => calculator.appendNumber('2')),
                _buildButton('3', Colors.grey[800]!, () => calculator.appendNumber('3')),
                _buildButton('-', Colors.orange, () => calculator.setOperator('-')),
                _buildButton('0', Colors.grey[800]!, () => calculator.appendNumber('0')),
                _buildButton('C', Colors.red, () => calculator.clear()),
                _buildButton('=', Colors.green, () => calculator.calculate()),
                _buildButton('+', Colors.orange, () => calculator.setOperator('+')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(String text, Color color, VoidCallback onPressed) {
    return Container(
      margin: const EdgeInsets.all(4),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(20),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
