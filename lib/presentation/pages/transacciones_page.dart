import 'package:flutter/material.dart';
import 'package:gestion_fondos/presentation/providers/transaccion_provider.dart';
import 'package:gestion_fondos/presentation/widgets/transaccion.dart';
import 'package:provider/provider.dart';

/// Pagina que muestra el historial de transacciones
class TransaccionesPage extends StatefulWidget {
  const TransaccionesPage({super.key});

  @override
  State<TransaccionesPage> createState() => _TransaccionesPageState();
}

class _TransaccionesPageState extends State<TransaccionesPage> {
  @override
  void initState() {
    super.initState();
    // Cargar transacciones al iniciar
    Future.microtask(() {
      context.read<TransaccionProvider>().cargarTransacciones();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TransaccionProvider>(
      builder: (context, transaccionProvider, child) {
        final state = transaccionProvider.status;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Historial de Transacciones'),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
          body: _buildBody(state, transaccionProvider),
        );
      },
    );
  }

  Widget _buildBody(TransaccionStatus state, TransaccionProvider transaccionProvider) {
    return switch (state) {
      TransaccionStatus.initial => const Center(
          child: Text('Cargando transacciones...'),
        ),
      TransaccionStatus.loading => const Center(
          child: CircularProgressIndicator(),
        ),
      TransaccionStatus.loaded => transaccionProvider.transacciones.isEmpty
          ? _buildEmptyState()
          : _buildTransactionList(transaccionProvider),
      TransaccionStatus.error => Center(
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
                'Error al cargar las transacciones',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(transaccionProvider.error ?? 'Error desconocido'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => transaccionProvider.cargarTransacciones(),
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
    };
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 80,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            'No hay transacciones',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.grey.shade600,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Suscribete a un fondo para ver tus transacciones aqui',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade500,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionList(TransaccionProvider transaccionProvider) {
    return RefreshIndicator(
      onRefresh: () => transaccionProvider.cargarTransacciones(),
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: transaccionProvider.transacciones.length,
        separatorBuilder: (context, index) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final transaction = transaccionProvider.transacciones[index];
          return TransaccionItem(transaction: transaction);
        },
      ),
    );
  }
}
