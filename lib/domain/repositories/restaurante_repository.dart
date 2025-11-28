import 'package:myapp/domain/entities/restaurante.dart';

abstract class RestauranteRepository {
  Future<List<Restaurante>> getRestaurantes();
}
