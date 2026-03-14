import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_fondos/domain/usecases/get_transaciones.dart';
import 'package:mocktail/mocktail.dart';

import '../../mocks/mock_fondo_repository.dart';

void main() {
  late GetTransacciones getTransacciones;
  late MockFondoRepository mockRepository;

  setUp(() {
    mockRepository = MockFondoRepository();
    getTransacciones = GetTransacciones(mockRepository);
  });

  group('GetTransacciones', () {
    test('debe retornar lista de transacciones cuando el repositorio es exitoso', () async {
      // Arrange
      final transaccionesEsperadas = [transaccionTest];
      when(() => mockRepository.getTransacciones())
          .thenAnswer((_) async => transaccionesEsperadas);

      // Act
      final resultado = await getTransacciones();

      // Assert
      expect(resultado, equals(transaccionesEsperadas));
      expect(resultado.length, 1);
      expect(resultado.first.tipo, 'apertura');
      verify(() => mockRepository.getTransacciones()).called(1);
    });

    test('debe retornar lista vacia cuando no hay transacciones', () async {
      // Arrange
      when(() => mockRepository.getTransacciones()).thenAnswer((_) async => []);

      // Act
      final resultado = await getTransacciones();

      // Assert
      expect(resultado, isEmpty);
      verify(() => mockRepository.getTransacciones()).called(1);
    });
  });
}
