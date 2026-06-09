import 'package:flutter/material.dart';

import '../controller/tipo_actividad_controller.dart';
import '../model/model.dart';

class TipoActividadProvider extends ChangeNotifier {
  final controller = TipoActividadController();

  List<TipoActividad> tiposActividad = [];
  bool cargando = false;

  // CARGAR DATOS
  Future<void> cargarTiposActividad() async {
    cargando = true;
    notifyListeners();
    try {
      tiposActividad = await controller.listar();
    } catch (e) {
      debugPrint("Error al cargar tipos de actividad: $e");
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  // INSERTAR
  Future<bool> insertar({
    required String nombreTipo,
    required double factorCaloricoMet,
    required String colorHex,
    required String iconoNombre,
  }) async {
    cargando = true;
    notifyListeners();
    try {
      // Validar si el nombre ya existe localmente (case insensitive)
      final existeNombre = tiposActividad.any(
        (t) => t.nombreTipo.trim().toLowerCase() == nombreTipo.trim().toLowerCase()
      );
      if (existeNombre) {
        throw Exception("El tipo de actividad '$nombreTipo' ya está registrado");
      }

      await controller.insertar(
        nombreTipo: nombreTipo.trim(),
        factorCaloricoMet: factorCaloricoMet,
        colorHex: colorHex,
        iconoNombre: iconoNombre,
      );
      await cargarTiposActividad();
      return true;
    } catch (e) {
      debugPrint("Error al insertar tipo de actividad: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }

  // ACTUALIZAR
  Future<bool> actualizar(TipoActividad tipo) async {
    cargando = true;
    notifyListeners();
    try {
      // Validar si el nombre ya existe en otro registro
      final existeNombre = tiposActividad.any(
        (t) => t.idTipo != tipo.idTipo && t.nombreTipo.trim().toLowerCase() == tipo.nombreTipo.trim().toLowerCase()
      );
      if (existeNombre) {
        throw Exception("El tipo de actividad '${tipo.nombreTipo}' ya está registrado");
      }

      await controller.actualizar(tipo);
      await cargarTiposActividad();
      return true;
    } catch (e) {
      debugPrint("Error al actualizar tipo de actividad: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }

  // ELIMINAR
  Future<void> eliminar(int id) async {
    cargando = true;
    notifyListeners();
    try {
      await controller.eliminar(id);
      await cargarTiposActividad();
    } catch (e) {
      debugPrint("Error al eliminar tipo de actividad: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }
}
