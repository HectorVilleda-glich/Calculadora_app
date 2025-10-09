import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora Simple',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CalculadoraPage(),
    );
  }
}

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();
  String resultado = '';

  void calcular(String operacion) {
    final texto1 = num1Controller.text.trim();
    final texto2 = num2Controller.text.trim();

    // Validar si los campos están vacíos
    if (texto1.isEmpty || texto2.isEmpty) {
      setState(() {
        resultado = 'Por favor ingresa ambos números.';
      });
      return;
    }

    final double? num1 = double.tryParse(texto1);
    final double? num2 = double.tryParse(texto2);

    // Validar si son números válidos
    if (num1 == null || num2 == null) {
      setState(() {
        resultado = 'Solo se permiten números.';
      });
      return;
    }

    double res;

    switch (operacion) {
      case '+':
        res = num1 + num2;
        break;
      case '-':
        res = num1 - num2;
        break;
      case '*':
        res = num1 * num2;
        break;
      case '/':
        if (num2 == 0) {
          setState(() {
            resultado = 'No se puede dividir entre cero.';
          });
          return;
        }
        res = num1 / num2;
        break;
      default:
        res = 0;
    }

    setState(() {
      resultado = 'Este es el resultado: $res';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora Simple'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número 1',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número 2',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => calcular('+'),
                  child: const Text('➕ Sumar'),
                ),
                ElevatedButton(
                  onPressed: () => calcular('-'),
                  child: const Text('➖ Restar'),
                ),
                ElevatedButton(
                  onPressed: () => calcular('*'),
                  child: const Text('✖️ Multiplicar'),
                ),
                ElevatedButton(
                  onPressed: () => calcular('/'),
                  child: const Text('➗ Dividir'),
                ),
              ],
            ),
            const SizedBox(height: 25),
            Text(
              resultado,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
