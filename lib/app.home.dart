import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppHome extends StatefulWidget {
  const AppHome({super.key, required this.title});

  final String title;

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  int pagina = 0; // 0 = Triángulo, 1 = Círculo, 2 = Rectángulo

  final TextEditingController base = TextEditingController();
  final TextEditingController altura = TextEditingController();
  final TextEditingController radio = TextEditingController();

  double resultado = 0;
  String? error;

  // Paleta sobria y armónica
  static const Color _fondoApp = Color(0xFFF6F7F9);
  static const Color _barraSuperior = Color(0xFF2B3A4A);
  static const Color _textoPrincipal = Color(0xFF1F2933);
  static const Color _bordeSuave = Color(0xFFD5DCE4);
  static const Color _rellenoCampo = Color(0xFFFFFFFF);
  static const Color _tarjetaResultado = Color(0xFFE9EEF3);
  static const Color _tarjetaError = Color(0xFFFBEAE8);
  static const Color _textoError = Color(0xFF9B2C2C);

  @override
  void dispose() {
    base.dispose();
    altura.dispose();
    radio.dispose();
    super.dispose();
  }

  void _cambiarPagina(int nuevoIndice) {
    setState(() {
      pagina = nuevoIndice;
      resultado = 0;
      error = null;
    });
  }

  (double?, double?) _leerBaseAltura() {
    final double? b = double.tryParse(base.text.trim());
    final double? h = double.tryParse(altura.text.trim());
    if (b == null || h == null || b <= 0 || h <= 0) {
      setState(() => error = 'Ingresa Base y Altura mayores que 0.');
      return (null, null);
    }
    return (b, h);
  }

  double? _leerRadio() {
    final double? r = double.tryParse(radio.text.trim());
    if (r == null || r <= 0) {
      setState(() => error = 'Ingresa un Radio mayor que 0.');
      return null;
    }
    return r;
  }

  void _calcularArea() {
    setState(() => error = null);

    if (pagina == 0) {
      final (b, h) = _leerBaseAltura();
      if (b == null || h == null) return;
      setState(() => resultado = (b * h) / 2);
    } else if (pagina == 1) {
      final double? r = _leerRadio();
      if (r == null) return;
      setState(() => resultado = pi * pow(r, 2));
    } else {
      final (b, h) = _leerBaseAltura();
      if (b == null || h == null) return;
      setState(() => resultado = b * h);
    }
  }

  void _calcularPerimetro() {
    setState(() => error = null);

    if (pagina == 0) {
      final (b, h) = _leerBaseAltura();
      if (b == null || h == null) return;
      // Asume triángulo rectángulo con base y altura como catetos.
      final double hipotenusa = sqrt((b * b) + (h * h));
      setState(() => resultado = b + h + hipotenusa);
    } else if (pagina == 1) {
      final double? r = _leerRadio();
      if (r == null) return;
      setState(() => resultado = 2 * pi * r);
    } else {
      final (b, h) = _leerBaseAltura();
      if (b == null || h == null) return;
      setState(() => resultado = 2 * (b + h));
    }
  }

  String _nombreFigura() {
    switch (pagina) {
      case 0:
        return "Triángulo";
      case 1:
        return "Círculo";
      default:
        return "Rectángulo";
    }
  }

  Color _colorFigura() {
    switch (pagina) {
      case 0:
        return const Color(0xFF3B6978); // Azul petróleo suave
      case 1:
        return const Color(0xFF4A7C59); // Verde salvia moderado
      default:
        return const Color(0xFF5C5F8A); // Lavanda/índigo apagado
    }
  }

  Widget _campoNumerico({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Color iconColor,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
      ],
      style: const TextStyle(color: _textoPrincipal),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFF52606D)),
        prefixIcon: Icon(icon, color: iconColor),
        filled: true,
        fillColor: _rellenoCampo,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _bordeSuave),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: iconColor, width: 1.5),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String figuraActual = _nombreFigura();
    final Color colorActual = _colorFigura();

    return Scaffold(
      backgroundColor: _fondoApp,
      appBar: AppBar(
        backgroundColor: _barraSuperior,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text('${widget.title} · $figuraActual'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  figuraActual,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: colorActual,
                  ),
                ),
                const SizedBox(height: 16),
                if (pagina == 1) ...[
                  _campoNumerico(
                    controller: radio,
                    label: "Radio",
                    icon: Icons.radio_button_unchecked,
                    iconColor: const Color(0xFF4A7C59),
                  ),
                ] else ...[
                  _campoNumerico(
                    controller: base,
                    label: "Base",
                    icon: Icons.straighten,
                    iconColor: const Color(0xFF3B6978),
                  ),
                  const SizedBox(height: 10),
                  _campoNumerico(
                    controller: altura,
                    label: "Altura",
                    icon: Icons.height,
                    iconColor: const Color(0xFF52606D),
                  ),
                ],
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorActual,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: _calcularArea,
                        child: const Text('Área'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colorActual,
                          side: BorderSide(color: colorActual),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: _calcularPerimetro,
                        child: const Text('Perímetro'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: error != null ? _tarjetaError : _tarjetaResultado,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: error != null ? const Color(0xFFE5B8B3) : _bordeSuave,
                    ),
                  ),
                  child: Text(
                    error ?? "Resultado ($figuraActual): ${resultado.toStringAsFixed(2)}",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: error != null ? _textoError : _textoPrincipal,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pagina,
        backgroundColor: Colors.white,
        selectedItemColor: colorActual,
        unselectedItemColor: const Color(0xFF7B8794),
        type: BottomNavigationBarType.fixed,
        onTap: _cambiarPagina,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.change_history),
            label: "Triángulo",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.radio_button_unchecked),
            label: "Círculo",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.crop_16_9),
            label: "Rectángulo",
          ),
        ],
      ),
    );
  }
}