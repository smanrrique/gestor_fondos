import 'package:flutter/material.dart';

/// Widget que muestra el método de notificación (EMAIL/SMS)
class TipoNotificacion extends StatelessWidget {
  final String metodoNotificacion;

  const TipoNotificacion({
    super.key,
    required this.metodoNotificacion,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            metodoNotificacion == 'EMAIL' ? Icons.email : Icons.sms,
            size: 10,
            color: Colors.blue.shade700,
          ),
          const SizedBox(width: 2),
          Text(
            metodoNotificacion,
            style: TextStyle(
              color: Colors.blue.shade700,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
