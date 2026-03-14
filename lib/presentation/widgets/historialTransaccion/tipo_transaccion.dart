import 'package:flutter/material.dart';

/// Widget que muestra el tipo de transacción (Apertura/Cancelacion)
class TipoTransaccion extends StatelessWidget {
  final bool isSubscription;

  const TipoTransaccion({
    super.key,
    required this.isSubscription,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isSubscription
            ? Colors.green.withOpacity(0.15)
            : Colors.red.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        isSubscription ? 'Apertura' : 'Cancelacion',
        style: TextStyle(
          color: isSubscription ? Colors.green.shade700 : Colors.red.shade700,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
