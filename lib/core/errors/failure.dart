/// Clase base para representar errores en la aplicacion
abstract class Failure {
  final String message;
  const Failure(this.message);
}

/// Error cuando el saldo es insuficiente
class SaldoInsuficienteFailure extends Failure {
  const SaldoInsuficienteFailure() 
      : super('No tiene saldo disponible para vincularse al fondo');
}

/// Error cuando el monto es menor al minimo requerido
class MontoMinimoFailure extends Failure {
  final double minAmount;
  
  MontoMinimoFailure(this.minAmount) 
      : super('El monto minimo de vinculacion es \$${minAmount.toStringAsFixed(0)}');
}

/// Error de servidor o conexion
class ServerFailure extends Failure {
  const ServerFailure([String message = 'Error de conexion con el servidor']) 
      : super(message);
}

/// Error cuando el usuario ya esta suscrito a un fondo
class YaSuscritoFailure extends Failure {
  const YaSuscritoFailure() 
      : super('Ya esta vinculado a este fondo');
}

/// Error cuando el usuario no esta suscrito a un fondo
class NoSuscritoFailure extends Failure {
  const NoSuscritoFailure() 
      : super('No esta vinculado a este fondo');
}
