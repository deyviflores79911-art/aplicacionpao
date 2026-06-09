import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' show Value;

import '../provider/usuario_provider.dart';
import '../provider/sesion_provider.dart';
import '../database/database.dart';
import 'widgets/app_navigation_drawer.dart';

class SesionView extends StatefulWidget {
  const SesionView({super.key});

  @override
  State<SesionView> createState() => _SesionViewState();
}

class _SesionViewState extends State<SesionView> {
  static const Color lilaIntenso = Color(0xFF8B5CF6);
  static const Color fondoOscuro = Color(0xFF0A0A0A);
  static const Color fondoTarjeta = Color(0xFF161616);
  static const Color fondoInput = Color(0xFF222222);
  static const Color textoClaro = Color(0xFFF5F5F5);
  static const Color textoGris = Color(0xFFA0A0A0);

  // CONTROLLERS
  final tituloController = TextEditingController();
  final descripcionController = TextEditingController();
  final distanciaController = TextEditingController();
  final tiempoController = TextEditingController();

  // ESTADOS FORMULARIO
  int? usuarioSeleccionadoId;
  String tipoSeleccionado = 'planificado'; // 'libre', 'planificado', 'reto'
  DateTime fechaProgramadaSeleccionada = DateTime.now().add(const Duration(days: 1));
  SesionEntrenamiento? sesionEditando;
  String filtroBusqueda = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final uProv = Provider.of<UsuarioProvider>(context, listen: false);
      final sesionProv = Provider.of<SesionProvider>(context, listen: false);
      final activeUser = uProv.usuarioActual;
      if (activeUser != null) {
        setState(() {
          usuarioSeleccionadoId = activeUser.idUsuario;
        });
        sesionProv.cargarSesionesPorUsuario(activeUser.idUsuario);
      } else {
        uProv.cargarUsuarios().then((_) {
          if (uProv.usuarios.isNotEmpty) {
            setState(() {
              usuarioSeleccionadoId = uProv.usuarios.first.idUsuario;
            });
            sesionProv.cargarSesionesPorUsuario(usuarioSeleccionadoId!);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    tituloController.dispose();
    descripcionController.dispose();
    distanciaController.dispose();
    tiempoController.dispose();
    super.dispose();
  }

  void limpiarFormulario() {
    setState(() {
      sesionEditando = null;
      tituloController.clear();
      descripcionController.clear();
      distanciaController.clear();
      tiempoController.clear();
      fechaProgramadaSeleccionada = DateTime.now().add(const Duration(days: 1));
      tipoSeleccionado = 'planificado';
    });
  }

  void cargarSesionParaEditar(SesionEntrenamiento s) {
    setState(() {
      sesionEditando = s;
      tituloController.text = s.titulo;
      descripcionController.text = s.descripcion ?? '';
      distanciaController.text = s.objetivoDistanciaKm?.toString() ?? '';
      tiempoController.text = s.objetivoTiempoSegundos?.toString() ?? '';
      tipoSeleccionado = s.tipoEntrenamiento;
      fechaProgramadaSeleccionada = s.fechaProgramada ?? DateTime.now().add(const Duration(days: 1));
    });
  }

  String? validarCampos() {
    if (usuarioSeleccionadoId == null) return "Seleccione un Deportista.";
    if (tituloController.text.trim().isEmpty) return "Ingrese el título del entrenamiento.";
    
    if (distanciaController.text.isNotEmpty) {
      final dist = double.tryParse(distanciaController.text.trim());
      if (dist == null || dist <= 0.0) {
        return "El objetivo de distancia debe ser un número decimal mayor a 0 km.";
      }
    }

    if (tiempoController.text.isNotEmpty) {
      final time = int.tryParse(tiempoController.text.trim());
      if (time == null || time <= 0) {
        return "El objetivo de tiempo debe ser un número entero mayor a 0 segundos.";
      }
    }

    return null;
  }

  Future<void> guardarSesion() async {
    final error = validarCampos();
    if (error != null) {
      mostrarAlerta(error, esError: true);
      return;
    }

    final provider = Provider.of<SesionProvider>(context, listen: false);

    final objetivoDist = distanciaController.text.trim().isEmpty
        ? null
        : double.parse(distanciaController.text.trim());

    final objetivoTime = tiempoController.text.trim().isEmpty
        ? null
        : int.parse(tiempoController.text.trim());

    try {
      if (sesionEditando == null) {
        // CREAR
        final exito = await provider.insertar(
          idUsuario: usuarioSeleccionadoId!,
          titulo: tituloController.text.trim(),
          descripcion: descripcionController.text.trim().isEmpty ? null : descripcionController.text.trim(),
          tipoEntrenamiento: tipoSeleccionado,
          objetivoDistanciaKm: objetivoDist,
          objetivoTiempoSegundos: objetivoTime,
          fechaProgramada: fechaProgramadaSeleccionada,
        );
        if (exito) {
          mostrarAlerta("¡Sesión planificada registrada!");
          Navigator.of(context).pop();
          limpiarFormulario();
        }
      } else {
        // EDITAR
        final sesionAct = sesionEditando!.copyWith(
          titulo: tituloController.text.trim(),
          descripcion: Value(descripcionController.text.trim().isEmpty ? null : descripcionController.text.trim()),
          tipoEntrenamiento: tipoSeleccionado,
          objetivoDistanciaKm: objective(objetivoDist),
          objetivoTiempoSegundos: objective(objetivoTime),
          fechaProgramada: Value(fechaProgramadaSeleccionada),
        );

        final exito = await provider.actualizar(sesionAct);
        if (exito) {
          mostrarAlerta("¡Sesión planificada actualizada!");
          Navigator.of(context).pop();
          limpiarFormulario();
        }
      }
    } catch (e) {
      mostrarAlerta(e.toString().replaceAll("Exception:", "").trim(), esError: true);
    }
  }

  // Drift value helper
  Value<T?> objective<T>(T? val) => val == null ? const Value.absent() : Value(val);

  void mostrarAlerta(String mensaje, {bool esError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          mensaje,
          style: const TextStyle(color: Colors.white, fontFamily: 'Poppins', fontWeight: FontWeight.w500),
        ),
        backgroundColor: esError ? Colors.redAccent.withOpacity(0.9) : lilaIntenso.withOpacity(0.95),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(15),
      ),
    );
  }

  void abrirFormularioModal({SesionEntrenamiento? sesion}) {
    if (sesion != null) {
      cargarSesionParaEditar(sesion);
    } else {
      limpiarFormulario();
    }

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Future<void> seleccionarFechaProgramada() async {
              final fecha = await showDatePicker(
                context: context,
                initialDate: fechaProgramadaSeleccionada,
                firstDate: DateTime.now().subtract(const Duration(days: 30)),
                lastDate: DateTime.now().add(const Duration(days: 365)),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: const ColorScheme.dark(
                        primary: lilaIntenso,
                        onPrimary: Colors.black,
                        surface: fondoTarjeta,
                        onSurface: textoClaro,
                      ),
                    ),
                    child: child!,
                  );
                },
              );
              if (fecha != null) {
                final hora = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.fromDateTime(fechaProgramadaSeleccionada),
                );
                if (hora != null) {
                  setModalState(() {
                    fechaProgramadaSeleccionada = DateTime(
                      fecha.year,
                      fecha.month,
                      fecha.day,
                      hora.hour,
                      hora.minute,
                    );
                  });
                }
              }
            }

            return AlertDialog(
              backgroundColor: fondoTarjeta,
              surfaceTintColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.white.withOpacity(0.08)),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    sesionEditando == null ? "Planificar Entrenamiento" : "Editar Plan",
                    style: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: textoClaro),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: textoGris),
                    onPressed: () => Navigator.of(context).pop(),
                  )
                ],
              ),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: 500,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Divider(color: Colors.white12),
                      const SizedBox(height: 12),

                      // TITULO
                      TextField(
                        controller: tituloController,
                        style: const TextStyle(color: textoClaro),
                        decoration: _inputDecoration("Título de la Sesión", Icons.assignment_outlined, helper: "Ej: Serie de velocidad 5K"),
                      ),
                      const SizedBox(height: 12),

                      // DESCRIPCION
                      TextField(
                        controller: descripcionController,
                        style: const TextStyle(color: textoClaro),
                        maxLines: 2,
                        decoration: _inputDecoration("Descripción / Detalles", Icons.description_outlined),
                      ),
                      const SizedBox(height: 12),

                      // TIPO DE ENTRENAMIENTO
                      const Text("Tipo de Entrenamiento:", style: TextStyle(color: textoGris, fontSize: 13, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: fondoInput,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withOpacity(0.08)),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: tipoSeleccionado,
                            dropdownColor: fondoTarjeta,
                            style: const TextStyle(color: textoClaro, fontSize: 16),
                            icon: const Icon(Icons.arrow_drop_down, color: lilaIntenso),
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(value: 'libre', child: Text("Entrenamiento Libre")),
                              DropdownMenuItem(value: 'planificado', child: Text("Planificado / Calendario")),
                              DropdownMenuItem(value: 'reto', child: Text("Desafío / Reto Personal")),
                            ],
                            onChanged: (val) {
                              if (val != null) {
                                setModalState(() {
                                  tipoSeleccionado = val;
                                });
                              }
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // OBJETIVOS DISTANCIA Y TIEMPO
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: distanciaController,
                              style: const TextStyle(color: textoClaro),
                              keyboardType: TextInputType.number,
                              decoration: _inputDecoration("Objetivo Distancia (km)", Icons.map_outlined, helper: "Opcional. Ej: 10.5"),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: tiempoController,
                              style: const TextStyle(color: textoClaro),
                              keyboardType: TextInputType.number,
                              decoration: _inputDecoration("Objetivo Tiempo (seg)", Icons.timer_outlined, helper: "Opcional. Ej: 3600"),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // FECHA PROGRAMADA
                      const Text("Fecha y Hora Programada:", style: TextStyle(color: textoGris, fontSize: 12)),
                      const SizedBox(height: 6),
                      InkWell(
                        onTap: seleccionarFechaProgramada,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: fondoInput,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withOpacity(0.08)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_today_outlined, color: lilaIntenso, size: 18),
                              const SizedBox(width: 10),
                              Text(
                                DateFormat('EEEE dd ' 'de' ' MMMM, HH:mm', 'es').format(fechaProgramadaSeleccionada),
                                style: const TextStyle(color: textoClaro, fontSize: 14),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    limpiarFormulario();
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white.withOpacity(0.12)),
                    foregroundColor: textoClaro,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Cancelar", style: TextStyle(fontFamily: 'Poppins')),
                ),
                ElevatedButton(
                  onPressed: guardarSesion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: lilaIntenso,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: Text(
                    sesionEditando == null ? "Crear Plan" : "Guardar",
                    style: const TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon, {String? helper}) {
    return InputDecoration(
      labelText: label,
      helperText: helper,
      helperStyle: const TextStyle(color: Colors.orangeAccent, fontSize: 10),
      labelStyle: const TextStyle(color: textoGris, fontSize: 13),
      prefixIcon: Icon(icon, color: lilaIntenso, size: 18),
      filled: true,
      fillColor: fondoInput,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: lilaIntenso, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    );
  }

  void confirmarEliminarModal(SesionEntrenamiento s) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: fondoTarjeta,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Colors.redAccent, width: 0.8),
          ),
          title: const Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
              SizedBox(width: 10),
              Text("¿Eliminar Planificación?", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: textoClaro)),
            ],
          ),
          content: Text("¿Está seguro de eliminar permanentemente la sesión de entrenamiento '${s.titulo}'?"),
          actions: [
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white.withOpacity(0.12)),
                foregroundColor: textoClaro,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await Provider.of<SesionProvider>(context, listen: false).eliminar(s.idSesion, s.idUsuario);
                mostrarAlerta("Planificación eliminada con éxito.");
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              child: const Text("Eliminar", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  void completarSesionPlan(SesionEntrenamiento s) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: fondoTarjeta,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Colors.greenAccent, width: 0.8),
          ),
          title: const Row(
            children: [
              Icon(Icons.check_circle_outline, color: Colors.greenAccent),
              SizedBox(width: 10),
              Text("¡Entrenamiento Completado!", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: textoClaro)),
            ],
          ),
          content: const Text("Felicidades por haber completado esta sesión planificada. ¿Deseas marcarla oficialmente como completada en tu historial?"),
          actions: [
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white.withOpacity(0.12)),
                foregroundColor: textoClaro,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Aún no"),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await Provider.of<SesionProvider>(context, listen: false).marcarCompletada(s);
                mostrarAlerta("¡Maravilloso! Sesión marcada como completada.");
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.greenAccent, foregroundColor: Colors.black),
              child: const Text("¡Completado!", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UsuarioProvider>(context);
    final sesionProvider = Provider.of<SesionProvider>(context);

    final sesionesFiltradas = sesionProvider.sesiones.where((s) {
      final query = filtroBusqueda.toLowerCase();
      return s.titulo.toLowerCase().contains(query) || (s.descripcion ?? '').toLowerCase().contains(query);
    }).toList();

    // Contador de estadísticas del deportista seleccionado
    final totalSesiones = sesionProvider.sesiones.length;
    final completadas = sesionProvider.sesiones.where((s) => s.completada).length;
    final pendientes = totalSesiones - completadas;

    return Scaffold(
      backgroundColor: fondoOscuro,
      drawer: const AppNavigationDrawer(currentRoute: 'entrenamientos'),
      appBar: AppBar(
        backgroundColor: fondoTarjeta,
        title: const Text("Planes de Entrenamiento", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, fontSize: 20, color: textoClaro)),
        actions: [
          if (usuarioSeleccionadoId != null)
            Container(
              margin: const EdgeInsets.only(right: 15),
              child: ElevatedButton.icon(
                onPressed: () => abrirFormularioModal(),
                icon: const Icon(Icons.add_task, color: Colors.black, size: 18),
                label: const Text("Planificar", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: lilaIntenso,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          if (userProvider.usuarioActual == null)
            // FILTRO DEPORTISTA SELECCIONADO
            Container(
              padding: const EdgeInsets.all(16),
              color: fondoTarjeta.withOpacity(0.5),
              child: Row(
                children: [
                  const Icon(Icons.directions_run_outlined, color: lilaIntenso),
                  const SizedBox(width: 12),
                  const Text("Deportista Activo:", style: TextStyle(color: textoGris, fontWeight: FontWeight.w600)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: fondoTarjeta,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white.withOpacity(0.06)),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<int>(
                          value: usuarioSeleccionadoId,
                          dropdownColor: fondoTarjeta,
                          style: const TextStyle(color: textoClaro, fontSize: 16, fontFamily: 'Poppins'),
                          icon: const Icon(Icons.arrow_drop_down, color: lilaIntenso),
                          isExpanded: true,
                          items: userProvider.usuarios.map((u) {
                            return DropdownMenuItem<int>(
                              value: u.idUsuario,
                              child: Text("${u.nombre} ${u.apellido}"),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                usuarioSeleccionadoId = val;
                              });
                              sesionProvider.cargarSesionesPorUsuario(val);
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // RESUMEN ESTADÍSTICO DE PLANES
          if (usuarioSeleccionadoId != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  _statWidget("Total Planes", totalSesiones.toString(), Icons.assignment, lilaIntenso),
                  const SizedBox(width: 10),
                  _statWidget("Completados", completadas.toString(), Icons.check_circle, Colors.greenAccent),
                  const SizedBox(width: 10),
                  _statWidget("Pendientes", pendientes.toString(), Icons.pending_actions, Colors.orangeAccent),
                ],
              ),
            ),

          // FILTRO BUSQUEDA
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: TextField(
              onChanged: (val) {
                setState(() {
                  filtroBusqueda = val;
                });
              },
              style: const TextStyle(color: textoClaro),
              decoration: InputDecoration(
                hintText: "Buscar plan o palabras clave...",
                hintStyle: const TextStyle(color: textoGris, fontSize: 14),
                prefixIcon: const Icon(Icons.search, color: textoGris, size: 20),
                filled: true,
                fillColor: fondoTarjeta,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.white.withOpacity(0.06)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: lilaIntenso),
                ),
                contentPadding: const EdgeInsets.all(12),
              ),
            ),
          ),

          // LISTA DE SESIONES
          Expanded(
            child: sesionProvider.cargando
                ? const Center(child: CircularProgressIndicator(color: lilaIntenso))
                : usuarioSeleccionadoId == null
                    ? const Center(
                        child: Text("Cargue o registre un deportista en la sección Deportistas.", style: TextStyle(color: textoGris)))
                    : sesionesFiltradas.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.task_alt, size: 56, color: textoGris.withOpacity(0.4)),
                                const SizedBox(height: 12),
                                Text(
                                  filtroBusqueda.isEmpty
                                      ? "No hay entrenamientos planificados para este deportista."
                                      : "No se encontraron coincidencias para la búsqueda.",
                                  style: const TextStyle(color: textoGris, fontFamily: 'Poppins'),
                                ),
                                const SizedBox(height: 16),
                                if (filtroBusqueda.isEmpty)
                                  ElevatedButton(
                                    onPressed: () => abrirFormularioModal(),
                                    style: ElevatedButton.styleFrom(backgroundColor: lilaIntenso, foregroundColor: Colors.black),
                                    child: const Text("Planificar Primer Entrenamiento"),
                                  ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(16),
                            physics: const BouncingScrollPhysics(),
                            itemCount: sesionesFiltradas.length,
                            itemBuilder: (context, index) {
                              final s = sesionesFiltradas[index];
                              final isExpired = s.fechaProgramada != null && s.fechaProgramada!.isBefore(DateTime.now()) && !s.completada;

                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: fondoTarjeta,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: s.completada
                                        ? Colors.greenAccent.withOpacity(0.15)
                                        : isExpired
                                            ? Colors.redAccent.withOpacity(0.15)
                                            : lilaIntenso.withOpacity(0.08),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        _badgeTipo(s.tipoEntrenamiento),
                                        Row(
                                          children: [
                                            if (!s.completada) ...[
                                              IconButton(
                                                icon: const Icon(Icons.check_circle_outline, color: Colors.greenAccent, size: 22),
                                                onPressed: () => completarSesionPlan(s),
                                                tooltip: "Completado",
                                              ),
                                              IconButton(
                                                icon: const Icon(Icons.edit_outlined, color: Colors.blueAccent, size: 20),
                                                onPressed: () => abrirFormularioModal(sesion: s),
                                                tooltip: "Editar",
                                              ),
                                            ],
                                            IconButton(
                                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                                              onPressed: () => confirmarEliminarModal(s),
                                              tooltip: "Eliminar",
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      s.titulo,
                                      style: TextStyle(
                                        color: textoClaro,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Poppins',
                                        decoration: s.completada ? TextDecoration.lineThrough : null,
                                      ),
                                    ),
                                    if (s.descripcion != null && s.descripcion!.isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Text(s.descripcion!, style: const TextStyle(color: textoGris, fontSize: 13, height: 1.3)),
                                    ],
                                    const SizedBox(height: 12),
                                    const Divider(color: Colors.white10),
                                    const SizedBox(height: 8),

                                    // OBJETIVOS Y FECHA
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            const Icon(Icons.calendar_month, color: lilaIntenso, size: 14),
                                            const SizedBox(width: 6),
                                            Text(
                                              s.fechaProgramada != null
                                                  ? DateFormat('dd/MM/yyyy HH:mm').format(s.fechaProgramada!)
                                                  : 'Sin fecha',
                                              style: TextStyle(
                                                color: isExpired ? Colors.redAccent : textoGris,
                                                fontSize: 12,
                                                fontWeight: isExpired ? FontWeight.bold : FontWeight.normal,
                                              ),
                                            ),
                                            if (isExpired) ...[
                                              const SizedBox(width: 8),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                                decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.12), borderRadius: BorderRadius.circular(4)),
                                                child: const Text("Expirado", style: TextStyle(color: Colors.redAccent, fontSize: 9, fontWeight: FontWeight.bold)),
                                              )
                                            ]
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            if (s.objetivoDistanciaKm != null) ...[
                                              const Icon(Icons.route_outlined, color: Colors.blueAccent, size: 14),
                                              const SizedBox(width: 4),
                                              Text("${s.objetivoDistanciaKm} km", style: const TextStyle(color: textoClaro, fontSize: 12, fontWeight: FontWeight.bold)),
                                            ],
                                            if (s.objetivoDistanciaKm != null && s.objetivoTiempoSegundos != null) const SizedBox(width: 12),
                                            if (s.objetivoTiempoSegundos != null) ...[
                                              const Icon(Icons.timer_outlined, color: Colors.orangeAccent, size: 14),
                                              const SizedBox(width: 4),
                                              Text(
                                                "${(s.objetivoTiempoSegundos! ~/ 60)}m ${(s.objetivoTiempoSegundos! % 60)}s",
                                                style: const TextStyle(color: textoClaro, fontSize: 12, fontWeight: FontWeight.bold),
                                              ),
                                            ],
                                          ],
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              );
                            },
                          ),
          )
        ],
      ),
    );
  }

  Widget _statWidget(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: fondoTarjeta,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white.withOpacity(0.04)),
        ),
        child: Row(
          children: [
            CircleAvatar(radius: 14, backgroundColor: color.withOpacity(0.12), child: Icon(icon, color: color, size: 14)),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(color: textoGris, fontSize: 9), overflow: TextOverflow.ellipsis),
                  Text(value, style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _badgeTipo(String tipo) {
    Color color;
    String label;
    switch (tipo) {
      case 'libre':
        color = Colors.blueAccent;
        label = "Libre";
        break;
      case 'reto':
        color = Colors.orangeAccent;
        label = "Desafío / Reto";
        break;
      default:
        color = lilaIntenso;
        label = "Planificado";
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(6), border: Border.all(color: color.withOpacity(0.3))),
      child: Text(label, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
    );
  }
}
