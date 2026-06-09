import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../provider/usuario_provider.dart';
import '../provider/tipo_actividad_provider.dart';
import '../provider/analisis_provider.dart';
import '../database/database.dart';
import 'widgets/app_navigation_drawer.dart';

class AnalisisView extends StatefulWidget {
  const AnalisisView({super.key});

  @override
  State<AnalisisView> createState() => _AnalisisViewState();
}

class _AnalisisViewState extends State<AnalisisView> {
  static const Color lilaIntenso = Color(0xFF8B5CF6);
  static const Color fondoOscuro = Color(0xFF0A0A0A);
  static const Color fondoTarjeta = Color(0xFF161616);
  static const Color fondoInput = Color(0xFF222222);
  static const Color textoClaro = Color(0xFFF5F5F5);
  static const Color textoGris = Color(0xFFA0A0A0);

  // CONTROLLERS
  final totalKmController = TextEditingController();
  final totalActividadesController = TextEditingController();
  final totalTiempoController = TextEditingController();
  final promedioVelocidadController = TextEditingController();
  final totalCaloriasController = TextEditingController();
  final mejorDistanciaController = TextEditingController();

  // ESTADOS
  int? usuarioSeleccionadoId;
  DateTime periodoSeleccionado = DateTime.now();
  int? tipoActividadMasRealizadaId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final uProv = Provider.of<UsuarioProvider>(context, listen: false);
      final analisisProv = Provider.of<AnalisisProvider>(context, listen: false);
      Provider.of<TipoActividadProvider>(context, listen: false).cargarTiposActividad();
      
