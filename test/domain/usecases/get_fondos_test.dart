import 'package:flutter_test/flutter_test.dart';
import 'package:gestion_fondos/domain/usecases/get_fondos.dart';
import 'package:mocktail/mocktail.dart';

import '../../mocks/mock_fondo_repository.dart';

void main() {
  late GetFondos getFondos;
  late MockFondoRepository mockRepository;

  setUp(() {
    mockRepository = MockFondoRepository();
    getFondos = GetFondos(mockRepository);
  });

  group('GetFondos', () {
    test('debe retornar lista de fondos cuando el repositorio es exitoso', () async {
      // Arrange
      final fondosEsperados = [fondoTest, fondo2Test];
      when(() => mockRepository.getFondos()).thenAnswer((_) async => fondosEsperados);

      // Act
      final resultado = await getFondos();

      // Assert
      expect(resultado, equals(fondosEsperados));
      expect(resultado.length, 2);
      verify(() => mockRepository.getFondos()).called(1);
    });

  });
}
