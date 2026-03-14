import '../../core/errors/failure.dart';
import '../entities/fondo_entitie.dart';
import '../repositories/fondo_repository.dart';

/// Caso de uso para suscribirse a un fondo
class SuscribirFondo {
  final FondoRepository repository;

  SuscribirFondo(this.repository);

  /// Ejecuta la suscripcion a un fondo
  /// 
  /// Validaciones:
  /// - El usuario no debe estar ya suscrito al fondo
  /// - El monto debe ser mayor o igual al monto minimo del fondo
  /// - El usuario debe tener saldo suficiente
  Future<void> call({
    required Fondo fondo,
    required double saldo,
    required String metodoNotificacion,
  }) async {
    // Validar que no este ya suscrito
    final subscribedIds = await repository.getSuscripciones();
    if (subscribedIds.contains(fondo.id)) {
      throw const YaSuscritoFailure();
    }

    // Validar monto minimo
    if (saldo < fondo.montoMinimo) {
      throw MontoMinimoFailure(fondo.montoMinimo);
    }

    // Validar saldo disponible
    final saldoDisponible = await repository.getSaldoUsuario();
    if (saldo > saldoDisponible) {
      throw const SaldoInsuficienteFailure();
    }

    // Realizar la suscripcion
    await repository.suscripcionFondos(
      fondo.id,
      saldo,
      metodoNotificacion,
    );
  }
}
