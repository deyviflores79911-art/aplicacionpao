import 'package:drift/drift.dart';
import '../database/database.dart';

class ActividadController {
  final db = AppDatabase();

  // INSERTAR
  Future<void> insertar({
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
    // Calcular velocidad promedio (m/s)
    final velocidadPromedioMs = duracionSegundos > 0 ? distanciaMetros / duracionSegundos : 0.0;

    // Calcular ritmo promedio (seg/km)
    final ritmoPromedioSegKm = distanciaMetros > 0 
        ? ((duracionSegundos / (distanciaMetros / 1000.0)).round()) 
        : 0;

    // Calcular calorías estimadas: MET * 3.5 * pesoKg / 200 * (duración en minutos)
    final duracionMinutos = duracionSegundos / 60.0;
    final caloriasEstimadas = ((factorCaloricoMet * 3.5 * pesoKg / 200.0) * duracionMinutos).round();

    await db.insertarActividad(
      ActividadesCompanion(
        idUsuario: Value(idUsuario),
        idTipo: Value(idTipo),
        fechaHoraInicio: Value(fechaHoraInicio),
        fechaHoraFin: Value(fechaHoraFin),
        distanciaMetros: Value(distanciaMetros),
        duracionSegundos: Value(duracionSegundos),
        velocidadPromedioMs: Value(velocidadPromedioMs),
        ritmoPromedioSegKm: Value(ritmoPromedioSegKm),
        desnivelPositivoMetros: Value(desnivelPositivoMetros),
        desnivelNegativoMetros: Value(desnivelNegativoMetros),
        caloriasEstimadas: Value(caloriasEstimadas),
        estado: Value(estado),
        nota: Value(nota),
        fechaCreacion: Value(DateTime.now()),
      ),
    );
  }

  // LISTAR
  Future<List<Actividad>> listar() async {
    return await db.listarActividades();
  }

  // LISTAR POR USUARIO
  Future<List<Actividad>> listarPorUsuario(int idUsuario) async {
    return await db.listarActividadesPorUsuario(idUsuario);
  }

  // ACTUALIZAR
  Future<void> actualizar(Actividad actividad, {required double pesoKg, required double factorCaloricoMet}) async {
    // Recalcular campos si cambiaron distancia o duración
    final velocidadPromedioMs = actividad.duracionSegundos > 0 
        ? actividad.distanciaMetros / actividad.duracionSegundos 
        : 0.0;

    final ritmoPromedioSegKm = actividad.distanciaMetros > 0 
        ? ((actividad.duracionSegundos / (actividad.distanciaMetros / 1000.0)).round()) 
        : 0;

    final duracionMinutos = actividad.duracionSegundos / 60.0;
    final caloriasEstimadas = ((factorCaloricoMet * 3.5 * pesoKg / 200.0) * duracionMinutos).round();

    final actividadActualizada = actividad.copyWith(
      velocidadPromedioMs: Value(velocidadPromedioMs),
      ritmoPromedioSegKm: Value(ritmoPromedioSegKm),
      caloriasEstimadas: Value(caloriasEstimadas),
    );

    await db.actualizarActividad(actividadActualizada);
  }

  // ELIMINAR
  Future<void> eliminar(int id) async {
    await db.eliminarActividad(id);
  }

  // OBTENER POR ID
  Future<Actividad?> buscarPorId(int id) async {
    return await db.buscarActividadPorId(id);
  }
}
