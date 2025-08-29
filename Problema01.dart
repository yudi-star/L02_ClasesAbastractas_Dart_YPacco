class Drone {
  String id;
  double capacidadCargaKg;
  int autonomiaMin;

  
  Drone({
    required this.id,
    required this.capacidadCargaKg,
    required this.autonomiaMin,
  });

  
  void mostrarFicha() {
    print('Ficha Drone -> ID: $id, Carga: ${capacidadCargaKg}Kg, Autonomía: ${autonomiaMin} min.');
  }
}


class DroneMaritimo extends Drone {
  bool resistenciaCorrosion;


  DroneMaritimo({
    required String id,
    required double capacidadCargaKg,
    required int autonomiaMin,
    required this.resistenciaCorrosion,
  }) : super(
          id: id,
          capacidadCargaKg: capacidadCargaKg,
          autonomiaMin: autonomiaMin,
        );


  @override
  void mostrarFicha() {
    print('Ficha Drone Marítimo -> ID: $id, Carga: ${capacidadCargaKg}Kg, Autonomía: ${autonomiaMin} min, Anti-corrosión: $resistenciaCorrosion');
  }
}


void main() {
  print('--- PREGUNTA 01 ---');

  
  final droneBasico = Drone(
    id: 'DX-100',
    capacidadCargaKg: 5.5,
    autonomiaMin: 30,
  );
  droneBasico.mostrarFicha();

  
  final droneAcuatico = DroneMaritimo(
    id: 'Sea-Rider-5',
    capacidadCargaKg: 15.0,
    autonomiaMin: 90,
    resistenciaCorrosion: true,
  );
  droneAcuatico.mostrarFicha();
}