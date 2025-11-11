

import '../model/reajuste_modelo.dart';

class ReajusteControlador {
  final ReajusteModelo _modelo = ReajusteModelo();

  /// Validar
  Map<String, String?> calcularReajuste(
      String antiguedadTexto, String sueldoTexto) {

    // VALIDAR
    if (antiguedadTexto.isEmpty || sueldoTexto.isEmpty) {
      return {'error': 'Error: Ambos campos deben llenarse con los valores positivos moyeres que cero y si hay algun decimal usando el punto ( . ).'};
    }

    int? antiguedad = int.tryParse(antiguedadTexto);
    if (antiguedad == null) {
      return {'error': 'error: La antigüedad debe ser un número entero (Ej: 10).'};
    }

    double? sueldoActual = double.tryParse(sueldoTexto);
    if (sueldoActual == null) {
      return {'error': 'eroor: El sueldo debe ser un número positivo '};
    }

    if (antiguedad < 0) {
      return {'error': 'error: La antigüedad no puede ser negativa.'};
    }

    if (sueldoActual <= 0) {
      return {'error': 'error: El sueldo actual debe ser un valor positivo.'};
    }



    _modelo.calcular(antiguedad, sueldoActual);

    // PREPARAR RESPUESTA

    String porcentajeFormateado =
    (_modelo.porcentajeAumento * 100).toStringAsFixed(0);
    String nuevoSueldoFormateado = _modelo.nuevoSueldo.toStringAsFixed(2);


    return {
      'error': null, // ya no hay errores
      'antiguedad': '$antiguedad años',
      'sueldoAnterior': '\$ ${sueldoActual.toStringAsFixed(2)}',
      'porcentaje': '$porcentajeFormateado%',
      'nuevoSueldo': '\$ $nuevoSueldoFormateado',

      // la frase del peido
      'explicativo': 'Se aplicó un $porcentajeFormateado% de reajuste'
    };
  }
}