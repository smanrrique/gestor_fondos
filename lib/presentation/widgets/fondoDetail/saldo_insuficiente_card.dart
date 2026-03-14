import 'package:flutter/material.dart';
import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';

class SaldoInsuficienteCard extends StatelessWidget {
  final Fondo fondo;

  const SaldoInsuficienteCard({
    super.key,
    required this.fondo,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.red.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.warning, color: Colors.red.shade700),
                const SizedBox(width: 8),
                Text(
                  'Saldo insuficiente',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade700,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'No tienes saldo suficiente para suscribirte a este fondo. '
              'El monto minimo requerido es \$${fondo.montoMinimo.toStringAsFixed(0)}.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
