import 'package:flutter/material.dart';

class TrianguloPage extends StatefulWidget {
  const TrianguloPage({super.key, this.title = 'Triángulo'});

  final String title;

  @override
  State<TrianguloPage> createState() => _TrianguloPageState();
}

class _TrianguloPageState extends State<TrianguloPage> {
  final TextEditingController baseController = TextEditingController();
  final TextEditingController alturaController = TextEditingController();
  double resultado = 0;

  @override
  void dispose() {
    baseController.dispose();
    alturaController.dispose();
    super.dispose();
  }

  void _calcularArea() {
    final double? b = double.tryParse(baseController.text.trim());
    final double? h = double.tryParse(alturaController.text.trim());
    if (b == null || h == null || b <= 0 || h <= 0) return;

    setState(() {
      resultado = (b * h) / 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: baseController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Base',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: alturaController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Altura',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calcularArea,
              child: const Text('Calcular Área'),
            ),
            const SizedBox(height: 16),
            Text(
              'Resultado: $resultado',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}