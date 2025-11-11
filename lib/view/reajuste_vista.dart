import 'package:flutter/material.dart';
import '../controller/reajuste_controlador.dart';
import '../widgets/area_resultado.dart';
import '../widgets/campo_numerico.dart';

class ReajusteVista extends StatefulWidget {
  const ReajusteVista({Key? key}) : super(key: key);

  @override
  State<ReajusteVista> createState() => _ReajusteVistaState();
}

class _ReajusteVistaState extends State<ReajusteVista> {
  final ReajusteControlador _controlador = ReajusteControlador();



  // controladore pa leer el text



  final TextEditingController _antiguedadControlador = TextEditingController();
  final TextEditingController _sueldoControlador = TextEditingController();

  // variables para los resultados
  String? _errorMsg;
  String? _antiguedadRes;
  String? _sueldoAnteriorRes;
  String? _porcentajeRes;
  String? _nuevoSueldoRes;
  String? _explicativoRes;

  /// metodo del botón calcular
  void _calcularReajuste() {
    String antiguedadTexto = _antiguedadControlador.text;
    String sueldoTexto = _sueldoControlador.text;

    // lllama al controlador
    var resultado = _controlador.calcularReajuste(antiguedadTexto, sueldoTexto);

    // actualiza el estado con los resultados que devolvió el controlador
    setState(() {
      _errorMsg = resultado['error'];
      // Si no hay error, actualiza los demás
      if (_errorMsg == null) {
        _antiguedadRes = resultado['antiguedad'];
        _sueldoAnteriorRes = resultado['sueldoAnterior'];
        _porcentajeRes = resultado['porcentaje'];
        _nuevoSueldoRes = resultado['nuevoSueldo'];
        _explicativoRes = resultado['explicativo'];
      } else {
        // Si hay error, limpia los resultados anteriores
        _reiniciarValores();
      }
    });
  }

  /// metodo para el botón del reset
  void _reiniciarCalculo() {
    setState(() {
      _antiguedadControlador.clear();
      _sueldoControlador.clear();
      _errorMsg = null;
      _reiniciarValores();
    });
  }

  //  limpiar solo los valores de resultado
  void _reiniciarValores() {
    _antiguedadRes = null;
    _sueldoAnteriorRes = null;
    _porcentajeRes = null;
    _nuevoSueldoRes = null;
    _explicativoRes = null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reajuste del sueldo de Empleados'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              //  los widgets
              CampoNumerico(
                controlador: _antiguedadControlador,
                etiqueta: 'Antigüedad (en años)',
                pista: 'Ej: 5',
                icono: Icons.calendar_today,
                soloEnteros: true,
              ),
              const SizedBox(height: 14.0),

              CampoNumerico(
                controlador: _sueldoControlador,
                etiqueta: 'Sueldo Actual (Ejemplo: USD 300)',
                pista: 'Ejemplo: USD 450',
                icono: Icons.attach_money,
              ),
              const SizedBox(height: 23.0),

              //  fila con dos botones
              Row(
                children: [
                  // boton de reset
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _reiniciarCalculo,
                      child: const Text('Reiniciar'),
                    ),
                  ),
                  const SizedBox(width: 15.0),
                  // boton de Calcular
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _calcularReajuste,
                      child: const Text('Calcular reajuste'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28.0),

              // widget de area resultado
              AreaResultado(
                errorMsg: _errorMsg,
                antiguedad: _antiguedadRes,
                sueldoAnterior: _sueldoAnteriorRes,
                porcentaje: _porcentajeRes,
                nuevoSueldo: _nuevoSueldoRes,
                explicativo: _explicativoRes,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _antiguedadControlador.dispose();
    _sueldoControlador.dispose();
    super.dispose();
  }
}