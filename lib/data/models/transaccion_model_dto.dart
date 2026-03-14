import 'package:gestion_fondos/domain/entities/transaccion_entitie.dart';

class TransaccionDTO extends Transaccion {
  const TransaccionDTO({
    required super.id,
    required super.fondoId,
    required super.fondoNombre,
    required super.monto,
    required super.tipo,
    required super.fecha,
    required super.metodoNotificacion,
  });

  factory TransaccionDTO.fromJson(Map<String, dynamic> json) {
    return TransaccionDTO(
      id: json['id'] as String,
      fondoId: json['fondoId'] as int,
      fondoNombre: json['fondoNombre'] as String,
      monto: (json['monto'] as num).toDouble(),
      tipo: json['tipo'] as String,
      fecha: DateTime.parse(json['fecha'] as String),
      metodoNotificacion: json['metodoNotificacion'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fondoId': fondoId,
      'fondoNombre': fondoNombre,
      'monto': monto,
      'tipo': tipo,
      'fecha': fecha.toIso8601String(),
      'metodoNotificacion': metodoNotificacion,
    };
  }

  factory TransaccionDTO.fromEntity(Transaccion transaction) {
    return TransaccionDTO(
      id: transaction.id,
      fondoId: transaction.fondoId,
      fondoNombre: transaction.fondoNombre,
      monto: transaction.monto,
      tipo: transaction.tipo,
      fecha: transaction.fecha,
      metodoNotificacion: transaction.metodoNotificacion,
    );
  }
}
