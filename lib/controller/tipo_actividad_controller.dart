import 'package:drift/drift.dart';

import '../database/database.dart';

class TipoActividadController {
  final db = AppDatabase();

  // INSERTAR
  Future<void> insertar({
    required String nombreTipo,
    required double factorCaloricoMet,
    required String colorHex,
    required String iconoNombre,
  }) async {
    await db.insertarTipoActividad(
      TipoActividadesCompanion(
        nombreTipo: Value(nombreTipo),
        factorCaloricoMet: Value(factorCaloricoMet),
        colorHex: Value(colorHex),
        iconoNombre: Value(iconoNombre),
        fechaCreacion: Value(DateTime.now()),
      ),
    );
  }

  // LISTAR
  Future<List<TipoActividad>> listar() async {
    return await db.listarTipoActividades();
  }

  // ACTUALIZAR
  Future<void> actualizar(TipoActividad tipo) async {
    await db.actualizarTipoActividad(tipo);
  }

  // ELIMINAR
  Future<void> eliminar(int id) async {
    await db.eliminarTipoActividad(id);
  }

  // OBTENER POR ID
  Future<TipoActividad?> buscarPorId(int id) async {
    return await db.buscarTipoActividadPorId(id);
  }
}
