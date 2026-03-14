import 'package:gestion_fondos/domain/entities/fondo_entitie.dart';

class FondoDTO extends Fondo {
  const FondoDTO({
    required super.id,
    required super.nombre,
    required super.montoMinimo,
    required super.categoria,
  });

  factory FondoDTO.fromJson(Map<String, dynamic> json) {
    return FondoDTO(
      id: json['id'] as int,
      nombre: json['nombre'] as String,
      montoMinimo: (json['montoMinimo'] as num).toDouble(),
      categoria: json['categoria'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'montoMinimo': montoMinimo,
      'categoria': categoria,
    };
  }

  factory FondoDTO.fromEntity(Fondo fondo) {
    return FondoDTO(
      id: fondo.id,
      nombre: fondo.nombre,
      montoMinimo: fondo.montoMinimo,
      categoria: fondo.categoria,
    );
  }
}
