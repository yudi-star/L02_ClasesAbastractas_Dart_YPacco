abstract class Trabajador {
  String nombre;
  double salarioMensual;

  Trabajador({
    required this.nombre,
    required this.salarioMensual,
  });


  double calcularBonificacion();
}


class AdministradorSistemas extends Trabajador {

  AdministradorSistemas({
    required String nombre,
    required double salarioMensual,
  }) : super(nombre: nombre, salarioMensual: salarioMensual);

  
  @override
  double calcularBonificacion() {
    return salarioMensual * 0.18;
  }
}

class TecnicoSoporte extends Trabajador {
  
  TecnicoSoporte({
    required String nombre,
    required double salarioMensual,
  }) : super(nombre: nombre, salarioMensual: salarioMensual);

  // Implementación con una lógica diferente.
  // Bonificación del 10%.
  @override
  double calcularBonificacion() {
    return salarioMensual * 0.10;
  }
}


void main() {
  print('--- PREGUNTA 03 ---');
  
 
  final trabajadores = <Trabajador>[
    AdministradorSistemas(nombre: 'Yudith Pacco', salarioMensual: 4500.0),
    TecnicoSoporte(nombre: 'Carlitos Rojas', salarioMensual: 2800.0),
    TecnicoSoporte(nombre: 'Maria Lozano', salarioMensual: 2950.0),
  ];


  for (final trabajador in trabajadores) {
    print('--------------------');
    print('Datos: ${trabajador.nombre}, Salario: S/ ${trabajador.salarioMensual}');
    
 
    final bonificacion = trabajador.calcularBonificacion();
    print('Bonificación Calculada: S/ ${bonificacion.toStringAsFixed(2)}');
  }
}