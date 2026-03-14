/// Entidad que representa un fondo de inversion
class Fondo {
  final int id;
  final String nombre;
  final double montoMinimo;
  final String categoria ;

  const Fondo({
    required this.id, 
    required this.nombre,
    required this.montoMinimo,
    required this.categoria,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Fondo &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Fondo(id: $id, nombre: $nombre, montoMinimo: $montoMinimo, categoria: $categoria)';
  }
}
