import 'package:flutter/material.dart';
import 'package:gestion_fondos/core/constansts/app_constans.dart';
import 'package:gestion_fondos/data/datasourses/fondo_local_dto_imp.dart';
import 'package:gestion_fondos/data/repositories/fondo_repository_imp.dart';
import 'package:gestion_fondos/domain/usecases/get_transaciones.dart';
import 'package:gestion_fondos/presentation/pages/home_page.dart';
import 'package:gestion_fondos/presentation/providers/fondo_provider.dart';
import 'package:gestion_fondos/presentation/providers/transaccion_provider.dart';
import 'package:provider/provider.dart';

void main() async {

  final datasource = FondoLocalDtoImp();

  runApp(MultiProvider(
    providers: [
        ChangeNotifierProvider(
          create: (_) => FondoProvider.create(datasource),
        ),
        ChangeNotifierProvider(
          create: (_) => TransaccionProvider(
            getTransacciones: GetTransacciones(
              FondoRepositoryImpl(datasource),
            ),
          ),
        ),
      ],
    child: const MainApp(),
  ));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion de Fondos',
      debugShowCheckedModeBanner: false,
      theme: AppConstants.appTheme,
      home: const HomePage(),
    );
  }
}
