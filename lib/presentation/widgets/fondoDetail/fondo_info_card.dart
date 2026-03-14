import 'package:flutter/material.dart';
import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';

class FondoInfoCard extends StatelessWidget {
  final Fondo fondo;
  final double saldoUsuario;

  const FondoInfoCard({
    super.key,
    required this.fondo,
    required this.saldoUsuario,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Categoria
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: _getCategoryColor(fondo.categoria).withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                fondo.categoria,
                style: TextStyle(
                  color: _getCategoryColor(fondo.categoria),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Nombre completo
            Text(
              fondo.nombre,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),

            // Monto minimo
            Row(
              children: [
                const Icon(Icons.attach_money, color: Colors.green),
                const SizedBox(width: 8),
                Text(
                  'Monto minimo: ${fondo.montoMinimo}',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Saldo disponible
            Row(
              children: [
                const Icon(Icons.account_balance_wallet, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  'Tu saldo: $saldoUsuario',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    return switch (category) {
      'FPV' => Colors.blue,
      'FIC' => Colors.purple,
      _ => Colors.grey,
    };
  }
}
