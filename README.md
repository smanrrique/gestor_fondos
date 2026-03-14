# Gestion de Fondos

<a href= "https://drive.google.com/file/d/1AlHJX4eHCDr9TQIOT2gB-dgg9lLbNZA6/view?usp=sharing">Documento pdf</a>

## Requisitos Previos

- Flutter SDK ^3.10.8
- Dart SDK ^3.1.0

## Instalacion

1. **Clonar el repositorio**
   ```bash
   git clone git@github.com:smanrrique/gestor_fondos.git
   cd gestion_fondos
   ```

2. **Instalar dependencias**
   ```bash
   flutter pub get
   ```

3. **Ejecutar la aplicacion**
   ```bash   
   flutter run
   ```

## Arquitectura de Carpetas

El proyecto sigue la arquitectura **Clean Architecture**, separando las responsabilidades en capas:

```
lib/
├── main.dart                    # Punto de entrada de la aplicacion
├── core/                        # Elementos centrales compartidos
│   ├── constants/
│   │   └── app_constants.dart   # Constantes de la aplicacion
│   ├── errors/
│   │   └── failure.dart         # Clases de errores (Failure)
│
├── data/                        # Capa de Datos
│   ├── datasources/
│   │   ├── fondo_local_dto.dart      # Interfaz del datasource
│   │   └── fondo_local_dto_imp.dart  # Implementacion del datasource
│   ├── models/
│   │   ├── fondo_model_dto.dart      # Modelo DTO de Fondo
│   │   └── transaccion_model_dto.dart # Modelo DTO de Transaccion
│   └── repositories/
│       └── fondo_repository_imp.dart  # Implementacion del repositorio
│
├── domain/                      # Capa de Dominio (reglas de negocio)
│   ├── entities/
│   │   ├── fondo_entitie.dart        # Entidad Fondo
│   │   ├── transaccion_entitie.dart  # Entidad Transaccion
│   │   └── usuario_entitie.dart      # Entidad Usuario
│   ├── repositories/
│   │   └── fondo_repository.dart     # Interfaz del repositorio
│   └── usecases/
│       ├── get_fondos.dart           # Caso de uso: Obtener fondos
│       ├── suscribir_fondo.dart      # Caso de uso: Suscribirse a fondo
│       ├── cancelar_fonfo.dart       # Caso de uso: Cancelar suscripcion
│       └── get_transaciones.dart     # Caso de uso: Obtener transacciones
│
└── presentation/                # Capa de Presentacion (UI)
    ├── pages/
    │   ├── home_page.dart            # Pagina principal
    │   ├── fondo_detail_page.dart    # Detalle del fondo
    │   └── transacciones_page.dart   # Historial de transacciones
    ├── providers/
    │   ├── fondo_provider.dart       # Provider de fondos
    │   └── transaccion_provider.dart # Provider de transacciones
    └── widgets/
        ├── transaccion.dart          # Widget de transaccion
        ├── home/
        │   ├── balance_card.dart     # Card de balance del usuario
        │   ├── cargar_contenido.dart # Widget de carga
        │   └── fondo_card.dart       # Card de fondo
        ├── fondoDetail/
        │   ├── fondo_info_card.dart      # Informacion del fondo
        │   ├── subscripcion_section.dart  # Seccion de suscripcion
        │   ├── cancelar_section.dart      # Seccion de cancelacion
        │   └── saldo_insuficiente_card.dart # Card de saldo insuficiente
        └── historialTransaccion/
            ├── tipo_transaccion.dart     # Tipo de transaccion (Apertura/Cancelacion)
            └── tipo_notificacion.dart    # Metodo de notificacion (EMAIL/SMS)
```

## Tests

### Estructura de Tests

```
test/
├── mocks/
│   └── mock_fondo_repository.dart    # Mock del repositorio para tests
└── domain/
    └── usecases/
        ├── get_fondos_test.dart          # Tests de GetFondos
        ├── suscribir_fondo_test.dart     # Tests de SuscribirFondo
        ├── cancelar_fondo_test.dart      # Tests de CancelarFondo
        └── get_transacciones_test.dart   # Tests de GetTransacciones
```

### Tests Disponibles

| Use Case | Descripcion | Tests |
|----------|-------------|-------|
| **GetFondos** | Obtiene la lista de fondos disponibles | 1 tests |
| **SuscribirFondo** | Suscribe al usuario a un fondo | 3 tests |
| **CancelarFondo** | Cancela la suscripcion a un fondo | 1 tests |
| **GetTransacciones** | Obtiene el historial de transacciones | 2 tests |

### Ejecutar Tests

```bash
flutter test
```

## Dependencias Principales

| Dependencia | Version | Descripcion |
|-------------|---------|-------------|
| provider | ^6.1.1 | Gestion de estado |
| mocktail | ^1.0.1 | Mocking para tests |

## Funcionalidades
- Visualizacion de fondos de inversion disponibles
- Suscripcion a fondos (con validacion de saldo y monto minimo)
- Cancelacion de suscripciones
- Historial de transacciones
- Notificacion por Email o SMS al suscribirse
- Indicadores visuales de estado (suscrito, saldo insuficiente)
