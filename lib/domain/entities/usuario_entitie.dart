/// Entidad que representa al usuario
class Usuario {
  final String id;
  final String nombre;
  final String correo;
  final String telefono;
  final double saldo;
  final List<int> fondosSuscritos;

  const Usuario({
    required this.id,
    required this.nombre,
    required this.correo,
    required this.telefono,
    required this.saldo,
    this.fondosSuscritos = const [],
  });

  Usuario copyWith({
    String? id,
    String? nombre,
    String? correo,
    String? telefono,
    double? saldo,
    List<int>? fondosSuscritos,
  }) {
    return Usuario(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      correo: correo ?? this.correo,
      telefono: telefono ?? this.telefono,
      saldo: saldo ?? this.saldo,
      fondosSuscritos: fondosSuscritos ?? this.fondosSuscritos,
    );
  }

  bool isSubscribedTo(int fundId) => fondosSuscritos.contains(fundId);

  @override
  String toString() {
    return 'Usuario(id: $id, nombre: $nombre, correo: $correo, telefono: $telefono, saldo: $saldo, fondosSuscritos: $fondosSuscritos)';
  }
}
