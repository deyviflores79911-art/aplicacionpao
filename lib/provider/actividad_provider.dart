import 'package:flutter/material.dart';

import '../controller/actividad_controller.dart';
import '../model/model.dart';

class ActividadProvider extends ChangeNotifier {
  final controller = ActividadController();

  List<Actividad> actividades = [];
  bool cargando = false;

  // CARGAR DATOS
  Future<void> cargarActividades() async {
    cargando = true;
    notifyListeners();
    try {
      actividades = await controller.listar();
    } catch (e) {
      debugPrint("Error al cargar actividades: $e");
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  // CARGAR POR USUARIO
  Future<void> cargarActividadesPorUsuario(int idUsuario) async {
    cargando = true;
    notifyListeners();
    try {
      actividades = await controller.listarPorUsuario(idUsuario);
    } catch (e) {
      debugPrint("Error al cargar actividades del usuario: $e");
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  // INSERTAR
  Future<bool> insertar({
    required int idUsuario,
    required int idTipo,
    required DateTime fechaHoraInicio,
    required DateTime fechaHoraFin,
    required int distanciaMetros,
    required int duracionSegundos,
    required double pesoKg,
    required double factorCaloricoMet,
    int desnivelPositivoMetros = 0,
    int desnivelNegativoMetros = 0,
    required String estado,
    String? nota,
  }) async {
    cargando = true;
    notifyListeners();
    try {
      if (fechaHoraFin.isBefore(fechaHoraInicio)) {
        throw Exception("La fecha/hora de fin no puede ser anterior a la de inicio.");
      }
      if (distanciaMetros <= 0) {
        throw Exception("La distancia debe ser mayor a 0 metros.");
      }
      if (duracionSegundos <= 0) {
        throw Exception("La duración debe ser mayor a 0 segundos.");
      }

      await controller.insertar(
        idUsuario: idUsuario,
        idTipo: idTipo,
        fechaHoraInicio: fechaHoraInicio,
        fechaHoraFin: fechaHoraFin,
        distanciaMetros: distanciaMetros,
        duracionSegundos: duracionSegundos,
        pesoKg: pesoKg,
        factorCaloricoMet: factorCaloricoMet,
        desnivelPositivoMetros: desnivelPositivoMetros,
        desnivelNegativoMetros: desnivelNegativoMetros,
        estado: estado,
        nota: nota,
      );
      await cargarActividades();
      return true;
    } catch (e) {
      debugPrint("Error al insertar actividad: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }

  // ACTUALIZAR
  Future<bool> actualizar(Actividad actividad, {required double pesoKg, required double factorCaloricoMet}) async {
    cargando = true;
    notifyListeners();
    try {
      if (actividad.fechaHoraFin.isBefore(actividad.fechaHoraInicio)) {
        throw Exception("La fecha/hora de fin no puede ser anterior a la de inicio.");
      }
      if (actividad.distanciaMetros <= 0) {
        throw Exception("La distancia debe ser mayor a 0 metros.");
      }
      if (actividad.duracionSegundos <= 0) {
        throw Exception("La duración debe ser mayor a 0 segundos.");
      }

      await controller.actualizar(actividad, pesoKg: pesoKg, factorCaloricoMet: factorCaloricoMet);
      await cargarActividades();
      return true;
    } catch (e) {
      debugPrint("Error al actualizar actividad: $e");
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
      await cargarActividades();
    } catch (e) {
      debugPrint("Error al eliminar actividad: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }
}
