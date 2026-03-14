import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';
import 'package:gestion_fondos/domain/entities/transaccion_entitie.dart';
import 'package:gestion_fondos/domain/repositories/fondo_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockFondoRepository extends Mock implements FondoRepository {}

// Datos de prueba
const fondoTest = Fondo(
  id: 1,
  nombre: 'FPV_BTG_PACTUAL_TEST',
  montoMinimo: 75000,
  categoria: 'FPV',
);

const fondo2Test = Fondo(
  id: 2,
  nombre: 'FIC_TEST',
  montoMinimo: 50000,
  categoria: 'FIC',
);

final transaccionTest = Transaccion(
  id: '1',
  fondoId: 1,
  fondoNombre: 'FPV_BTG_PACTUAL_TEST',
  monto: 75000,
  tipo: 'apertura',
  fecha: DateTime(2024, 1, 15),
  metodoNotificacion: 'EMAIL',
);
