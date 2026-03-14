import 'package:flutter/material.dart';
import 'package:gestion_fondos/core/constansts/app_constans.dart';
import 'package:gestion_fondos/presentation/pages/transacciones_page.dart';
import 'package:gestion_fondos/presentation/providers/fondo_provider.dart';
import 'package:gestion_fondos/presentation/widgets/home/cargar_contenido.dart';
import 'package:provider/provider.dart';        

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Cargar fondos al iniciar
    Future.microtask(() {
      context.read<FondoProvider>().cargarFondos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FondoProvider>(
      builder: (context, fondoProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(AppConstants.appNombre),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            actions: [
              IconButton(
                icon: const Icon(Icons.history),
                onPressed: () => _navigateToTransactions(context),
                tooltip: 'Historial de transacciones',
              ),
            ],
          ),
          body: _buildBody(fondoProvider),
        );
      },
    );
  }

  Widget _buildBody(FondoProvider fondoProvider) {
    return switch (fondoProvider.status) {
      FondoStatus.initial => Center(
          child: Text('Bienvenido a ${AppConstants.appNombre}'),
        ),
      FondoStatus.loading => const Center(
          child: CircularProgressIndicator(),
        ),
      FondoStatus.error => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 64,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 16),
              Text(
                'Error al cargar los fondos',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(fondoProvider.error ?? 'Error desconocido'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => fondoProvider.cargarFondos(),
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      FondoStatus.loaded => CargarContenido(fondoProvider: fondoProvider),
    };
  } 

  void _navigateToTransactions(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TransaccionesPage(),
      ),
    );
  }
}