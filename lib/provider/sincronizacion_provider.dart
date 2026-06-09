import 'package:flutter/material.dart';
import 'package:drift/drift.dart';
import '../database/database.dart';

class SincronizacionProvider extends ChangeNotifier {
  final db = AppDatabase();

  List<LogSincronizacion> logsPendientes = [];
  bool cargando = false;
  double progresoSincronizacion = 0.0;

  // CARGAR COLA DE LOGS PENDIENTES
  Future<void> cargarLogsPendientes(int idUsuario) async {
    cargando = true;
    notifyListeners();
    try {
      logsPendientes = await db.listarLogsPendientes(idUsuario);
    } catch (e) {
      debugPrint("Error al cargar logs de sincronización: $e");
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  // SIMULAR RESPALDO EN LA NUBE (SUBIDA DE LOGS)
  Future<void> sincronizarConNube(int idUsuario) async {
    if (logsPendientes.isEmpty) return;

    cargando = true;
    progresoSincronizacion = 0.0;
    notifyListeners();

    try {
      final total = logsPendientes.length;

      for (int i = 0; i < total; i++) {
        // Simular progreso de subida a API REST / Cloud
        await Future.delayed(const Duration(milliseconds: 300));
        progresoSincronizacion = (i + 1) / total;
        notifyListeners();

        // Actualizar el estado del log en la base de datos local
        final logAct = logsPendientes[i].copyWith(
          estado: 'sincronizado',
          fechaIntento: Value(DateTime.now()),
        );
        await db.actualizarLog(logAct);
      }

      // Volver a cargar la cola de pendientes (debería quedar vacía)
      await cargarLogsPendientes(idUsuario);
    } catch (e) {
      debugPrint("Error al sincronizar con la nube: $e");
    } finally {
      cargando = false;
      progresoSincronizacion = 0.0;
      notifyListeners();
    }
  }

  // INSERTAR OPERACION MANUAL EN LA BITÁCORA
  Future<void> registrarOperacionManual(int idUsuario, String entidad, String operacion) async {
    await db.insertarLog(
      LogSincronizacionesCompanion(
        idUsuario: Value(idUsuario),
        entidad: Value(entidad),
        idEntidadLocal: const Value(0),
        operacion: Value(operacion),
        estado: const Value('pendiente'),
        fechaCreacion: Value(DateTime.now()),
      ),
    );
    await cargarLogsPendientes(idUsuario);
  }
}
