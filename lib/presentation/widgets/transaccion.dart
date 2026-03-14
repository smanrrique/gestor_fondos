import 'package:flutter/material.dart';
import 'package:gestion_fondos/core/constansts/app_constans.dart';
import 'package:gestion_fondos/domain/entities/transaccion_entitie.dart';
import 'package:gestion_fondos/presentation/widgets/historialTransaccion/tipo_notificacion.dart';
import 'package:gestion_fondos/presentation/widgets/historialTransaccion/tipo_transaccion.dart';

/// Widget para mostrar una transaccion en la lista
class TransaccionItem extends StatelessWidget {
  final Transaccion transaction;

  const TransaccionItem({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    final isSubscription = transaction.tipo == AppConstants.tipoTransaccionApertura;

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSubscription
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isSubscription ? Icons.add_circle : Icons.remove_circle,
                color: isSubscription ? Colors.green : Colors.red,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction.fondoNombre,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      TipoTransaccion(isSubscription: isSubscription),
                      if (transaction.metodoNotificacion.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        TipoNotificacion(metodoNotificacion: transaction.metodoNotificacion),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    transaction.fecha.toLocal().toString().split(' ')[0],
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                  ),
                ],
              ),
            ),
            
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${isSubscription ? '-' : '+'} ${transaction.monto}',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isSubscription ? Colors.red : Colors.green,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
