import 'package:gestion_fondos/data/models/fondo_model_dto.dart';
import 'package:gestion_fondos/data/models/transaccion_model_dto.dart';

/// Interfaz abstracta para el datasource local de fondos
abstract class FondoLocalDto {
  /// Obtiene la lista de fondos disponibles
  Future<List<FondoDTO>> getFondos();

  /// Suscribe al usuario a un fondo
  Future<void> suscribirFondo(
    int fondoId,
    double monto,
    String metodoNotificacion,
  );

  /// Cancela la suscripcion a un fondo
  Future<void> cancelarFondo(int fondoId);

  /// Obtiene el historial de transacciones
  Future<List<TransaccionDTO>> getTransacciones();

  /// Obtiene los IDs de fondos suscritos
  Future<List<int>> getFondosSuscritos();

  /// Obtiene el saldo del usuario
  Future<double> getSaldoUsuario();
}
