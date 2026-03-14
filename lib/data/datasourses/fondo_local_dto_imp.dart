import 'package:gestion_fondos/core/constansts/app_constans.dart';
import 'package:gestion_fondos/data/datasourses/fondo_local_dto.dart';
import 'package:gestion_fondos/data/models/fondo_model_dto.dart';
import 'package:gestion_fondos/data/models/transaccion_model_dto.dart';

class FondoLocalDtoImp implements FondoLocalDto {

  final List<TransaccionDTO> _transacciones = [];
  final List<int> _fondosSuscritos = [];
  double _saldoUsuario = AppConstants.saldoInicial;
  final Map<int, double> _inversionesFondos = {};

  @override
  Future<List<FondoDTO>> getFondos() async {

    return MockFunds.fondos
        .map((json) => FondoDTO.fromJson(json))
        .toList();
  }

  @override
  Future<void> suscribirFondo(
    int fundId,
    double amount,
    String notificationMethod,
  ) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final fund = MockFunds.fondos.firstWhere((f) => f['id'] == fundId);

    _saldoUsuario -= amount;
    
    _fondosSuscritos.add(fundId);
    _inversionesFondos[fundId] = amount;
    
    final transaction = TransaccionDTO(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fondoId: fundId,
      fondoNombre: fund['nombre'] as String,
      monto: amount,
      tipo: AppConstants.tipoTransaccionApertura,
      fecha: DateTime.now(),
      metodoNotificacion: notificationMethod,
    );

    _transacciones.insert(0, transaction);
  }

  @override
  Future<void> cancelarFondo(int fondoId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    final fondo = MockFunds.fondos.firstWhere((f) => f['id'] == fondoId);
    
    final investedAmount = _inversionesFondos[fondoId] ?? 0;
    _saldoUsuario += investedAmount;
        
    _fondosSuscritos.remove(fondoId);
    _inversionesFondos.remove(fondoId);

    final transaction = TransaccionDTO(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fondoId: fondoId,
      fondoNombre: fondo['nombre'] as String,
      monto: investedAmount,
      tipo: AppConstants.tipoTransaccionCancelacion,
      fecha: DateTime.now(),
      metodoNotificacion: '',
    );

    _transacciones.insert(0, transaction);
  }

  @override
  Future<List<TransaccionDTO>> getTransacciones() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_transacciones);
  }

  @override
  Future<List<int>> getFondosSuscritos() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return List.from(_fondosSuscritos);
  }

  @override
  Future<double> getSaldoUsuario() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _saldoUsuario;
  }
}
