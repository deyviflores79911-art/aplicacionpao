import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' show Value;
import 'dart:async';

import '../provider/usuario_provider.dart';
import '../provider/tipo_actividad_provider.dart';
import '../provider/actividad_provider.dart';
import '../database/database.dart';
import 'widgets/app_navigation_drawer.dart';

class ActividadView extends StatefulWidget {
  const ActividadView({super.key});

  @override
  State<ActividadView> createState() => _ActividadViewState();
}

class _ActividadViewState extends State<ActividadView> {
  // PALETA DE COLORES PREMIUM
  static const Color lilaIntenso = Color(0xFF8B5CF6);
  static const Color fondoOscuro = Color(0xFF0A0A0A);
  static const Color fondoTarjeta = Color(0xFF161616);
  static const Color fondoInput = Color(0xFF222222);
  static const Color textoClaro = Color(0xFFF5F5F5);
  static const Color textoGris = Color(0xFFA0A0A0);

  // CONTROLLERS
  final distanciaController = TextEditingController();
  final duracionController = TextEditingController();
  final desnivelPositivoController = TextEditingController(text: '0');
  final desnivelNegativoController = TextEditingController(text: '0');
  final notaController = TextEditingController();
  final buscarController = TextEditingController();

  // ESTADOS FORMULARIO
  int? usuarioSeleccionadoId;
  int? tipoActividadSeleccionadoId;
  DateTime fechaInicioSeleccionada = DateTime.now().subtract(const Duration(hours: 1));
  DateTime fechaFinSeleccionada = DateTime.now();
  String estadoSeleccionado = 'completada'; // 'completada', 'cancelada', 'pausada'
  Actividad? actividadEditando;
  String filtroBusqueda = '';

