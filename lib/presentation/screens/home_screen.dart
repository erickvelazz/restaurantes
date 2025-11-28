import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/data/datasources/restaurante_datasource.dart';
import 'package:myapp/data/repositories/restaurante_repository_impl.dart';
import 'package:myapp/domain/entities/restaurante.dart';
import 'package:myapp/domain/repositories/restaurante_repository.dart';
import 'package:myapp/presentation/widgets/restaurante_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Restaurante>> _restaurantes;
  final RestauranteRepository restauranteRepository = RestauranteRepositoryImpl(dataSource: RestauranteDataSource());

  @override
  void initState() {
    super.initState();
    _restaurantes = restauranteRepository.getRestaurantes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Guía de Restaurantes',
          style: GoogleFonts.lato(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.redAccent,
      ),
      body: FutureBuilder<List<Restaurante>>(
        future: _restaurantes,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return RestauranteCard(restaurante: snapshot.data![index]);
              },
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
