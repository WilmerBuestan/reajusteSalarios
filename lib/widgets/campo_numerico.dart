import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CampoNumerico extends StatelessWidget {
  final TextEditingController controlador;
  final String etiqueta;
  final String pista;
  final IconData icono;
  final bool soloEnteros;

  const CampoNumerico({
    Key? key,
    required this.controlador,
    required this.etiqueta,
    required this.pista,
    required this.icono,
    this.soloEnteros = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controlador,
      decoration: InputDecoration(
        labelText: etiqueta,
        hintText: pista,
        prefixIcon: Icon(icono),
      ),
      // Define el tipo de teclado para poner solo enteros
      keyboardType: soloEnteros
          ? TextInputType.number
          : const TextInputType.numberWithOptions(decimal: true),
      // Defie los filtros de entrada
      inputFormatters: soloEnteros
          ? [FilteringTextInputFormatter.digitsOnly]
          : [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*'))],
    );
  }
}