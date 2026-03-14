import 'package:flutter/material.dart';
import 'package:gestion_fondos/core/errors/failure.dart';
import 'package:gestion_fondos/data/datasourses/fondo_local_dto_imp.dart';
import 'package:gestion_fondos/data/repositories/fondo_repository_imp.dart';
import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';
import 'package:gestion_fondos/domain/repositories/fondo_repository.dart';
import 'package:gestion_fondos/domain/usecases/cancelar_fonfo.dart';
import 'package:gestion_fondos/domain/usecases/get_fondos.dart';
import 'package:gestion_fondos/domain/usecases/suscribir_fondo.dart';

enum FondoStatus { initial, loading, loaded, error }

class FondoProvider extends ChangeNotifier {
  final GetFondos _getFondos;
  final SuscribirFondo _suscribirFondo;
  final CancelarFondo _cancelarFondo;
  final FondoRepository _fondoRepository;

  List<Fondo> _fondos = [];
  List<Fondo> get fondos => _fondos;

  List<int> _fondosSuscritos = [];
  List<int> get fondosSuscritos => _fondosSuscritos;

  double _saldoUsuario = 0;
  double get saldoUsuario => _saldoUsuario;

  FondoStatus _status = FondoStatus.initial;
  FondoStatus get status => _status;

  String? _error;
  String? get error => _error;

  FondoProvider({
    required GetFondos getFondos,
    required SuscribirFondo suscribirFondo,
    required CancelarFondo cancelarFondo,
    required FondoRepository fondoRepository,
  })  : _getFondos = getFondos,
        _suscribirFondo = suscribirFondo,
        _cancelarFondo = cancelarFondo,
        _fondoRepository = fondoRepository;

  factory FondoProvider.create(FondoLocalDtoImp datasource) {
    final repository = FondoRepositoryImpl(datasource);
    return FondoProvider(
      getFondos: GetFondos(repository),
      suscribirFondo: SuscribirFondo(repository),
      cancelarFondo: CancelarFondo(repository),
      fondoRepository: repository,
    );
  }

  /// Carga los fondos disponibles
  Future<void> cargarFondos() async {
    _status = FondoStatus.loading;
    _error = null;
    notifyListeners();

    try {
      _fondos = await _getFondos();
      _fondosSuscritos = await _fondoRepository.getSuscripciones();
      _saldoUsuario = await _fondoRepository.getSaldoUsuario();
      _status = FondoStatus.loaded;
    } catch (e) {
      _error = e.toString();
      _status = FondoStatus.error;
    }
    notifyListeners();
  }

  /// Suscribe al usuario a un fondo
  Future<String?> suscribir({
    required Fondo fondo,
    required double monto,
    required String metodoNotificacion,
  }) async {
    try {
      await _suscribirFondo(
        fondo: fondo,
        saldo: monto,
        metodoNotificacion: metodoNotificacion,
      );

      await cargarFondos();
      return null; // Sin error
    } on Failure catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> cancelar(int fondoId) async {
    try {
      await _cancelarFondo(fondoId);

      await cargarFondos();
      return null; // Sin error
    } on Failure catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }
}