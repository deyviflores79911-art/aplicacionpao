import 'package:flutter/material.dart';
import 'package:drift/drift.dart';
import '../database/database.dart';

class SesionProvider extends ChangeNotifier {
  final db = AppDatabase();

  List<SesionEntrenamiento> sesiones = [];
  bool cargando = false;

  // CARGAR SESIONES POR DEPORTISTA
  Future<void> cargarSesionesPorUsuario(int idUsuario) async {
    cargando = true;
    notifyListeners();
    try {
      sesiones = await db.listarSesionesPorUsuario(idUsuario);
    } catch (e) {
      debugPrint("Error al cargar sesiones: $e");
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  // INSERTAR
  Future<bool> insertar({
    required int idUsuario,
    required String titulo,
    String? descripcion,
    required String tipoEntrenamiento,
    double? objetivoDistanciaKm,
    int? objetivoTiempoSegundos,
    DateTime? fechaProgramada,
  }) async {
    cargando = true;
    notifyListeners();
    try {
      if (titulo.trim().isEmpty) {
        throw Exception("El título del plan es requerido.");
      }

      await db.insertarSesion(
        SesionEntrenamientosCompanion(
          idUsuario: Value(idUsuario),
          titulo: Value(titulo.trim()),
          descripcion: Value(descripcion),
          tipoEntrenamiento: Value(tipoEntrenamiento),
          objetivoDistanciaKm: Value(objetivoDistanciaKm),
          objetivoTiempoSegundos: Value(objetivoTiempoSegundos),
          fechaProgramada: Value(fechaProgramada),
          completada: const Value(false),
          fechaCreacion: Value(DateTime.now()),
        ),
      );

      await cargarSesionesPorUsuario(idUsuario);

      // Registrar en log de sincronización
      await db.insertarLog(
        LogSincronizacionesCompanion(
          idUsuario: Value(idUsuario),
          entidad: const Value('sesion_entrenamiento'),
          idEntidadLocal: const Value(0), // drift se encarga
          operacion: const Value('insert'),
          estado: const Value('pendiente'),
          fechaCreacion: Value(DateTime.now()),
        ),
      );

      return true;
    } catch (e) {
      debugPrint("Error al insertar sesión de entrenamiento: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }

  // ACTUALIZAR
  Future<bool> actualizar(SesionEntrenamiento sesion) async {
    cargando = true;
    notifyListeners();
    try {
      if (sesion.titulo.trim().isEmpty) {
        throw Exception("El título del plan es requerido.");
      }

      final exito = await db.actualizarSesion(sesion);
      if (exito) {
        await cargarSesionesPorUsuario(sesion.idUsuario);

        // Registrar en log de sincronización
        await db.insertarLog(
          LogSincronizacionesCompanion(
            idUsuario: Value(sesion.idUsuario),
            entidad: const Value('sesion_entrenamiento'),
            idEntidadLocal: Value(sesion.idSesion),
            operacion: const Value('update'),
            estado: const Value('pendiente'),
            fechaCreacion: Value(DateTime.now()),
          ),
        );
      }
      return exito;
    } catch (e) {
      debugPrint("Error al actualizar sesión: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }

  // MARCAR COMO COMPLETADA
  Future<bool> marcarCompletada(SesionEntrenamiento sesion, {int? idActividad}) async {
    final sesionActualizada = sesion.copyWith(
      completada: true,
      idActividadRelacionada: Value(idActividad),
    );
    return await actualizar(sesionActualizada);
  }

  // ELIMINAR
  Future<void> eliminar(int idSesion, int idUsuario) async {
    cargando = true;
    notifyListeners();
    try {
      await db.eliminarSesion(idSesion);
      await cargarSesionesPorUsuario(idUsuario);

      // Registrar en log de sincronización
      await db.insertarLog(
        LogSincronizacionesCompanion(
          idUsuario: Value(idUsuario),
          entidad: const Value('sesion_entrenamiento'),
          idEntidadLocal: Value(idSesion),
          operacion: const Value('delete'),
          estado: const Value('pendiente'),
          fechaCreacion: Value(DateTime.now()),
        ),
      );
    } catch (e) {
      debugPrint("Error al eliminar sesión: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }
}
