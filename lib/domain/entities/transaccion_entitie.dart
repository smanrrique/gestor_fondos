/// Entidad que representa una transaccion de fondo
class Transaccion {
  final String id;
  final int fondoId;
  final String fondoNombre;
  final double monto;
  final String tipo; // 'apertura' o 'cancelacion'
  final DateTime fecha;
  final String metodoNotificacion;

  const Transaccion({
    required this.id,
    required this.fondoId,
    required this.fondoNombre,
    required this.monto,
    required this.tipo,
    required this.fecha,
    required this.metodoNotificacion,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Transaccion &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Transaccion(id: $id, fondoId: $fondoId, monto: $monto, tipo: $tipo, fecha: $fecha)';
  }
}
