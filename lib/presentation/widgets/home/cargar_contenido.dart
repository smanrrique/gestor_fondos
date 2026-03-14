import 'package:flutter/material.dart';
import 'package:gestion_fondos/presentation/providers/fondo_provider.dart';
import 'package:gestion_fondos/presentation/widgets/home/balance_card.dart';
import 'package:gestion_fondos/presentation/widgets/home/fondo_card.dart';

class CargarContenido extends StatelessWidget {
  final FondoProvider fondoProvider;

  const CargarContenido({super.key, required this.fondoProvider});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => fondoProvider.cargarFondos(),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: BalanceCard(balance: fondoProvider.saldoUsuario),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Fondos Disponibles',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final fondo = fondoProvider.fondos[index];
                  final isSubscribed =
                      fondoProvider.fondosSuscritos.contains(fondo.id);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: FondoCard(
                      fondo: fondo,
                      isSubscribed: isSubscribed,
                      saldoUsuario: fondoProvider.saldoUsuario,
                    ),
                  );
                },
                childCount: fondoProvider.fondos.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 20),
          ),
        ],
      ),
    );
  }
}