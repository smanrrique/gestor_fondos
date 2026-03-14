
  import 'package:gestion_fondos/data/datasourses/fondo_local_dto.dart';
import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';
import 'package:gestion_fondos/domain/entities/transaccion_entitie.dart';
import 'package:gestion_fondos/domain/repositories/fondo_repository.dart';

/// Implementacion del repositorio de fondos
class FondoRepositoryImpl implements FondoRepository {
  final FondoLocalDto datasource;

  FondoRepositoryImpl(this.datasource);

  @override
  Future<List<Fondo>> getFondos() async {
    return await datasource.getFondos();
  }

  @override
  Future<void> suscripcionFondos(
    int fundId,
    double amount,
    String notificationMethod,
  ) async {
    await datasource.suscribirFondo(fundId, amount, notificationMethod);
  }

  @override
  Future<void> cancelarSuscripcionFondos(int fundId) async {
    await datasource.cancelarFondo(fundId);
  }

  @override
  Future<List<Transaccion>> getTransacciones() async {
    return await datasource.getTransacciones();
  }

  @override
  Future<List<int>> getSuscripciones() async {
    return await datasource.getFondosSuscritos();
  }

  @override
  Future<double> getSaldoUsuario() async {
    return await datasource.getSaldoUsuario();
  }
}
