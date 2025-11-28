import 'package:myapp/data/datasources/restaurante_datasource.dart';
import 'package:myapp/domain/entities/restaurante.dart' as domain;
import 'package:myapp/data/models/restaurante.dart' as data;
import 'package:myapp/domain/repositories/restaurante_repository.dart';

class RestauranteRepositoryImpl implements RestauranteRepository {
  final RestauranteDataSource dataSource;

  RestauranteRepositoryImpl({required this.dataSource});

  @override
  Future<List<domain.Restaurante>> getRestaurantes() async {
    final List<data.Restaurante> dataRestaurantes = await dataSource.getRestaurantes();
    return dataRestaurantes.map((dataRestaurante) => domain.Restaurante(
      nombre: dataRestaurante.nombre,
      tipoCocina: dataRestaurante.tipoCocina,
      direccion: dataRestaurante.direccion,
      horario: dataRestaurante.horario,
      descripcion: dataRestaurante.descripcion,
      imagen: dataRestaurante.imagen,
      calificacion: dataRestaurante.calificacion,
    )).toList();
  }
}
