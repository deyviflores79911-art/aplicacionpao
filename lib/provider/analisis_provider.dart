import 'package:flutter/material.dart';
import 'package:drift/drift.dart';
import 'package:intl/intl.dart';
import '../database/database.dart';

class AnalisisProvider extends ChangeNotifier {
  final db = AppDatabase();

  List<AnalisisRendimiento> reportes = [];
  bool cargando = false;

  // CARGAR INFORMES POR DEPORTISTA
  Future<void> cargarAnalisisPorUsuario(int idUsuario) async {
    cargando = true;
    notifyListeners();
    try {
      reportes = await db.listarAnalisisPorUsuario(idUsuario);
    } catch (e) {
      debugPrint("Error al cargar reportes de análisis: $e");
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  // INSERTAR MANUAL O ACTUALIZAR
  Future<bool> registrarAnalisis({
    required int idUsuario,
    required DateTime periodo,
    required double totalKm,
    required int totalActividades,
    required int totalTiempoSegundos,
    required double promedioVelocidadMs,
    required int totalCalorias,
    int? tipoActividadMasRealizada,
    required double mejorDistanciaKm,
  }) async {
    cargando = true;
    notifyListeners();
    try {
      await db.insertarAnalisis(
        AnalisisRendimientosCompanion(
          idUsuario: Value(idUsuario),
          periodo: Value(periodo),
          totalKm: Value(totalKm),
          totalActividades: Value(totalActividades),
          totalTiempoSegundos: Value(totalTiempoSegundos),
          promedioVelocidadMs: Value(promedioVelocidadMs),
          totalCalorias: Value(totalCalorias),
          tipoActividadMasRealizada: Value(tipoActividadMasRealizada),
          mejorDistanciaKm: Value(mejorDistanciaKm),
          fechaActualizacion: Value(DateTime.now()),
        ),
      );

      await cargarAnalisisPorUsuario(idUsuario);
      return true;
    } catch (e) {
      debugPrint("Error al registrar análisis: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }

  // GENERAR ANÁLISIS AUTOMÁTICO DESDE LA BASE DE DATOS
  Future<bool> generarAnalisisAutomatico(int idUsuario, DateTime periodoMes) async {
    cargando = true;
    notifyListeners();
    try {
      // 1. Obtener todas las actividades del usuario en el mes/año especificado
      final todasActividades = await db.listarActividadesPorUsuario(idUsuario);
      
      final actividadesFiltradas = todasActividades.where((a) {
        return a.fechaHoraInicio.year == periodoMes.year && a.fechaHoraInicio.month == periodoMes.month;
      }).toList();

      if (actividadesFiltradas.isEmpty) {
        throw Exception("No hay actividades registradas en el mes de ${DateFormat('MMMM yyyy').format(periodoMes)} para generar análisis.");
      }

      // 2. Realizar sumatorias analíticas
      int totalAct = actividadesFiltradas.length;
      double totalMetros = 0;
      int totalSegs = 0;
      int totalKcal = 0;
      double mejorDist = 0.0;

      // Mapa para hallar el tipo de actividad más común
      final Map<int, int> mapaTipos = {};

      for (var a in actividadesFiltradas) {
        totalMetros += a.distanciaMetros;
        totalSegs += a.duracionSegundos;
        totalKcal += (a.caloriasEstimadas ?? 0);
        
        final distKm = a.distanciaMetros / 1000.0;
        if (distKm > mejorDist) {
          mejorDist = distKm;
        }

        mapaTipos[a.idTipo] = (mapaTipos[a.idTipo] ?? 0) + 1;
      }

      final totalKm = totalMetros / 1000.0;
      final promVel = totalSegs > 0 ? totalMetros / totalSegs : 0.0;

      // Hallar el tipo de actividad con mayor conteo
      int? tipoMasComun;
      int maxConteo = -1;
      mapaTipos.forEach((tipoId, conteo) {
        if (conteo > maxConteo) {
          maxConteo = conteo;
          tipoMasComun = tipoId;
        }
      });

      // 3. Escribir registro en la base de datos
      await db.insertarAnalisis(
        AnalisisRendimientosCompanion(
          idUsuario: Value(idUsuario),
          periodo: Value(DateTime(periodoMes.year, periodoMes.month, 1)),
          totalKm: Value(totalKm),
          totalActividades: Value(totalAct),
          totalTiempoSegundos: Value(totalSegs),
          promedioVelocidadMs: Value(promVel),
          totalCalorias: Value(totalKcal),
          tipoActividadMasRealizada: Value(tipoMasComun),
          mejorDistanciaKm: Value(mejorDist),
          fechaActualizacion: Value(DateTime.now()),
        ),
      );

      await cargarAnalisisPorUsuario(idUsuario);
      return true;
    } catch (e) {
      debugPrint("Error al generar análisis automático: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }
}


