import 'package:flutter/material.dart';

class AreaResultado extends StatelessWidget {
  final String? errorMsg;
  final String? antiguedad;
  final String? sueldoAnterior;
  final String? porcentaje;
  final String? nuevoSueldo;
  final String? explicativo;

  const AreaResultado({
    Key? key,
    this.errorMsg,
    this.antiguedad,
    this.sueldoAnterior,
    this.porcentaje,
    this.nuevoSueldo,
    this.explicativo,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // mesnajes de eror
    if (errorMsg != null && errorMsg!.isNotEmpty) {
      return Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: Colors.red.shade200),
        ),
        child: Text(
          errorMsg!,
          style: TextStyle(
            fontSize: 16.0,
            color: Colors.red.shade700,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    // sin calculo todo es null
    if (antiguedad == null) {
      return Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: Colors.blue.shade200),
        ),
        child: const Text(
          'Ingrese los datos para calcular el reajuste.',
          style: TextStyle(
            fontSize: 16.0,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    //todo bien sale el calculo hecho
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // todo lo de resultaods
          _LineaResultado(etiqueta: 'Antigüedad:', valor: antiguedad!),
          _LineaResultado(etiqueta: 'Sueldo Anterior:', valor: sueldoAnterior!),
          _LineaResultado(etiqueta: 'Porcentaje Aplicado:', valor: porcentaje!),
          const Divider(height: 24, thickness: 1),
          // El nuevo sueldo más grande
          Text(
            'Nuevo Sueldo: $nuevoSueldo',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          // mensa de se aplicó un % de reajuste
          Text(
            explicativo!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

// widget para formatear cda linea
class _LineaResultado extends StatelessWidget {
  final String etiqueta;
  final String valor;

  const _LineaResultado({required this.etiqueta, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            etiqueta,
            style: const TextStyle(fontSize: 16, color: Colors.black54),
          ),
          Text(
            valor,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87),
          ),
        ],
      ),
    );
  }
}