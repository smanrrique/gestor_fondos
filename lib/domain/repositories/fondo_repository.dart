import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';
import 'package:gestion_fondos/domain/entities/transaccion_entitie.dart';


abstract class FondoRepository {
 
  Future<List<Fondo>> getFondos();

  Future<void> suscripcionFondos(
    int fundId,
    double amount,
    String notificationMethod,
  );

  Future<void> cancelarSuscripcionFondos(int fundId);

  Future<List<Transaccion>> getTransacciones();

  Future<List<int>> getSuscripciones();

  Future<double> getSaldoUsuario();
}