      final activeUser = uProv.usuarioActual;
      if (activeUser != null) {
        setState(() {
          usuarioSeleccionadoId = activeUser.idUsuario;
        });
        analisisProv.cargarAnalisisPorUsuario(activeUser.idUsuario);
      } else {
        uProv.cargarUsuarios().then((_) {
          if (uProv.usuarios.isNotEmpty) {
            setState(() {
              usuarioSeleccionadoId = uProv.usuarios.first.idUsuario;
            });
            analisisProv.cargarAnalisisPorUsuario(usuarioSeleccionadoId!);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    totalKmController.dispose();
    totalActividadesController.dispose();
    totalTiempoController.dispose();
    promedioVelocidadController.dispose();
    totalCaloriasController.dispose();
    mejorDistanciaController.dispose();
    super.dispose();
  }

  void limpiarFormulario() {
    totalKmController.clear();
    totalActividadesController.clear();
    totalTiempoController.clear();
    promedioVelocidadController.clear();
    totalCaloriasController.clear();
    mejorDistanciaController.clear();
    periodoSeleccionado = DateTime.now();
    tipoActividadMasRealizadaId = null;
  }

  String formatDuracion(int totalSegundos) {
    final horas = totalSegundos ~/ 3600;
    final minutos = (totalSegundos % 3600) ~/ 60;
    return "${horas}h ${minutos}m";
  }

  void mostrarAlerta(String mensaje, {bool esError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          mensaje,
          style: const TextStyle(color: Colors.white, fontFamily: 'Poppins'),
        ),
        backgroundColor: esError ? Colors.redAccent.withOpacity(0.9) : lilaIntenso.withOpacity(0.95),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(15),
      ),
    );
  }

  // DIÁLOGO PARA CREAR REGISTRO MANUAL DE ANÁLISIS (CRUD COMPLETO)
  void abrirFormularioModal() {
    limpiarFormulario();
    final actTypeProvider = Provider.of<TipoActividadProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Future<void> seleccionarMesPeriodo() async {
              final fecha = await showDatePicker(
                context: context,
                initialDate: periodoSeleccionado,
                firstDate: DateTime(2020),
                lastDate: DateTime.now().add(const Duration(days: 30)),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: const ColorScheme.dark(
                        primary: lilaIntenso,
                        surface: fondoTarjeta,
                        onSurface: textoClaro,
                      ),
                    ),
                    child: child!,
                  );
                },
              );
              if (fecha != null) {
                setModalState(() {
                  periodoSeleccionado = DateTime(fecha.year, fecha.month, 1);
                });
              }
            }

            Future<void> guardar() async {
              if (usuarioSeleccionadoId == null) {
                mostrarAlerta("Seleccione un Deportista.", esError: true);
                return;
              }

              final km = double.tryParse(totalKmController.text.trim()) ?? 0.0;
              final act = int.tryParse(totalActividadesController.text.trim()) ?? 0;
              final time = int.tryParse(totalTiempoController.text.trim()) ?? 0;
              final vel = double.tryParse(promedioVelocidadController.text.trim()) ?? 0.0;
              final kcal = int.tryParse(totalCaloriasController.text.trim()) ?? 0;
              final best = double.tryParse(mejorDistanciaController.text.trim()) ?? 0.0;

              final provider = Provider.of<AnalisisProvider>(context, listen: false);
              try {
                await provider.registrarAnalisis(
                  idUsuario: usuarioSeleccionadoId!,
                  periodo: DateTime(periodoSeleccionado.year, periodoSeleccionado.month, 1),
                  totalKm: km,
                  totalActividades: act,
                  totalTiempoSegundos: time,
                  promedioVelocidadMs: vel,
                  totalCalorias: kcal,
                  tipoActividadMasRealizada: tipoActividadMasRealizadaId,
                  mejorDistanciaKm: best,
                );
                mostrarAlerta("¡Análisis de rendimiento registrado con éxito!");
                Navigator.of(context).pop();
              } catch (e) {
                mostrarAlerta(e.toString(), esError: true);
              }
            }

            return AlertDialog(
              backgroundColor: fondoTarjeta,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.white.withOpacity(0.08)),
              ),
              title: const Text("Registrar Informe de Rendimiento", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: textoClaro)),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: 500,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // SELECCIONAR MES
                      ListTile(
                        title: const Text("Período (Mes/Año):", style: TextStyle(color: textoGris, fontSize: 13)),
                        subtitle: Text(DateFormat('MMMM yyyy', 'es').format(periodoSeleccionado), style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold)),
                        trailing: const Icon(Icons.calendar_month, color: lilaIntenso),
                        onTap: seleccionarMesPeriodo,
                      ),
                      const Divider(color: Colors.white10),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(child: TextField(controller: totalKmController, style: const TextStyle(color: textoClaro), decoration: _inputDecoration("Total Km", Icons.route))),
                          const SizedBox(width: 10),
                          Expanded(child: TextField(controller: totalActividadesController, style: const TextStyle(color: textoClaro), decoration: _inputDecoration("Total Sesiones", Icons.fitness_center))),
                        ],
                      ),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(child: TextField(controller: totalTiempoController, style: const TextStyle(color: textoClaro), decoration: _inputDecoration("Total Tiempo (seg)", Icons.timer))),
                          const SizedBox(width: 10),
                          Expanded(child: TextField(controller: promedioVelocidadController, style: const TextStyle(color: textoClaro), decoration: _inputDecoration("Vel. Media (m/s)", Icons.speed))),
                        ],
                      ),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(child: TextField(controller: totalCaloriasController, style: const TextStyle(color: textoClaro), decoration: _inputDecoration("Total Calorías (kcal)", Icons.local_fire_department))),
                          const SizedBox(width: 10),
                          Expanded(child: TextField(controller: mejorDistanciaController, style: const TextStyle(color: textoClaro), decoration: _inputDecoration("Mejor Distancia (km)", Icons.star_border))),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // DEPORTE MAS REALIZADO
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Deporte con más constancia:", style: TextStyle(color: textoGris, fontSize: 13, fontWeight: FontWeight.w600)),
                      ),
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
                            value: tipoActividadMasRealizadaId,
                            hint: const Text("Opcional", style: TextStyle(color: textoGris)),
                            dropdownColor: fondoTarjeta,
                            style: const TextStyle(color: textoClaro, fontSize: 16),
                            isExpanded: true,
                            items: actTypeProvider.tiposActividad.map((t) {
                              return DropdownMenuItem<int>(
                                value: t.idTipo,
                                child: Text(t.nombreTipo),
                              );
                            }).toList(),
                            onChanged: (val) {
                              setModalState(() {
                                tipoActividadMasRealizadaId = val;
                              });
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text("Cancelar", style: TextStyle(color: textoClaro)),
                ),
                ElevatedButton(
                  onPressed: guardar,
                  style: ElevatedButton.styleFrom(backgroundColor: lilaIntenso, foregroundColor: Colors.black),
                  child: const Text("Guardar Registro", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // DIÁLOGO PARA ANÁLISIS AUTOMÁTICO REVOLUCIONARIO
  void abrirGeneradorAutomaticoModal() {
    DateTime fechaAuto = DateTime.now();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Future<void> seleccionarMes() async {
              final fecha = await showDatePicker(
                context: context,
                initialDate: fechaAuto,
                firstDate: DateTime(2020),
                lastDate: DateTime.now().add(const Duration(days: 30)),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: const ColorScheme.dark(
                        primary: lilaIntenso,
                        surface: fondoTarjeta,
                      ),
                    ),
                    child: child!,
                  );
                },
              );
              if (fecha != null) {
                setModalState(() {
                  fechaAuto = DateTime(fecha.year, fecha.month, 1);
                });
              }
            }

            Future<void> generar() async {
              if (usuarioSeleccionadoId == null) return;
              final provider = Provider.of<AnalisisProvider>(context, listen: false);
              try {
                await provider.generarAnalisisAutomatico(usuarioSeleccionadoId!, fechaAuto);
                mostrarAlerta("¡Análisis del período generado dinámicamente con éxito!");
                Navigator.of(context).pop();
              } catch (e) {
                mostrarAlerta(e.toString().replaceAll("Exception:", "").trim(), esError: true);
                Navigator.of(context).pop();
              }
            }

            return AlertDialog(
              backgroundColor: fondoTarjeta,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: lilaIntenso.withOpacity(0.3)),
              ),
              title: const Row(
                children: [
                  Icon(Icons.auto_awesome, color: Colors.amber, size: 24),
                  SizedBox(width: 10),
                  Text("Generar Análisis Inteligente", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: textoClaro)),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Esta tecnología escaneará automáticamente la base de datos de entrenamientos del deportista para compilar distancias, calorías y promedios reales del período.", style: TextStyle(color: textoGris, height: 1.4)),
                  const SizedBox(height: 16),
                  ListTile(
                    title: const Text("Mes para analizar:", style: TextStyle(color: textoGris, fontSize: 13)),
                    subtitle: Text(DateFormat('MMMM yyyy', 'es').format(fechaAuto), style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold, fontSize: 16)),
                    trailing: const Icon(Icons.calendar_month, color: lilaIntenso),
                    onTap: seleccionarMes,
                    tileColor: fondoInput,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  )
                ],
              ),
              actions: [
                OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text("Cancelar", style: TextStyle(color: textoClaro)),
                ),
                ElevatedButton(
                  onPressed: generar,
                  style: ElevatedButton.styleFrom(backgroundColor: lilaIntenso, foregroundColor: Colors.black),
                  child: const Text("Analizar Período", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: textoGris, fontSize: 12),
      prefixIcon: Icon(icon, color: lilaIntenso, size: 16),
      filled: true,
      fillColor: fondoInput,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.06)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: lilaIntenso, width: 1.2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UsuarioProvider>(context);
    final actTypeProvider = Provider.of<TipoActividadProvider>(context);
    final analisisProvider = Provider.of<AnalisisProvider>(context);

    return Scaffold(
      backgroundColor: fondoOscuro,
      drawer: const AppNavigationDrawer(currentRoute: 'analisis'),
      appBar: AppBar(
        backgroundColor: fondoTarjeta,
        title: const Text("Análisis de Rendimiento", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, fontSize: 20, color: textoClaro)),
        actions: [
          if (usuarioSeleccionadoId != null) ...[
            IconButton(
              icon: const Icon(Icons.auto_awesome, color: Colors.amber),
              onPressed: abrirGeneradorAutomaticoModal,
              tooltip: "Generación Inteligente",
            ),
            Container(
              margin: const EdgeInsets.only(right: 15, left: 5),
              child: ElevatedButton.icon(
                onPressed: abrirFormularioModal,
                icon: const Icon(Icons.add, color: Colors.black, size: 18),
                label: const Text("Log Analítico", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: lilaIntenso,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ]
        ],
      ),
      body: Column(
        children: [
          if (userProvider.usuarioActual == null)
            // FILTRO DEPORTISTA
            Container(
              padding: const EdgeInsets.all(16),
              color: fondoTarjeta.withOpacity(0.5),
              child: Row(
                children: [
                  const Icon(Icons.person_search, color: lilaIntenso),
                  const SizedBox(width: 12),
                  const Text("Deportista:", style: TextStyle(color: textoGris, fontWeight: FontWeight.w600)),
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
                              analisisProvider.cargarAnalisisPorUsuario(val);
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // LISTA DE REPORTES HISTÓRICOS
          Expanded(
            child: analisisProvider.cargando
                ? const Center(child: CircularProgressIndicator(color: lilaIntenso))
                : usuarioSeleccionadoId == null
                    ? const Center(child: Text("Registre y cargue deportistas para visualizar sus analíticas.", style: TextStyle(color: textoGris)))
                    : analisisProvider.reportes.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.analytics_outlined, size: 64, color: textoGris.withOpacity(0.4)),
                                const SizedBox(height: 12),
                                const Text("No hay reportes analíticos consolidados.", style: TextStyle(color: textoGris, fontFamily: 'Poppins')),
                                const SizedBox(height: 16),
                                ElevatedButton.icon(
                                  onPressed: abrirGeneradorAutomaticoModal,
                                  icon: const Icon(Icons.auto_awesome, color: Colors.amber, size: 16),
                                  label: const Text("Generar Análisis Inteligente"),
                                  style: ElevatedButton.styleFrom(backgroundColor: lilaIntenso, foregroundColor: Colors.black),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(16),
                            physics: const BouncingScrollPhysics(),
                            itemCount: analisisProvider.reportes.length,
                            itemBuilder: (context, index) {
                              final r = analisisProvider.reportes[index];

                              // Buscar tipo de actividad
                              TipoActividad? tipoAct;
                              if (r.tipoActividadMasRealizada != null) {
                                tipoAct = actTypeProvider.tiposActividad.firstWhere(
                                  (element) => element.idTipo == r.tipoActividadMasRealizada,
                                  orElse: () => TipoActividad(idTipo: 0, nombreTipo: "Mixto", factorCaloricoMet: 1.0, colorHex: "#8B5CF6", iconoNombre: "directions_run", fechaCreacion: DateTime.now()),
                                );
                              }

                              final velKmh = (r.promedioVelocidadMs ?? 0) * 3.6;

                              return Container(
                                margin: const EdgeInsets.only(bottom: 15),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: fondoTarjeta,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: Colors.white.withOpacity(0.06)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // CABECERA PERÍODO
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            const Icon(Icons.pie_chart_outline, color: lilaIntenso, size: 20),
                                            const SizedBox(width: 8),
                                            Text(
                                              DateFormat('MMMM yyyy', 'es').format(r.periodo).toUpperCase(),
                                              style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold, fontSize: 16, fontFamily: 'Poppins', letterSpacing: 0.8),
                                            ),
                                          ],
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                          decoration: BoxDecoration(color: lilaIntenso.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                                          child: Text("Actualizado: ${DateFormat('dd/MM').format(r.fechaActualizacion)}", style: const TextStyle(color: lilaIntenso, fontSize: 10, fontWeight: FontWeight.bold)),
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    const Divider(color: Colors.white12),
                                    const SizedBox(height: 12),

                                    // MÉTRICAS CARD
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        _metricBox("Sesiones", r.totalActividades.toString(), Icons.fitness_center),
                                        _metricBox("Distancia", "${r.totalKm.toStringAsFixed(1)} km", Icons.route),
                                        _metricBox("Esfuerzo", formatDuracion(r.totalTiempoSegundos), Icons.timer),
                                      ],
                                    ),
                                    const SizedBox(height: 15),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        _metricBox("Calorías", "${r.totalCalorias} kcal", Icons.local_fire_department),
                                        _metricBox("Vel. Media", "${velKmh.toStringAsFixed(1)} km/h", Icons.speed),
                                        _metricBox("Mejor Ruta", "${r.mejorDistanciaKm.toStringAsFixed(1)} km", Icons.star_border),
                                      ],
                                    ),
                                    const SizedBox(height: 15),

                                    // DEPORTE DESTACADO DEL PERÍODO
                                    if (tipoAct != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                        decoration: BoxDecoration(color: fondoInput, borderRadius: BorderRadius.circular(10)),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.auto_awesome, color: Colors.amber, size: 16),
                                            const SizedBox(width: 8),
                                            const Text("Deporte de Mayor Consistencia:", style: TextStyle(color: textoGris, fontSize: 12)),
                                            const SizedBox(width: 6),
                                            Text(tipoAct.nombreTipo, style: const TextStyle(color: textoClaro, fontSize: 12, fontWeight: FontWeight.bold)),
                                          ],
                                        ),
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

  Widget _metricBox(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: lilaIntenso, size: 18),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold, fontSize: 14, fontFamily: 'Poppins')),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: textoGris, fontSize: 10)),
      ],
    );
  }
}
