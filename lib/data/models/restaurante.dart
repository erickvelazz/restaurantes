class Restaurante {
  final String nombre;
  final String tipoCocina;
  final String direccion;
  final String horario;
  final String descripcion;
  final String imagen;
  final double calificacion;

  Restaurante({
    required this.nombre,
    required this.tipoCocina,
    required this.direccion,
    required this.horario,
    required this.descripcion,
    required this.imagen,
    required this.calificacion,
  });

  factory Restaurante.fromJson(Map<String, dynamic> json) {
    return Restaurante(
      nombre: json['nombre'],
      tipoCocina: json['tipo_cocina'],
      direccion: json['direccion'],
      horario: json['horario'],
      descripcion: json['descripcion'],
      imagen: json['imagen'],
      calificacion: json['calificacion'].toDouble(),
    );
  }
}
