import 'package:flutter/material.dart';
import 'dart:math';

class CalFinancieraPage extends StatefulWidget {
  const CalFinancieraPage({super.key});

  @override
  State<CalFinancieraPage> createState() => _CalFinancieraPageState();
}

class _CalFinancieraPageState extends State<CalFinancieraPage> {
  final TextEditingController montoController = TextEditingController();
  final TextEditingController interesController = TextEditingController();
  final TextEditingController tiempoController = TextEditingController();

  String resultado = '';

  void calcularPrestamo() {
    final montoTxt = montoController.text.trim();
    final interesTxt = interesController.text.trim();
    final tiempoTxt = tiempoController.text.trim();

    if (montoTxt.isEmpty || interesTxt.isEmpty || tiempoTxt.isEmpty) {
      setState(() {
        resultado = 'Por favor completa todos los campos.';
      });
      return;
    }

    final double? monto = double.tryParse(montoTxt);
    final double? interes = double.tryParse(interesTxt);
    final double? tiempo = double.tryParse(tiempoTxt);

    if (monto == null || interes == null || tiempo == null) {
      setState(() {
        resultado = 'Solo se permiten números.';
      });
      return;
    }

    // Fórmula para calcular cuota mensual (interés compuesto)
    final tasaMensual = interes / 100 / 12;
    final meses = tiempo * 12;

    // Evitar división por cero
    if (tasaMensual == 0) {
      final total = monto;
      final cuota = monto / meses;
      setState(() {
        resultado =
            ' Total a pagar: \Lps${total.toStringAsFixed(2)}\n Cuota mensual: \Lps${cuota.toStringAsFixed(2)}';
      });
      return;
    }

    final double cuota = monto *
        (tasaMensual * pow(1 + tasaMensual, meses)) /
        (pow(1 + tasaMensual, meses) - 1);

    final double total = cuota * meses;
    final double interesTotal = total - monto;

    setState(() {
      resultado = '''
 Monto del préstamo: \Lps${monto.toStringAsFixed(2)}
 Interés total: \Lps${interesTotal.toStringAsFixed(2)}
 Total a pagar: \Lps${total.toStringAsFixed(2)}
 Cuota mensual: \Lps${cuota.toStringAsFixed(2)}
      ''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora Financiera'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: montoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Monto del préstamo',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: interesController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tasa de interés anual (%)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: tiempoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tiempo en años',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: calcularPrestamo,
              icon: const Icon(Icons.calculate_outlined),
              label: const Text(
                'Calcular',
                style: TextStyle(fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 25),
            Text(
              resultado,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
