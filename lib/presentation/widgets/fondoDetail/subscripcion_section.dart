import 'package:flutter/material.dart';
import 'package:gestion_fondos/core/constansts/app_constans.dart';
import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';

class SubscripcionSection extends StatelessWidget {
  final Fondo fondo;
  final double saldoUsuario;
  final GlobalKey<FormState> formKey;
  final TextEditingController amountController;
  final String selectedNotificationMethod;
  final ValueChanged<String?> onNotificationMethodChanged;
  final bool isLoading;
  final VoidCallback onSubscribir;

  const SubscripcionSection({
    super.key,
    required this.fondo,
    required this.saldoUsuario,
    required this.formKey,
    required this.amountController,
    required this.selectedNotificationMethod,
    required this.onNotificationMethodChanged,
    required this.isLoading,
    required this.onSubscribir,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Suscribirse al Fondo',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),

              // Campo de monto
              TextFormField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Monto a invertir',
                  prefixText: '\$ ',
                  hintText: 'Ingrese el monto',
                  border: const OutlineInputBorder(),
                  helperText: 'Minimo: ${fondo.montoMinimo}',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese un monto';
                  }
                  final amount = double.tryParse(value);
                  if (amount == null) {
                    return 'Ingrese un monto valido';
                  }
                  if (amount < fondo.montoMinimo) {
                    return 'El monto minimo es ${fondo.montoMinimo}';
                  }
                  if (amount > saldoUsuario) {
                    return 'Saldo insuficiente';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Selector de metodo de notificacion
              DropdownButtonFormField<String>(
                value: selectedNotificationMethod,
                decoration: const InputDecoration(
                  labelText: 'Metodo de notificacion',
                  border: OutlineInputBorder(),
                ),
                items: AppConstants.metodosNotificacion.map((method) {
                  return DropdownMenuItem(
                    value: method,
                    child: Row(
                      children: [
                        Icon(
                          method == 'EMAIL' ? Icons.email : Icons.sms,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(method),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: onNotificationMethodChanged,
              ),
              const SizedBox(height: 24),

              // Boton de suscripcion
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: isLoading ? null : onSubscribir,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Suscribirse',
                          style: TextStyle(fontSize: 16),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
