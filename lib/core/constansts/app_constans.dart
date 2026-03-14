import 'package:flutter/material.dart';

/// Constantes de la aplicacion
class AppConstants {
  
  static const double saldoInicial = 500000;
  static const String appNombre = 'Gestion Fondos';
  static const List<String> metodosNotificacion = ['EMAIL', 'SMS'];
  static const String tipoTransaccionApertura = 'apertura';
  static const String tipoTransaccionCancelacion = 'cancelacion';
  static const String categoriaFPV = 'FPV';
  static const String categoriaFIC = 'FIC';

  static ThemeData appTheme = ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
        cardTheme: const CardThemeData(
          elevation: 2,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 12,
            ),
          ),
        ),
      );
}

/// Fondos mock para la aplicacion
class MockFunds {
  
  static const List<Map<String, dynamic>> fondos = [
    {
      'id': 1,
      'nombre': 'FPV_BTG_PACTUAL_RECAUDADORA',
      'montoMinimo': 75000.0,
      'categoria': AppConstants.categoriaFPV,
    },
    {
      'id': 2,
      'nombre': 'FPV_BTG_PACTUAL_ECOPETROL',
      'montoMinimo': 125000.0,
      'categoria': AppConstants.categoriaFPV,
    },
    {
      'id': 3,
      'nombre': 'DEUDAPRIVADA',
      'montoMinimo': 50000.0,
      'categoria': AppConstants.categoriaFIC,
    },
    {
      'id': 4,
      'nombre': 'FDO-ACCIONES',
      'montoMinimo': 250000.0,
      'categoria': AppConstants.categoriaFIC,
    },
    {
      'id': 5,
      'nombre': 'FPV_BTG_PACTUAL_DINAMICA',
      'montoMinimo': 100000.0,
      'categoria': AppConstants.categoriaFPV,
    },
  ];
}
