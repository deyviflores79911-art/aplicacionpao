import 'package:drift/drift.dart';

import '../database/database.dart';

class UsuarioController {
  final db = AppDatabase();

  // INSERTAR
  Future<void> insertar({
    required String nombre,
    required String apellido,
    required String email,
    required DateTime fechaNacimiento,
    required double pesoKg,
    required double alturaM,
    required String genero,
  }) async {
    await db.insertarUsuario(
      UsuariosCompanion(
        nombre: Value(nombre),
        apellido: Value(apellido),
        email: Value(email),
        fechaNacimiento: Value(fechaNacimiento),
        pesoKg: Value(pesoKg),
        alturaM: Value(alturaM),
        genero: Value(genero),
        fechaRegistro: Value(DateTime.now()),
      ),
    );
  }

  // LISTAR
  Future<List<Usuario>> listar() async {
    return await db.listarUsuarios();
  }

  // ACTUALIZAR
  Future<void> actualizar(Usuario usuario) async {
    await db.actualizarUsuario(usuario);
  }

  // ELIMINAR
  Future<void> eliminar(int id) async {
    await db.eliminarUsuario(id);
  }

  // OBTENER POR ID
  Future<Usuario?> buscarPorId(int id) async {
    return await db.buscarUsuarioPorId(id);
  }
}
