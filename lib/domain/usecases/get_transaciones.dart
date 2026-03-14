import 'package:gestion_fondos/domain/entities/transaccion_entitie.dart';
import 'package:gestion_fondos/domain/repositories/fondo_repository.dart';

/// Caso de uso para obtener el historial de transacciones
class GetTransacciones {
  final FondoRepository repository;

  GetTransacciones(this.repository);

  Future<List<Transaccion>> call() {
    return repository.getTransacciones();
  }
}
