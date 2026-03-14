import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_fondos/domain/usecases/cancelar_fonfo.dart';
import 'package:mocktail/mocktail.dart';

import '../../mocks/mock_fondo_repository.dart';

void main() {
  late CancelarFondo cancelarFondo;
  late MockFondoRepository mockRepository;

  setUp(() {
    mockRepository = MockFondoRepository();
    cancelarFondo = CancelarFondo(mockRepository);
  });

  group('CancelarFondo', () {
    test('debe cancelar exitosamente cuando el usuario esta suscrito', () async {
      // Arrange
      when(() => mockRepository.getSuscripciones()).thenAnswer((_) async => [1, 2]);
      when(() => mockRepository.cancelarSuscripcionFondos(any()))
          .thenAnswer((_) async {});

      // Act & Assert
      await expectLater(cancelarFondo(1), completes);

      verify(() => mockRepository.getSuscripciones()).called(1);
      verify(() => mockRepository.cancelarSuscripcionFondos(1)).called(1);
    });
  });
}