  @override
  void initState() {
    super.initState();
    // Cargar datos al iniciar la vista
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<UsuarioProvider>(context, listen: false).cargarUsuarios();
      Provider.of<TipoActividadProvider>(context, listen: false).cargarTiposActividad();
      Provider.of<ActividadProvider>(context, listen: false).cargarActividades();
    });
    buscarController.addListener(() {
      setState(() {
        filtroBusqueda = buscarController.text;
      });
    });
  }

  @override
  void dispose() {
    distanciaController.dispose();
    duracionController.dispose();
    desnivelPositivoController.dispose();
    desnivelNegativoController.dispose();
    notaController.dispose();
    buscarController.dispose();
    super.dispose();
  }

  // ----------------------------------------------------
  // HELPERS Y PARSERS
  // ----------------------------------------------------
  Color parseColor(String hex) {
    try {
      final buffer = StringBuffer();
      if (hex.length == 6 || hex.length == 7) buffer.write('ff');
      buffer.write(hex.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return lilaIntenso;
    }
  }

  IconData getIconData(String nombre) {
    switch (nombre) {
      case 'directions_run':
        return Icons.directions_run;
      case 'directions_bike':
        return Icons.directions_bike;
      case 'pool':
        return Icons.pool;
      case 'fitness_center':
        return Icons.fitness_center;
      case 'sports_soccer':
        return Icons.sports_soccer;
      case 'sports_basketball':
        return Icons.sports_basketball;
      case 'self_improvement':
        return Icons.self_improvement;
      case 'hiking':
        return Icons.hiking;
      case 'rowing':
        return Icons.rowing;
      default:
        return Icons.directions_run;
    }
  }

  String formatDuracion(int totalSegundos) {
    final horas = totalSegundos ~/ 3600;
    final minutos = (totalSegundos % 3600) ~/ 60;
    final segundos = totalSegundos % 60;

    final hStr = horas.toString().padLeft(2, '0');
    final mStr = minutos.toString().padLeft(2, '0');
    final sStr = segundos.toString().padLeft(2, '0');

    return "$hStr:$mStr:$sStr";
  }

  String formatRitmo(int? ritmoSeg) {
    if (ritmoSeg == null || ritmoSeg == 0) return "--:--";
    final minutos = ritmoSeg ~/ 60;
    final segundos = ritmoSeg % 60;
    return "$minutos:${segundos.toString().padLeft(2, '0')} min/km";
  }

  // ----------------------------------------------------
  // RESETEAR FORMULARIO
  // ----------------------------------------------------
  void limpiarFormulario() {
    setState(() {
      actividadEditando = null;
      distanciaController.clear();
      duracionController.clear();
      desnivelPositivoController.text = '0';
      desnivelNegativoController.text = '0';
      notaController.clear();
      fechaInicioSeleccionada = DateTime.now().subtract(const Duration(hours: 1));
      fechaFinSeleccionada = DateTime.now();
      estadoSeleccionado = 'completada';
      // Mantener seleccionados por comodidad
    });
  }

  // ----------------------------------------------------
  // CARGAR DATOS PARA EDICIÓN
  // ----------------------------------------------------
  void cargarActividadParaEditar(Actividad a) {
    setState(() {
      actividadEditando = a;
      usuarioSeleccionadoId = a.idUsuario;
      tipoActividadSeleccionadoId = a.idTipo;
      distanciaController.text = a.distanciaMetros.toString();
      duracionController.text = a.duracionSegundos.toString();
      desnivelPositivoController.text = a.desnivelPositivoMetros.toString();
      desnivelNegativoController.text = a.desnivelNegativoMetros.toString();
      notaController.text = a.nota ?? '';
      fechaInicioSeleccionada = a.fechaHoraInicio;
      fechaFinSeleccionada = a.fechaHoraFin;
      estadoSeleccionado = a.estado;
    });
  }

  // ----------------------------------------------------
  // VALIDACIONES EN FRONTEND
  // ----------------------------------------------------
  String? validarCampos() {
    if (usuarioSeleccionadoId == null) return "Por favor, seleccione un Deportista.";
    if (tipoActividadSeleccionadoId == null) return "Por favor, seleccione un Tipo de Actividad.";

    final distancia = int.tryParse(distanciaController.text.trim());
    if (distancia == null || distancia <= 0) {
      return "La distancia debe ser un valor entero mayor a 0 metros.";
    }

    final duracion = int.tryParse(duracionController.text.trim());
    if (duracion == null || duracion <= 0) {
      return "La duración debe ser un valor entero mayor a 0 segundos.";
    }

    final desnivelPos = int.tryParse(desnivelPositivoController.text.trim());
    if (desnivelPos == null || desnivelPos < 0) {
      return "El desnivel positivo debe ser 0 o mayor.";
    }

    final desnivelNeg = int.tryParse(desnivelNegativoController.text.trim());
    if (desnivelNeg == null || desnivelNeg < 0) {
      return "El desnivel negativo debe ser 0 o mayor.";
    }

    if (fechaFinSeleccionada.isBefore(fechaInicioSeleccionada)) {
      return "La fecha/hora de fin no puede ser anterior a la de inicio.";
    }

    return null;
  }

  // ----------------------------------------------------
  // GUARDAR / REGISTRAR O ACTUALIZAR
  // ----------------------------------------------------
  Future<void> guardarActividad() async {
    final error = validarCampos();
    if (error != null) {
      mostrarAlerta(error, esError: true);
      return;
    }

    final provider = Provider.of<ActividadProvider>(context, listen: false);
    final userProvider = Provider.of<UsuarioProvider>(context, listen: false);
    final actTypeProvider = Provider.of<TipoActividadProvider>(context, listen: false);

    // Obtener peso y MET de los catálogos correspondientes
    final usuario = userProvider.usuarios.firstWhere((u) => u.idUsuario == usuarioSeleccionadoId);
    final tipoActividad = actTypeProvider.tiposActividad.firstWhere((t) => t.idTipo == tipoActividadSeleccionadoId);

    try {
      if (actividadEditando == null) {
        // REGISTRAR NUEVO
        final exito = await provider.insertar(
          idUsuario: usuarioSeleccionadoId!,
          idTipo: tipoActividadSeleccionadoId!,
          fechaHoraInicio: fechaInicioSeleccionada,
          fechaHoraFin: fechaFinSeleccionada,
          distanciaMetros: int.parse(distanciaController.text.trim()),
          duracionSegundos: int.parse(duracionController.text.trim()),
          pesoKg: usuario.pesoKg,
          factorCaloricoMet: tipoActividad.factorCaloricoMet,
          desnivelPositivoMetros: int.parse(desnivelPositivoController.text.trim()),
          desnivelNegativoMetros: int.parse(desnivelNegativoController.text.trim()),
          estado: estadoSeleccionado,
          nota: notaController.text.trim().isEmpty ? null : notaController.text.trim(),
        );
        if (exito) {
          mostrarAlerta("¡Actividad registrada con éxito!");
          Navigator.of(context).pop();
          limpiarFormulario();
        }
      } else {
        // ACTUALIZAR EXISTENTE
        final actividadActualizada = Actividad(
          idActividad: actividadEditando!.idActividad,
          idUsuario: usuarioSeleccionadoId!,
          idTipo: tipoActividadSeleccionadoId!,
          fechaHoraInicio: fechaInicioSeleccionada,
          fechaHoraFin: fechaFinSeleccionada,
          distanciaMetros: int.parse(distanciaController.text.trim()),
          duracionSegundos: int.parse(duracionController.text.trim()),
          velocidadPromedioMs: actividadEditando!.velocidadPromedioMs,
          ritmoPromedioSegKm: actividadEditando!.ritmoPromedioSegKm,
          desnivelPositivoMetros: int.parse(desnivelPositivoController.text.trim()),
          desnivelNegativoMetros: int.parse(desnivelNegativoController.text.trim()),
          caloriasEstimadas: actividadEditando!.caloriasEstimadas,
          estado: estadoSeleccionado,
          nota: notaController.text.trim().isEmpty ? null : notaController.text.trim(),
          fechaCreacion: actividadEditando!.fechaCreacion,
        );

        final exito = await provider.actualizar(
          actividadActualizada,
          pesoKg: usuario.pesoKg,
          factorCaloricoMet: tipoActividad.factorCaloricoMet,
        );
        if (exito) {
          mostrarAlerta("¡Actividad actualizada con éxito!");
          Navigator.of(context).pop();
          limpiarFormulario();
        }
      }
    } catch (e) {
      mostrarAlerta(e.toString().replaceAll("Exception:", "").trim(), esError: true);
    }
  }

  // SNACKBAR
  void mostrarAlerta(String mensaje, {bool esError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              esError ? Icons.error_outline : Icons.check_circle_outline,
              color: Colors.white,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                mensaje,
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: esError ? Colors.redAccent.withOpacity(0.9) : lilaIntenso.withOpacity(0.95),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(15),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  // ----------------------------------------------------
  // ABRIR FORMULARIO DE REGISTRO / EDICIÓN
  // ----------------------------------------------------
  void abrirFormularioModal({Actividad? actividad}) {
    final userProvider = Provider.of<UsuarioProvider>(context, listen: false);
    final actTypeProvider = Provider.of<TipoActividadProvider>(context, listen: false);

    if (actividad != null) {
      cargarActividadParaEditar(actividad);
    } else {
      limpiarFormulario();
      usuarioSeleccionadoId = userProvider.usuarioActual?.idUsuario;
    }

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Future<void> seleccionarFechaInicio() async {
              final fecha = await showDatePicker(
                context: context,
                initialDate: fechaInicioSeleccionada,
                firstDate: DateTime(2020),
                lastDate: DateTime.now().add(const Duration(days: 1)),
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
                  initialTime: TimeOfDay.fromDateTime(fechaInicioSeleccionada),
                );
                if (hora != null) {
                  final nuevaFecha = DateTime(
                    fecha.year,
                    fecha.month,
                    fecha.day,
                    hora.hour,
                    hora.minute,
                  );
                  setModalState(() {
                    fechaInicioSeleccionada = nuevaFecha;
                  });
                }
              }
            }

            Future<void> seleccionarFechaFin() async {
              final fecha = await showDatePicker(
                context: context,
                initialDate: fechaFinSeleccionada,
                firstDate: DateTime(2020),
                lastDate: DateTime.now().add(const Duration(days: 1)),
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
                  initialTime: TimeOfDay.fromDateTime(fechaFinSeleccionada),
                );
                if (hora != null) {
                  final nuevaFecha = DateTime(
                    fecha.year,
                    fecha.month,
                    fecha.day,
                    hora.hour,
                    hora.minute,
                  );
                  setModalState(() {
                    fechaFinSeleccionada = nuevaFecha;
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
                    actividadEditando == null ? "Registrar Actividad" : "Editar Actividad",
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                      color: textoClaro,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: textoGris),
                    onPressed: () => Navigator.of(context).pop(),
                  )
                ],
              ),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: 550,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Divider(color: Colors.white12),
                      const SizedBox(height: 12),

                      if (userProvider.usuarioActual == null) ...[
                        // SELECTOR DE DEPORTISTA
                        const Text("Deportista:", style: TextStyle(color: textoGris, fontSize: 13, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: fondoInput,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withOpacity(0.08)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              value: usuarioSeleccionadoId,
                              hint: const Text("Seleccionar deportista", style: TextStyle(color: textoGris)),
                              dropdownColor: fondoTarjeta,
                              style: const TextStyle(color: textoClaro, fontSize: 16),
                              icon: const Icon(Icons.arrow_drop_down, color: lilaIntenso),
                              isExpanded: true,
                              items: userProvider.usuarios.map((u) {
                                return DropdownMenuItem<int>(
                                  value: u.idUsuario,
                                  child: Text("${u.nombre} ${u.apellido} (${u.pesoKg} kg)"),
                                );
                              }).toList(),
                              onChanged: (val) {
                                setModalState(() {
                                  usuarioSeleccionadoId = val;
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      // SELECTOR DE TIPO DE ACTIVIDAD
                      const Text("Tipo de Actividad:", style: TextStyle(color: textoGris, fontSize: 13, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: fondoInput,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withOpacity(0.08)),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<int>(
                            value: tipoActividadSeleccionadoId,
                            hint: const Text("Seleccionar actividad", style: TextStyle(color: textoGris)),
                            dropdownColor: fondoTarjeta,
                            style: const TextStyle(color: textoClaro, fontSize: 16),
                            icon: const Icon(Icons.arrow_drop_down, color: lilaIntenso),
                            isExpanded: true,
                            items: actTypeProvider.tiposActividad.map((t) {
                              final activeColor = parseColor(t.colorHex);
                              return DropdownMenuItem<int>(
                                value: t.idTipo,
                                child: Row(
                                  children: [
                                    Icon(getIconData(t.iconoNombre), color: activeColor, size: 20),
                                    const SizedBox(width: 10),
                                    Text(t.nombreTipo),
                                  ],
                                ),
                              );
                            }).toList(),
                            onChanged: (val) {
                              setModalState(() {
                                tipoActividadSeleccionadoId = val;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // FECHAS INICIO Y FIN
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Inicio:", style: TextStyle(color: textoGris, fontSize: 12)),
                                const SizedBox(height: 6),
                                InkWell(
                                  onTap: seleccionarFechaInicio,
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
                                        const Icon(Icons.calendar_today_outlined, color: lilaIntenso, size: 16),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            DateFormat('dd/MM HH:mm').format(fechaInicioSeleccionada),
                                            style: const TextStyle(color: textoClaro, fontSize: 13),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Fin:", style: TextStyle(color: textoGris, fontSize: 12)),
                                const SizedBox(height: 6),
                                InkWell(
                                  onTap: seleccionarFechaFin,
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
                                        const Icon(Icons.calendar_today_outlined, color: lilaIntenso, size: 16),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            DateFormat('dd/MM HH:mm').format(fechaFinSeleccionada),
                                            style: const TextStyle(color: textoClaro, fontSize: 13),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // DISTANCIA Y DURACIÓN
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: distanciaController,
                              style: const TextStyle(color: textoClaro),
                              keyboardType: TextInputType.number,
                              decoration: _inputDecoration("Distancia (metros)", Icons.map_outlined, helper: "Ej: 5000"),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: duracionController,
                              style: const TextStyle(color: textoClaro),
                              keyboardType: TextInputType.number,
                              decoration: _inputDecoration("Duración (segundos)", Icons.timer_outlined, helper: "Ej: 1800 (30 min)"),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // DESNIVELES POSITIVO Y NEGATIVO
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: desnivelPositivoController,
                              style: const TextStyle(color: textoClaro),
                              keyboardType: TextInputType.number,
                              decoration: _inputDecoration("Desnivel Pos. (m)", Icons.trending_up_outlined),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: desnivelNegativoController,
                              style: const TextStyle(color: textoClaro),
                              keyboardType: TextInputType.number,
                              decoration: _inputDecoration("Desnivel Neg. (m)", Icons.trending_down_outlined),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      // ESTADO DE ACTIVIDAD
                      const Text("Estado:", style: TextStyle(color: textoGris, fontSize: 13, fontWeight: FontWeight.w600)),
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
                            value: estadoSeleccionado,
                            dropdownColor: fondoTarjeta,
                            style: const TextStyle(color: textoClaro, fontSize: 16),
                            icon: const Icon(Icons.arrow_drop_down, color: lilaIntenso),
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(value: 'completada', child: Text("Completada")),
                              DropdownMenuItem(value: 'cancelada', child: Text("Cancelada")),
                              DropdownMenuItem(value: 'pausada', child: Text("Pausada")),
                            ],
                            onChanged: (val) {
                              if (val != null) {
                                setModalState(() {
                                  estadoSeleccionado = val;
                                });
                              }
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // NOTAS
                      TextField(
                        controller: notaController,
                        style: const TextStyle(color: textoClaro),
                        maxLines: 2,
                        decoration: _inputDecoration("Notas adicionales / Observaciones", Icons.notes_outlined),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    setModalState(() {
                      limpiarFormulario();
                    });
                  },
                  child: const Text("Limpiar", style: TextStyle(color: Colors.orangeAccent, fontFamily: 'Poppins')),
                ),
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
                  onPressed: guardarActividad,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: lilaIntenso,
                    foregroundColor: Colors.black,
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: Text(
                    actividadEditando == null ? "Registrar" : "Guardar",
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

  // ----------------------------------------------------
  // ELIMINAR ACTIVIDAD
  // ----------------------------------------------------
  void confirmarEliminarModal(Actividad a) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: fondoTarjeta,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Colors.redAccent, width: 0.8),
          ),
          title: Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
              const SizedBox(width: 10),
              const Text(
                "¿Eliminar Registro?",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  color: textoClaro,
                ),
              ),
            ],
          ),
          content: const Text(
            "¿Está seguro de que desea eliminar permanentemente este registro de actividad? Esta acción no se puede deshacer.",
            style: TextStyle(color: textoClaro, height: 1.4),
          ),
          actions: [
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white.withOpacity(0.12)),
                foregroundColor: textoClaro,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Cancelar", style: TextStyle(fontFamily: 'Poppins')),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                final provider = Provider.of<ActividadProvider>(context, listen: false);
                await provider.eliminar(a.idActividad);
                mostrarAlerta("Registro de actividad eliminado.");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Eliminar", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  // ----------------------------------------------------
  // DIÁLOGO GPS Y SIMULACIÓN DE RUTA (CRUD PUNTO RUTA)
  // ----------------------------------------------------
  void abrirGpsRutaModal(Actividad a) {
    final db = AppDatabase();
    
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return FutureBuilder<List<PuntoRuta>>(
              future: db.listarPuntosRutaPorActividad(a.idActividad),
              builder: (context, snapshot) {
                final cargando = snapshot.connectionState == ConnectionState.waiting;
                final puntos = snapshot.data ?? [];

                Future<void> simularTrackGps() async {
                  setModalState(() {
                    // Muestra spinner durante la simulación
                  });
                  
                  // Generar 5 trackpoints realistas
                  final baseLat = -12.046374;
                  final baseLng = -77.031024;

                  for (int i = 1; i <= 5; i++) {
                    await db.insertarPuntoRuta(
                      PuntoRutasCompanion(
                        idActividad: Value(a.idActividad),
                        latitud: Value(baseLat + (i * 0.0005)),
                        longitud: Value(baseLng + (i * 0.0008)),
                        altitudMetros: Value(120.0 + (i * 2.5)),
                        timestampRelativoSeg: Value(i * 120),
                        velocidadInstantaneaMs: Value(2.5 + (i * 0.2)),
                        distanciaDesdeInicioMetros: Value(i * 300),
                        frecuenciaCardiaca: Value(120 + (i * 5)),
                      ),
                    );
                  }
                  
                  // Forzar refresco
                  setModalState(() {});
                  mostrarAlerta("¡Track de ruta GPS simulado y guardado en SQLite!");
                }

                Future<void> borrarRuta() async {
                  await db.eliminarPuntosRutaPorActividad(a.idActividad);
                  setModalState(() {});
                  mostrarAlerta("Ruta GPS eliminada.");
                }

                return AlertDialog(
                  backgroundColor: fondoTarjeta,
                  surfaceTintColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: lilaIntenso.withOpacity(0.2)),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.map_outlined, color: lilaIntenso),
                          SizedBox(width: 10),
                          Text("Track GPS / Ruta", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: textoClaro)),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: textoGris),
                        onPressed: () => Navigator.of(context).pop(),
                      )
                    ],
                  ),
                  content: SizedBox(
                    width: 550,
                    height: 380,
                    child: cargando
                        ? const Center(child: CircularProgressIndicator(color: lilaIntenso))
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Distancia total registrada: ${(a.distanciaMetros / 1000.0).toStringAsFixed(2)} km",
                                style: const TextStyle(color: textoGris, fontSize: 13),
                              ),
                              const SizedBox(height: 12),
                              const Divider(color: Colors.white10),
                              const SizedBox(height: 10),
                              
                              Expanded(
                                child: puntos.isEmpty
                                    ? Center(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.location_off_outlined, size: 48, color: textoGris.withOpacity(0.4)),
                                            const SizedBox(height: 10),
                                            const Text(
                                              "No hay coordenadas GPS registradas.",
                                              style: TextStyle(color: textoGris, fontSize: 13, fontFamily: 'Poppins'),
                                            ),
                                            const SizedBox(height: 15),
                                            ElevatedButton.icon(
                                              onPressed: simularTrackGps,
                                              icon: const Icon(Icons.auto_awesome, color: Colors.amber, size: 16),
                                              label: const Text("Simular Grabación GPS"),
                                              style: ElevatedButton.styleFrom(backgroundColor: lilaIntenso, foregroundColor: Colors.black),
                                            )
                                          ],
                                        ),
                                      )
                                    : ListView.builder(
                                        physics: const BouncingScrollPhysics(),
                                        itemCount: puntos.length,
                                        itemBuilder: (context, index) {
                                          final p = puntos[index];
                                          return Container(
                                            margin: const EdgeInsets.only(bottom: 8),
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: fondoInput,
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: Colors.white.withOpacity(0.04)),
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Punto ${index + 1} - Tiempo: +${p.timestampRelativoSeg}s",
                                                      style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold, fontSize: 12),
                                                    ),
                                                    const SizedBox(height: 3),
                                                    Text(
                                                      "Lat: ${p.latitud.toStringAsFixed(6)} | Lng: ${p.longitud.toStringAsFixed(6)}",
                                                      style: const TextStyle(color: textoGris, fontSize: 10),
                                                    ),
                                                  ],
                                                ),
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      "${p.altitudMetros?.toStringAsFixed(1)} msnm",
                                                      style: const TextStyle(color: lilaIntenso, fontWeight: FontWeight.bold, fontSize: 11),
                                                    ),
                                                    if (p.frecuenciaCardiaca != null)
                                                      Text(
                                                        "❤️ ${p.frecuenciaCardiaca} ppm",
                                                        style: const TextStyle(color: Colors.redAccent, fontSize: 10),
                                                      ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                              ),
                            ],
                          ),
                  ),
                  actions: [
                    if (puntos.isNotEmpty)
                      OutlinedButton.icon(
                        onPressed: borrarRuta,
                        icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 16),
                        label: const Text("Borrar GPS", style: TextStyle(color: Colors.redAccent)),
                        style: OutlinedButton.styleFrom(side: BorderSide(color: Colors.redAccent.withOpacity(0.3))),
                      ),
                    OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(foregroundColor: textoClaro),
                      child: const Text("Cerrar"),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  // ----------------------------------------------------
  // DIÁLOGO DE GRABACIÓN EN VIVO (MOCK GPS TRACKER ESTILO STRAVA)
  // ----------------------------------------------------
  void abrirGrabarEnVivoModal() {
    final userProvider = Provider.of<UsuarioProvider>(context, listen: false);
    final actTypeProvider = Provider.of<TipoActividadProvider>(context, listen: false);
    final provider = Provider.of<ActividadProvider>(context, listen: false);
    final db = AppDatabase();

    final uActual = userProvider.usuarioActual;
    final int targetUserId = uActual?.idUsuario ?? userProvider.usuarios.first.idUsuario;
    int? liveTipoId = actTypeProvider.tiposActividad.isNotEmpty 
        ? actTypeProvider.tiposActividad.first.idTipo 
        : null;

    showDialog(
      context: context,
      barrierDismissible: false, // Must stop/cancel to close
      builder: (context) {
        Timer? recordingTimer;
        int segundos = 0;
        double distanciaMetros = 0.0;
        int calorias = 0;
        bool isPaused = false;
        int bpm = 120;
        
        // Simular ruta GPS agregando puntos en una lista temporal
        final List<Map<String, double>> puntosSimulados = [];
        final baseLat = -12.046374;
        final baseLng = -77.031024;

        return StatefulBuilder(
          builder: (context, setModalState) {
            // Inicializar timer
            if (recordingTimer == null) {
              recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
                if (!isPaused) {
                  setModalState(() {
                    segundos++;
                    // Simular ritmo de carrera: ~3 metros por segundo
                    distanciaMetros += 2.8;
                    
                    // Frecuencia cardíaca fluctúa de forma realista
                    bpm = 130 + (segundos % 20);

                    // Añadir punto GPS cada 5 segundos
                    if (segundos % 5 == 0) {
                      final factor = segundos / 5;
                      puntosSimulados.add({
                        'lat': baseLat + (factor * 0.0003),
                        'lng': baseLng + (factor * 0.0004),
                        'alt': 120.0 + (factor * 0.5),
                        'vel': 2.8,
                        'dist': distanciaMetros,
                      });
                    }

                    // Calcular calorías estimadas basándose en el MET
                    if (liveTipoId != null) {
                      final tipo = actTypeProvider.tiposActividad.firstWhere(
                        (t) => t.idTipo == liveTipoId,
                        orElse: () => actTypeProvider.tiposActividad.first,
                      );
                      // Fórmula simple: MET * pesoKg * (segundos / 3600)
                      final peso = uActual?.pesoKg ?? 70.0;
                      calorias = (tipo.factorCaloricoMet * peso * (segundos / 3600.0)).toInt();
                    }
                  });
                }
              });
            }

            // Formatear duración HH:MM:SS
            String dosDigitos(int n) => n.toString().padLeft(2, '0');
            final horasStr = dosDigitos(segundos ~/ 3600);
            final minStr = dosDigitos((segundos % 3600) ~/ 60);
            final segStr = dosDigitos(segundos % 60);
            final tiempoFormateado = segundos >= 3600 
                ? "$horasStr:$minStr:$segStr" 
                : "$minStr:$segStr";

            // Ritmo promedio (min/km)
            String ritmoFormateado = "--:--";
            if (distanciaMetros > 0) {
              final ritTotalSeg = (segundos / (distanciaMetros / 1000.0)).toInt();
              final ritMin = ritTotalSeg ~/ 60;
              final ritSeg = ritTotalSeg % 60;
              ritmoFormateado = "$ritMin:${dosDigitos(ritSeg)}";
            }

            final tipoSeleccionado = liveTipoId != null
                ? actTypeProvider.tiposActividad.firstWhere((t) => t.idTipo == liveTipoId)
                : null;
            final Color colorTema = tipoSeleccionado != null 
                ? parseColor(tipoSeleccionado.colorHex) 
                : lilaIntenso;

            Future<void> guardarGrabacion() async {
              recordingTimer?.cancel();
              
              if (segundos < 5) {
                mostrarAlerta("La sesión es demasiado corta para guardarse.", esError: true);
                Navigator.of(context).pop();
                return;
              }

              // Registrar actividad
              final ahora = DateTime.now();
              final inicio = ahora.subtract(Duration(seconds: segundos));
              
              try {
                final newId = await db.insertarActividad(
                  ActividadesCompanion(
                    idUsuario: Value(targetUserId),
                    idTipo: Value(liveTipoId!),
                    fechaHoraInicio: Value(inicio),
                    fechaHoraFin: Value(ahora),
                    distanciaMetros: Value(distanciaMetros.toInt()),
                    duracionSegundos: Value(segundos),
                    velocidadPromedioMs: Value(distanciaMetros / segundos),
                    ritmoPromedioSegKm: Value(distanciaMetros > 0 ? (segundos / (distanciaMetros / 1000.0)).toInt() : 0),
                    desnivelPositivoMetros: Value(15 + (segundos ~/ 120)),
                    desnivelNegativoMetros: Value(10 + (segundos ~/ 150)),
                    caloriasEstimadas: Value(calorias),
                    estado: const Value('completada'),
                    nota: Value("Grabación en vivo - ${tipoSeleccionado?.nombreTipo ?? 'Deporte'}"),
                  ),
                );

                // Insertar los puntos GPS simulados en la base de datos
                for (int i = 0; i < puntosSimulados.length; i++) {
                  final p = puntosSimulados[i];
                  await db.insertarPuntoRuta(
                    PuntoRutasCompanion(
                      idActividad: Value(newId),
                      latitud: Value(p['lat']!),
                      longitud: Value(p['lng']!),
                      altitudMetros: Value(p['alt']!),
                      timestampRelativoSeg: Value((i + 1) * 5),
                      velocidadInstantaneaMs: Value(p['vel']!),
                      distanciaDesdeInicioMetros: Value(p['dist']!.toInt()),
                      frecuenciaCardiaca: Value(130 + (i % 5) * 4),
                    ),
                  );
                }

                // Refrescar listado de actividades
                await provider.cargarActividades();
                
                if (context.mounted) {
                  Navigator.of(context).pop();
                  mostrarAlerta("¡Entrenamiento guardado con éxito!");
                }
              } catch (e) {
                mostrarAlerta("Error al guardar actividad: $e", esError: true);
              }
            }

            return AlertDialog(
              backgroundColor: fondoOscuro,
              surfaceTintColor: Colors.transparent,
              contentPadding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(color: colorTema.withOpacity(0.4), width: 1.5),
              ),
              content: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: SizedBox(
                  width: 500,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // CABECERA GRABACIÓN
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        color: fondoTarjeta,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.fiber_manual_record, color: isPaused ? Colors.grey : Colors.red, size: 16),
                                const SizedBox(width: 8),
                                Text(
                                  isPaused ? "GRABACIÓN EN PAUSA" : "GRABANDO EN VIVO",
                                  style: TextStyle(
                                    fontFamily: 'Poppins', 
                                    fontWeight: FontWeight.bold, 
                                    fontSize: 12, 
                                    color: isPaused ? textoGris : Colors.red,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ],
                            ),
                            
                            // SELECTOR DE TIPO DE ACTIVIDAD LIVE (MOCK)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: fondoInput,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.white10),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<int>(
                                  value: liveTipoId,
                                  dropdownColor: fondoTarjeta,
                                  style: const TextStyle(color: textoClaro, fontSize: 13, fontFamily: 'Poppins', fontWeight: FontWeight.w600),
                                  icon: Icon(Icons.arrow_drop_down, color: colorTema, size: 18),
                                  items: actTypeProvider.tiposActividad.map((t) {
                                    return DropdownMenuItem<int>(
                                      value: t.idTipo,
                                      child: Text(t.nombreTipo),
                                    );
                                  }).toList(),
                                  onChanged: (val) {
                                    if (val != null) {
                                      setModalState(() {
                                        liveTipoId = val;
                                      });
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // SECCIÓN DE CRONÓMETRO
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Column(
                          children: [
                            const Text(
                              "TIEMPO TRANSCURRIDO",
                              style: TextStyle(fontFamily: 'Poppins', fontSize: 11, color: textoGris, fontWeight: FontWeight.bold, letterSpacing: 0.8),
                            ),
                            Text(
                              tiempoFormateado,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 64,
                                fontWeight: FontWeight.bold,
                                color: colorTema,
                                letterSpacing: -1.0,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // SECCIÓN DE MOCK GPS MAP & HEART RATE PULSING
                      Container(
                        height: 90,
                        margin: const EdgeInsets.symmetric(horizontal: 24),
                        decoration: BoxDecoration(
                          color: fondoTarjeta,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white.withOpacity(0.04)),
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Líneas de pulso simuladas
                            Positioned.fill(
                              child: CustomPaint(
                                painter: PulseWavePainter(color: colorTema.withOpacity(0.15)),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.gps_fixed, color: Colors.greenAccent, size: 16),
                                const SizedBox(width: 8),
                                Text(
                                  "Señal GPS Excelente • ${puntosSimulados.length} trackpoints",
                                  style: const TextStyle(color: Colors.greenAccent, fontSize: 11, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // GRID DE MÉTRICAS EN VIVO
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 2.2,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            // DISTANCIA
                            _liveMetricTile("DISTANCIA (KM)", (distanciaMetros / 1000.0).toStringAsFixed(2), Icons.map_outlined, colorTema),
                            // RITMO
                            _liveMetricTile("RITMO (/KM)", ritmoFormateado, Icons.speed_outlined, colorTema),
                            // CALORÍAS
                            _liveMetricTile("CALORÍAS", "$calorias kcal", Icons.local_fire_department_outlined, colorTema),
                            // FRECUENCIA CARDÍACA
                            _liveMetricTile("RITMO CARDÍACO", "$bpm ppm", Icons.favorite_border_outlined, Colors.redAccent, isPulsing: !isPaused),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      // CONTROLES DE GRABACIÓN
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                        color: fondoTarjeta,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Botón de Cancelar / Descartar
                            OutlinedButton.icon(
                              onPressed: () {
                                recordingTimer?.cancel();
                                Navigator.of(context).pop();
                                mostrarAlerta("Entrenamiento descartado.");
                              },
                              icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                              label: const Text("Descartar", style: TextStyle(color: Colors.redAccent, fontFamily: 'Poppins')),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: Colors.redAccent.withOpacity(0.3)),
                                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),

                            // Botón Pausar / Reanudar
                            ElevatedButton.icon(
                              onPressed: () {
                                setModalState(() {
                                  isPaused = !isPaused;
                                });
                              },
                              icon: Icon(isPaused ? Icons.play_arrow : Icons.pause, color: Colors.black),
                              label: Text(
                                isPaused ? "Reanudar" : "Pausar", 
                                style: const TextStyle(color: Colors.black, fontFamily: 'Poppins', fontWeight: FontWeight.bold)
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isPaused ? Colors.greenAccent : Colors.orangeAccent,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),

                            // Botón Finalizar y Guardar
                            ElevatedButton.icon(
                              onPressed: guardarGrabacion,
                              icon: const Icon(Icons.stop, color: Colors.white),
                              label: const Text("Finalizar", style: TextStyle(color: Colors.white, fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: colorTema,
                                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _liveMetricTile(String label, String value, IconData icon, Color color, {bool isPulsing = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: fondoTarjeta,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: textoGris, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(color: textoClaro, fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // ----------------------------------------------------
  // VISTA PRINCIPAL
  // ----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ActividadProvider>(context);
    final userProvider = Provider.of<UsuarioProvider>(context);
    final actTypeProvider = Provider.of<TipoActividadProvider>(context);

    final uActual = userProvider.usuarioActual;
    
    // Filtrar actividades del usuario actual
    final actividadesUsuario = uActual != null
        ? provider.actividades.where((a) => a.idUsuario == uActual.idUsuario).toList()
        : provider.actividades;

    // Filtrar actividades por búsqueda
    final actividadesFiltradas = actividadesUsuario.where((a) {
      final query = filtroBusqueda.toLowerCase();
      final matchNota = (a.nota ?? '').toLowerCase().contains(query);
      return query.isEmpty || matchNota;
    }).toList();

    // Calcular Métricas Globales
    final totalActividades = actividadesUsuario.length;
    double totalDistanciaKm = 0.0;
    int totalCalorias = 0;
    int totalSegundos = 0;

    for (var a in actividadesUsuario) {
      totalDistanciaKm += (a.distanciaMetros / 1000.0);
      totalCalorias += (a.caloriasEstimadas ?? 0);
      totalSegundos += a.duracionSegundos;
    }

    final totalHoras = totalSegundos / 3600.0;

    final isDesktop = MediaQuery.of(context).size.width >= 950;

    return Scaffold(
      backgroundColor: fondoOscuro,
      drawer: const AppNavigationDrawer(currentRoute: 'monitoreo'),
      appBar: AppBar(
        backgroundColor: fondoTarjeta,
        elevation: 0,
        title: const Text(
          "Monitoreo al Aire Libre",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: textoClaro,
            letterSpacing: 0.8,
          ),
        ),
        actions: [
          // BOTÓN GRABACIÓN EN VIVO (ESTILO STRAVA)
          Container(
            margin: const EdgeInsets.only(right: 8),
            child: ElevatedButton.icon(
              onPressed: () {
                if (userProvider.usuarios.isEmpty) {
                  mostrarAlerta("Debe registrar al menos un Deportista antes de iniciar la grabación.", esError: true);
                } else if (actTypeProvider.tiposActividad.isEmpty) {
                  mostrarAlerta("Debe crear al menos un Tipo de Actividad antes de iniciar la grabación.", esError: true);
                } else {
                  abrirGrabarEnVivoModal();
                }
              },
              icon: const Icon(Icons.play_circle_fill, size: 20, color: Colors.white),
              label: const Text(
                "Grabar en Vivo",
                style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                elevation: 2,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          // BOTÓN MANUAL
          Container(
            margin: const EdgeInsets.only(right: 15),
            child: ElevatedButton.icon(
              onPressed: () {
                if (userProvider.usuarios.isEmpty) {
                  mostrarAlerta("Debe registrar al menos un Deportista antes de registrar actividades.", esError: true);
                } else if (actTypeProvider.tiposActividad.isEmpty) {
                  mostrarAlerta("Debe crear al menos un Tipo de Actividad antes de registrar actividades.", esError: true);
                } else {
                  // Valores iniciales por defecto si hay catálogos creados
                  usuarioSeleccionadoId = userProvider.usuarios.first.idUsuario;
                  tipoActividadSeleccionadoId = actTypeProvider.tiposActividad.first.idTipo;
                  abrirFormularioModal();
                }
              },
              icon: const Icon(Icons.add, size: 20, color: Colors.black),
              label: const Text(
                "Registrar Actividad",
                style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: Colors.black),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: lilaIntenso,
                elevation: 2,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          )
        ],
      ),
      body: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                // METRICAS TOP PANEL
                Container(
                  padding: const EdgeInsets.all(16),
                  color: fondoTarjeta.withOpacity(0.5),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = constraints.maxWidth < 600 ? 2 : 4;
                      return GridView.count(
                        crossAxisCount: cols,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: cols == 2 ? 2.5 : 2.8,
                        children: [
                          _metricaCard("Sesiones Logueadas", totalActividades.toString(), Icons.fitness_center, lilaIntenso),
                          _metricaCard("Distancia Total", "${totalDistanciaKm.toStringAsFixed(1)} km", Icons.map_outlined, Colors.blueAccent),
                          _metricaCard("Calorías Estimadas", "$totalCalorias kcal", Icons.local_fire_department_outlined, Colors.orangeAccent),
                          _metricaCard("Tiempo de Esfuerzo", "${totalHoras.toStringAsFixed(1)} hrs", Icons.timer_outlined, Colors.greenAccent),
                        ],
                      );
                    },
                  ),
                ),

                const SizedBox(height: 10),

                // FILTRO DE BUSQUEDA
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: buscarController,
                          style: const TextStyle(color: textoClaro, fontSize: 14),
                          decoration: InputDecoration(
                            hintText: "Buscar por deportista o palabras clave...",
                            hintStyle: const TextStyle(color: textoGris),
                            prefixIcon: const Icon(Icons.search, color: textoGris, size: 20),
                            suffixIcon: buscarController.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear, color: textoGris, size: 18),
                                    onPressed: () => buscarController.clear(),
                                  )
                                : null,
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
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // LISTA DE ACTIVIDADES
                Expanded(
                  child: provider.cargando
                      ? const Center(child: CircularProgressIndicator(color: lilaIntenso))
                      : actividadesFiltradas.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.directions_run_outlined, size: 64, color: textoGris.withOpacity(0.5)),
                                  const SizedBox(height: 12),
                                  Text(
                                    filtroBusqueda.isEmpty
                                        ? "No hay actividades registradas en el sistema."
                                        : "No se encontraron coincidencias para '$filtroBusqueda'.",
                                    style: const TextStyle(color: textoGris, fontSize: 15, fontFamily: 'Poppins'),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 15),
                                  if (filtroBusqueda.isEmpty)
                                    ElevatedButton(
                                      onPressed: () {
                                        if (userProvider.usuarios.isEmpty || actTypeProvider.tiposActividad.isEmpty) {
                                          mostrarAlerta("Debe registrar Deportistas y Tipos de Actividad antes.", esError: true);
                                        } else {
                                          usuarioSeleccionadoId = userProvider.usuarios.first.idUsuario;
                                          tipoActividadSeleccionadoId = actTypeProvider.tiposActividad.first.idTipo;
                                          abrirFormularioModal();
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(backgroundColor: lilaIntenso),
                                      child: const Text("Registrar Primera Actividad", style: TextStyle(color: Colors.black)),
                                    )
                                ],
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.all(16),
                              physics: const BouncingScrollPhysics(),
                              itemCount: actividadesFiltradas.length,
                              itemBuilder: (context, index) {
                                final a = actividadesFiltradas[index];

                                // Encontrar deportista y tipo de actividad en catálogos
                                final deportista = userProvider.usuarios.firstWhere(
                                  (u) => u.idUsuario == a.idUsuario,
                                  orElse: () => Usuario(
                                    idUsuario: 0,
                                    nombre: "Desconocido",
                                    apellido: "",
                                    email: "",
                                    fechaNacimiento: DateTime.now(),
                                    pesoKg: 0,
                                    alturaM: 0,
                                    genero: "",
                                    fechaRegistro: DateTime.now(),
                                  ),
                                );

                                final tipoAct = actTypeProvider.tiposActividad.firstWhere(
                                  (t) => t.idTipo == a.idTipo,
                                  orElse: () => TipoActividad(
                                    idTipo: 0,
                                    nombreTipo: "Desconocida",
                                    factorCaloricoMet: 1.0,
                                    colorHex: "#8B5CF6",
                                    iconoNombre: "directions_run",
                                    fechaCreacion: DateTime.now(),
                                  ),
                                );

                                final activeColor = parseColor(tipoAct.colorHex);
                                final activeIcon = getIconData(tipoAct.iconoNombre);

                                final velocidadKmh = (a.velocidadPromedioMs ?? 0) * 3.6;

                                return Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: fondoTarjeta,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: activeColor.withOpacity(0.12),
                                      width: 1,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: activeColor.withOpacity(0.04),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      )
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // CABECERA TARJETA
                                      Row(
                                        children: [
                                          CircleAvatar(
                                            backgroundColor: activeColor.withOpacity(0.15),
                                            radius: 20,
                                            child: Icon(activeIcon, color: activeColor, size: 20),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "${deportista.nombre} ${deportista.apellido}",
                                                  style: const TextStyle(
                                                    color: textoClaro,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 16,
                                                    fontFamily: 'Poppins',
                                                  ),
                                                ),
                                                Text(
                                                  "Esfuerzo: ${tipoAct.nombreTipo} • ${DateFormat('dd MMM yyyy, HH:mm').format(a.fechaHoraInicio)}",
                                                  style: const TextStyle(color: textoGris, fontSize: 12),
                                                ),
                                              ],
                                            ),
                                          ),
                                          // BADGE DE ESTADO
                                          _badgeEstado(a.estado),
                                          const SizedBox(width: 8),
                                                                                     PopupMenuButton<String>(
                                            icon: const Icon(Icons.more_vert, color: textoGris),
                                            color: fondoTarjeta,
                                            onSelected: (val) {
                                              if (val == 'edit') {
                                                abrirFormularioModal(actividad: a);
                                              } else if (val == 'delete') {
                                                confirmarEliminarModal(a);
                                              } else if (val == 'gps') {
                                                abrirGpsRutaModal(a);
                                              }
                                            },
                                            itemBuilder: (context) => [
                                              const PopupMenuItem(
                                                value: 'edit',
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.edit_outlined, color: Colors.blueAccent, size: 18),
                                                    SizedBox(width: 8),
                                                    Text("Editar", style: TextStyle(color: textoClaro)),
                                                  ],
                                                ),
                                              ),
                                              const PopupMenuItem(
                                                value: 'gps',
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.map_outlined, color: Colors.greenAccent, size: 18),
                                                    SizedBox(width: 8),
                                                    Text("Ruta / GPS", style: TextStyle(color: textoClaro)),
                                                  ],
                                                ),
                                              ),
                                              const PopupMenuItem(
                                                value: 'delete',
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.delete_outline, color: Colors.redAccent, size: 18),
                                                    SizedBox(width: 8),
                                                    Text("Eliminar", style: TextStyle(color: textoClaro)),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      const Divider(color: Colors.white12, height: 1),
                                      const SizedBox(height: 12),

                                      // METRICAS DE LA ACTIVIDAD
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: [
                                          _actividadMetricaItem(
                                            "Distancia", 
                                            "${(a.distanciaMetros / 1000.0).toStringAsFixed(2)} km", 
                                            Icons.map_outlined
                                          ),
                                          _actividadMetricaItem(
                                            "Duración", 
                                            formatDuracion(a.duracionSegundos), 
                                            Icons.timer_outlined
                                          ),
                                          _actividadMetricaItem(
                                            "Calorías", 
                                            "${a.caloriasEstimadas ?? 0} kcal", 
                                            Icons.local_fire_department_outlined
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),

                                      // ESTADISTICAS AVANZADAS (RITMO, VELOCIDAD, DESNIVEL)
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: fondoInput.withOpacity(0.5),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                                          children: [
                                            Column(
                                              children: [
                                                const Text("Vel. Promedio", style: TextStyle(color: textoGris, fontSize: 10)),
                                                const SizedBox(height: 2),
                                                Text(
                                                  "${velocidadKmh.toStringAsFixed(1)} km/h", 
                                                  style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold, fontSize: 12)
                                                ),
                                              ],
                                            ),
                                            Column(
                                              children: [
                                                const Text("Ritmo Medio", style: TextStyle(color: textoGris, fontSize: 10)),
                                                const SizedBox(height: 2),
                                                Text(
                                                  formatRitmo(a.ritmoPromedioSegKm), 
                                                  style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold, fontSize: 12)
                                                ),
                                              ],
                                            ),
                                            Column(
                                              children: [
                                                const Text("Desnivel +/-", style: TextStyle(color: textoGris, fontSize: 10)),
                                                const SizedBox(height: 2),
                                                Text(
                                                  "+${a.desnivelPositivoMetros}m / -${a.desnivelNegativoMetros}m", 
                                                  style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold, fontSize: 12)
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),

                                      if (a.nota != null && a.nota!.isNotEmpty) ...[
                                        const SizedBox(height: 10),
                                        Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(0.02),
                                            borderRadius: BorderRadius.circular(8),
                                            border: Border.all(color: Colors.white.withOpacity(0.04)),
                                          ),
                                          child: Row(
                                            children: [
                                              const Icon(Icons.notes, color: lilaIntenso, size: 14),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Text(
                                                  a.nota!,
                                                  style: const TextStyle(color: textoGris, fontSize: 12, fontStyle: FontStyle.italic),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                );
                              },
                            ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _metricaCard(String label, String valor, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: fondoTarjeta,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.12),
            radius: 18,
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: textoGris, fontSize: 10, fontFamily: 'Poppins'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  valor,
                  style: const TextStyle(
                    color: textoClaro, 
                    fontSize: 16, 
                    fontWeight: FontWeight.bold, 
                    fontFamily: 'Poppins'
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actividadMetricaItem(String label, String valor, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: lilaIntenso, size: 16),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: textoGris, fontSize: 9)),
            Text(
              valor, 
              style: const TextStyle(
                color: textoClaro, 
                fontWeight: FontWeight.bold, 
                fontSize: 13, 
                fontFamily: 'Poppins'
              )
            ),
          ],
        )
      ],
    );
  }

  Widget _badgeEstado(String estado) {
    Color color;
    String txt;

    switch (estado) {
      case 'completada':
        color = Colors.greenAccent;
        txt = "Completada";
        break;
      case 'cancelada':
        color = Colors.redAccent;
        txt = "Cancelada";
        break;
      case 'pausada':
        color = Colors.orangeAccent;
        txt = "Pausada";
        break;
      default:
        color = Colors.grey;
        txt = "Completada";
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.4), width: 0.8),
      ),
      child: Text(
        txt,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          fontFamily: 'Poppins',
        ),
      ),
    );
  }
}

class PulseWavePainter extends CustomPainter {
  final Color color;
  PulseWavePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(0, size.height / 2);
    for (double i = 0; i < size.width; i++) {
      final y = size.height / 2 + 
          (12 * (i % 25 == 0 ? 1 : 0) * (i % 50 == 0 ? -1 : 1)) +
          (1.5 * (i % 8 == 0 ? 1 : -1));
      path.lineTo(i, y);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

