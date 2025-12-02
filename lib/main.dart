import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CalculadoraScreen(),
    );
  }
}

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  double? numero1 = 0;
  double? numero2 = 0;
  String resultado = '';

  void somar() {
    setState(() {
      if (numero1 != null && numero2 != null) {
        resultado = (numero1! + numero2!).toString();
      } else {
        resultado = 'Valores inválidos';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Número 1'),
              onChanged: (value) {
                numero1 = double.tryParse(value);
              },
            ),
            const SizedBox(height: 16),
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Número 2'),
              onChanged: (value) {
                numero2 = double.tryParse(value);
              },
            ),
            const SizedBox(height: 32),
            ElevatedButton(onPressed: somar, child: const Text('Somar')),
            const SizedBox(height: 32),
            Text('Resultado: $resultado', style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
