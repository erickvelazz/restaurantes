import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:myapp/data/models/restaurante.dart';

class RestauranteDataSource {
  Future<List<Restaurante>> getRestaurantes() async {
    final String response = await rootBundle.loadString('datos.json');
    final data = await json.decode(response) as List;
    return data.map((json) => Restaurante.fromJson(json)).toList();
  }
}
