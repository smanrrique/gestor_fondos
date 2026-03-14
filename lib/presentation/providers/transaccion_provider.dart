import 'package:flutter/foundation.dart';

import '../../domain/entities/transaccion_entitie.dart';
import '../../domain/usecases/get_transaciones.dart';

enum TransaccionStatus { initial, loading, loaded, error }

/// Provider que maneja la logica de estado de transacciones usando ChangeNotifier
class TransaccionProvider extends ChangeNotifier {
  final GetTransacciones _getTransacciones;

  List<Transaccion> _transacciones = [];
  List<Transaccion> get transacciones => _transacciones;

  TransaccionStatus _status = TransaccionStatus.initial;
  TransaccionStatus get status => _status;

  String? _error;
  String? get error => _error;

  TransaccionProvider({
    required GetTransacciones getTransacciones,
  }) : _getTransacciones = getTransacciones;

  Future<void> cargarTransacciones() async {
    _status = TransaccionStatus.loading;
    _error = null;
    notifyListeners();

    try {
      _transacciones = await _getTransacciones();
      _status = TransaccionStatus.loaded;
    } catch (e) {
      _error = e.toString();
      _status = TransaccionStatus.error;
    }
    notifyListeners();
  }
}
