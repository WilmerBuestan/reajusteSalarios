class ReajusteModelo {
  // Atributos
  double porcentajeAumento = 0.0;
  double nuevoSueldo = 0.0;

  /// lógica de negocio
  void calcular(int antiguedad, double sueldoActual) {
    // regla 1: 20 años o más
    if (antiguedad >= 20) {
      porcentajeAumento = 0.15; // 15%
    }
    // regla 2: Más de 10 y menos de 20 años
    else if (antiguedad > 10) {
      if (sueldoActual <= 300) {
        porcentajeAumento = 0.14; // 14%
      } else if (sueldoActual <= 500) {
        porcentajeAumento = 0.12; // 12%
      } else {
        porcentajeAumento = 0.10; // 10%
      }
    }
    //regla 3:10 años o menos
    else {
      if (sueldoActual <= 300) {
        porcentajeAumento = 0.12; // 12%
      } else if (sueldoActual <= 500) {
        porcentajeAumento = 0.10; // 10%
      } else {
        porcentajeAumento = 0.08; // 8%
      }
    }

    // calculo final nuevo sueldo final final
    nuevoSueldo = sueldoActual + (sueldoActual * porcentajeAumento);
  }
}