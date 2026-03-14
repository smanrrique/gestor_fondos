import 'package:gestion_fondos/core/errors/failure.dart';
import 'package:gestion_fondos/domain/repositories/fondo_repository.dart';


/// Caso de uso para cancelar la suscripcion a un fondo
class CancelarFondo {
  final FondoRepository repository;

  CancelarFondo(this.repository);

  /// Ejecuta la cancelacion de un fondo
  /// 
  /// Validaciones:
  /// - El usuario debe estar suscrito al fondo
  Future<void> call(int fundId) async {
    // Validar que este suscrito
    final subscribedIds = await repository.getSuscripciones();
    if (!subscribedIds.contains(fundId)) {
      throw const NoSuscritoFailure();
    }

    await repository.cancelarSuscripcionFondos(fundId);
  }
}
