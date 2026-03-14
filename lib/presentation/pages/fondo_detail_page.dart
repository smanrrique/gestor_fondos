import 'package:flutter/material.dart';
import 'package:gestion_fondos/core/constansts/app_constans.dart';
import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';
import 'package:gestion_fondos/presentation/providers/fondo_provider.dart';
import 'package:gestion_fondos/presentation/widgets/fondoDetail/cancelar_section.dart';
import 'package:gestion_fondos/presentation/widgets/fondoDetail/fondo_info_card.dart';
import 'package:gestion_fondos/presentation/widgets/fondoDetail/saldo_insuficiente_card.dart';
import 'package:gestion_fondos/presentation/widgets/fondoDetail/subscripcion_section.dart';
import 'package:provider/provider.dart';


/// Pagina de detalle del fondo con opciones de suscripcion/cancelacion
class FondoDetailPage extends StatefulWidget {
  final Fondo fondo;

  const FondoDetailPage({
    super.key,
    required this.fondo,
  });

  @override
  State<FondoDetailPage> createState() => _FondoDetailPageState();
}

class _FondoDetailPageState extends State<FondoDetailPage> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  String _selectedNotificationMethod = AppConstants.metodosNotificacion.first;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Pre-llenar con el monto minimo
    _amountController.text = widget.fondo.montoMinimo.toStringAsFixed(0);
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FondoProvider>(
      builder: (context, fondoProvider, child) {
        final isSubscribed = fondoProvider.fondosSuscritos.contains(widget.fondo.id);
        final saldoUsuario = fondoProvider.saldoUsuario;
        final canSubscribe = !isSubscribed && saldoUsuario >= widget.fondo.montoMinimo;

        return Scaffold(
          appBar: AppBar(
            title: Text(widget.fondo.nombre),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FondoInfoCard(fondo: widget.fondo, saldoUsuario: saldoUsuario),
                const SizedBox(height: 24),

                if (isSubscribed)
                  CancelarSection(
                    isLoading: _isLoading,
                    onCancelar: _modalCancelacion,
                  )
                else if (canSubscribe)
                  SubscripcionSection(
                    fondo: widget.fondo,
                    saldoUsuario: saldoUsuario,
                    formKey: _formKey,
                    amountController: _amountController,
                    selectedNotificationMethod: _selectedNotificationMethod,
                    onNotificationMethodChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedNotificationMethod = value;
                        });
                      }
                    },
                    isLoading: _isLoading,
                    onSubscribir: _subscribir,
                  )
                else
                  SaldoInsuficienteCard(fondo: widget.fondo),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _subscribir() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final monto = double.parse(_amountController.text);
    final error = await context.read<FondoProvider>().suscribir(
          fondo: widget.fondo,
          monto: monto,
          metodoNotificacion: _selectedNotificationMethod,
        );

    setState(() => _isLoading = false);

    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Te has suscrito exitosamente a ${widget.fondo.nombre}. '
            'Se te notificara por $_selectedNotificationMethod',
          ),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  Future<void> _modalCancelacion() async {
    // Confirmar cancelacion
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar cancelacion'),
        content: Text(
          '¿Estas seguro de que deseas cancelar tu suscripcion al fondo ${widget.fondo.nombre}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('No'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Si, cancelar'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() => _isLoading = true);

    final error = await context.read<FondoProvider>().cancelar(widget.fondo.id);

    setState(() => _isLoading = false);

    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Has cancelado tu suscripcion a ${widget.fondo.nombre}',
          ),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }
}
