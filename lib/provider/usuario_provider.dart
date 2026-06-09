import 'package:flutter/material.dart';

import '../controller/usuario_controller.dart';
import '../model/model.dart';

class UsuarioProvider extends ChangeNotifier {
  final controller = UsuarioController();

  List<Usuario> usuarios = [];
  bool cargando = false;

  Usuario? _usuarioActual;
  Usuario? get usuarioActual => _usuarioActual;

  void seleccionarUsuario(Usuario? usuario) {
    _usuarioActual = usuario;
    notifyListeners();
  }

  // CARGAR DATOS
  Future<void> cargarUsuarios() async {
    cargando = true;
    notifyListeners();
    try {
      usuarios = await controller.listar();
    } catch (e) {
      debugPrint("Error al cargar usuarios: $e");
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  // INSERTAR
  Future<bool> insertar({
    required String nombre,
    required String apellido,
    required String email,
    required DateTime fechaNacimiento,
    required double pesoKg,
    required double alturaM,
    required String genero,
  }) async {
    cargando = true;
    notifyListeners();
    try {
      // Validar si el email ya existe localmente
      final existeEmail = usuarios.any((u) => u.email.toLowerCase() == email.toLowerCase());
      if (existeEmail) {
        throw Exception("El correo electrónico ya está registrado");
      }

      await controller.insertar(
        nombre: nombre,
        apellido: apellido,
        email: email,
        fechaNacimiento: fechaNacimiento,
        pesoKg: pesoKg,
        alturaM: alturaM,
        genero: genero,
      );
      await cargarUsuarios();
      return true;
    } catch (e) {
      debugPrint("Error al insertar usuario: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }

  // ACTUALIZAR
  Future<bool> actualizar(Usuario usuario) async {
    cargando = true;
    notifyListeners();
    try {
      // Validar si el email ya existe en otro usuario
      final existeEmail = usuarios.any((u) => u.idUsuario != usuario.idUsuario && u.email.toLowerCase() == usuario.email.toLowerCase());
      if (existeEmail) {
        throw Exception("El correo electrónico ya está registrado por otro usuario");
      }

      await controller.actualizar(usuario);
      await cargarUsuarios();
      return true;
    } catch (e) {
      debugPrint("Error al actualizar usuario: $e");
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
      await cargarUsuarios();
    } catch (e) {
      debugPrint("Error al eliminar usuario: $e");
      cargando = false;
      notifyListeners();
      rethrow;
    }
  }
}
