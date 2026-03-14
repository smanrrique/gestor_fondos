import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';
import 'package:gestion_fondos/domain/repositories/fondo_repository.dart';


/// Caso de uso para obtener la lista de fondos
class GetFondos {
  final FondoRepository repository;

  GetFondos(this.repository);

  Future<List<Fondo>> call() {
    return repository.getFondos();
  }
}
