import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_fondos/core/errors/failure.dart';
import 'package:gestion_fondos/domain/usecases/suscribir_fondo.dart';
import 'package:mocktail/mocktail.dart';

import '../../mocks/mock_fondo_repository.dart';

void main() {
  late SuscribirFondo suscribirFondo;
  late MockFondoRepository mockRepository;

  setUp(() {
    mockRepository = MockFondoRepository();
    suscribirFondo = SuscribirFondo(mockRepository);
  });

  group('SuscribirFondo', () {
    test('debe suscribir exitosamente cuando todas las validaciones pasan', () async {
      // Arrange
      when(() => mockRepository.getSuscripciones()).thenAnswer((_) async => []);
      when(() => mockRepository.getSaldoUsuario()).thenAnswer((_) async => 100000.0);
      when(() => mockRepository.suscripcionFondos(any(), any(), any()))
          .thenAnswer((_) async {});

      // Act & Assert
      await expectLater(
        suscribirFondo(
          fondo: fondoTest,
          saldo: 75000,
          metodoNotificacion: 'EMAIL',
        ),
        completes,
      );

      verify(() => mockRepository.getSuscripciones()).called(1);
      verify(() => mockRepository.getSaldoUsuario()).called(1);
      verify(() => mockRepository.suscripcionFondos(1, 75000, 'EMAIL')).called(1);
    });

    test('debe lanzar MontoMinimoFailure cuando el monto es menor al minimo', () async {
      // Arrange
      when(() => mockRepository.getSuscripciones()).thenAnswer((_) async => []);

      // Act & Assert
      expect(
        () => suscribirFondo(
          fondo: fondoTest,
          saldo: 50000, // Menor al minimo de 75000
          metodoNotificacion: 'EMAIL',
        ),
        throwsA(isA<MontoMinimoFailure>()),
      );
    });

    test('debe lanzar SaldoInsuficienteFailure cuando el saldo no alcanza', () async {
      // Arrange
      when(() => mockRepository.getSuscripciones()).thenAnswer((_) async => []);
      when(() => mockRepository.getSaldoUsuario()).thenAnswer((_) async => 50000.0);

      // Act & Assert
      expect(
        () => suscribirFondo(
          fondo: fondoTest,
          saldo: 75000, // Mayor al saldo disponible de 50000
          metodoNotificacion: 'EMAIL',
        ),
        throwsA(isA<SaldoInsuficienteFailure>()),
      );
    });
  });
}
