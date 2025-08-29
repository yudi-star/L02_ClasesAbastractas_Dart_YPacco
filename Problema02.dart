class BicicletaSmart {
  String marca;
  String modelo;
  int anio;
  bool tieneGPS;
  bool tieneMonitorRitmo;

  
  BicicletaSmart({
    required this.marca,
    required this.modelo,
    required this.anio,
    required this.tieneGPS,
    required this.tieneMonitorRitmo,
  });

 
  BicicletaSmart.basica({
    required String marca,
    required String modelo,
    required int anio,
  }) : this(
          marca: marca,
          modelo: modelo,
          anio: anio,
          tieneGPS: false, // Valor por defecto
          tieneMonitorRitmo: false, // Valor por defecto
        );

 
  BicicletaSmart.premium({
    required String marca,
    required String modelo,
    required int anio,
  }) : this(
          marca: marca,
          modelo: modelo,
          anio: anio,
          tieneGPS: true, // Valor por defecto
          tieneMonitorRitmo: true, // Valor por defecto
        );

  
  void descripcion() {
    print('  - Modelo: $marca $modelo ($anio)');
    print('  - GPS Integrado: ${tieneGPS ? "Sí" : "No"}');
    print('  - Monitor de Ritmo Cardíaco: ${tieneMonitorRitmo ? "Sí" : "No"}');
  }
}


void main() {
  print('--- PREGUNTA02 ---');

  

  final biciBasica = BicicletaSmart.basica(
    marca: 'Trek',
    modelo: 'Marlin 5',
    anio: 2024,
  );
  print('Bicicleta Básica:');
  biciBasica.descripcion();

  print(''); 

  final biciPremium = BicicletaSmart.premium(
    marca: 'Specialized',
    modelo: 'Turbo Levo',
    anio: 2025,
  );
  print('Bicicleta Premium:');
  biciPremium.descripcion();
}