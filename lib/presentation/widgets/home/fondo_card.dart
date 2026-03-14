import 'package:flutter/material.dart';
import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';
import 'package:gestion_fondos/presentation/pages/fondo_detail_page.dart';


/// Widget de tarjeta para mostrar un fondo
class FondoCard extends StatelessWidget {
  final Fondo fondo;
  final bool isSubscribed;
  final double saldoUsuario;

  const FondoCard({
    super.key,
    required this.fondo,
    required this.isSubscribed,
    required this.saldoUsuario,
  });

  @override
  Widget build(BuildContext context) {
    final canSubscribe = !isSubscribed && saldoUsuario >= fondo.montoMinimo;
    final insufficientBalance = !isSubscribed && saldoUsuario < fondo.montoMinimo;

    return Card(
      elevation: 2,
      color: isSubscribed
          ? Colors.green.shade50
          : insufficientBalance
              ? Colors.red.shade50
              : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _navigateToDetail(context),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header con categoria y estado
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildCategoryChip(),
                  if (isSubscribed) _buildSubscribedBadge(),
                ],
              ),
              const SizedBox(height: 12),
              // Nombre del fondo
              Text(
                fondo.nombre,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),              
              const SizedBox(height: 12),
              // Monto minimo y accion
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Monto minimo',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: Colors.grey.shade600,
                            ),
                      ),
                      Text(
                        '${fondo.montoMinimo}',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade700,
                            ),
                      ),
                    ],
                  ),
                  _buildActionButton(context, canSubscribe),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        fondo.categoria,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildSubscribedBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle,
            size: 14,
            color: Colors.green.shade700,
          ),
          const SizedBox(width: 4),
          Text(
            'Suscrito',
            style: TextStyle(
              color: Colors.green.shade700,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, bool canSubscribe) {
    if (isSubscribed) {
      return OutlinedButton(
        onPressed: () => _navigateToDetail(context),
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.orange,
          side: const BorderSide(color: Colors.orange),
        ),
        child: const Text('Administrar'),
      );
    }

    if (!canSubscribe) {
      return OutlinedButton(
        onPressed: () => _navigateToDetail(context),
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.grey,
        ),
        child: const Text('Ver detalle'),
      );
    }

    return ElevatedButton(
      onPressed: () => _navigateToDetail(context),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      child: const Text('Suscribirse'),
    );
  }

  void _navigateToDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FondoDetailPage(fondo: fondo),
      ),
    );
  }
}
