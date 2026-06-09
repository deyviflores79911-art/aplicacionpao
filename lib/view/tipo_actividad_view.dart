import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../provider/tipo_actividad_provider.dart';
import '../database/database.dart';
import 'widgets/app_navigation_drawer.dart';

class TipoActividadView extends StatefulWidget {
  const TipoActividadView({super.key});

  @override
  State<TipoActividadView> createState() => _TipoActividadViewState();
}

class _TipoActividadViewState extends State<TipoActividadView> {
  // PALETA DE COLORES
  static const Color lilaIntenso = Color(0xFF8B5CF6);
  static const Color fondoOscuro = Color(0xFF0A0A0A);
  static const Color fondoTarjeta = Color(0xFF161616);
  static const Color fondoInput = Color(0xFF222222);
  static const Color textoClaro = Color(0xFFF5F5F5);
  static const Color textoGris = Color(0xFFA0A0A0);

  // LISTA DE COLORES PREDEFINIDOS PREMIUM
  static const List<String> coloresPredefinidos = [
    '#8B5CF6', // Purple
    '#3B82F6', // Blue
    '#10B981', // Green
    '#EF4444', // Red
    '#F59E0B', // Orange
    '#EC4899', // Pink
    '#14B8A6', // Teal
    '#6366F1', // Indigo
  ];

  // LISTA DE ICONOS DE DEPORTE
  static const List<Map<String, dynamic>> iconosDeportes = [
    {'nombre': 'directions_run', 'icono': Icons.directions_run, 'label': 'Correr'},
    {'nombre': 'directions_bike', 'icono': Icons.directions_bike, 'label': 'Ciclismo'},
    {'nombre': 'pool', 'icono': Icons.pool, 'label': 'Natación'},
    {'nombre': 'fitness_center', 'icono': Icons.fitness_center, 'label': 'Gimnasio'},
    {'nombre': 'sports_soccer', 'icono': Icons.sports_soccer, 'label': 'Fútbol'},
    {'nombre': 'sports_basketball', 'icono': Icons.sports_basketball, 'label': 'Básquet'},
    {'nombre': 'self_improvement', 'icono': Icons.self_improvement, 'label': 'Yoga'},
    {'nombre': 'hiking', 'icono': Icons.hiking, 'label': 'Senderismo'},
    {'nombre': 'rowing', 'icono': Icons.rowing, 'label': 'Remo'},
  ];

  // CONTROLLERS
  final nombreController = TextEditingController();
  final metController = TextEditingController();
  final colorController = TextEditingController();
  final buscarController = TextEditingController();

  // ESTADOS FORMULARIO
  String colorSeleccionado = '#8B5CF6';
  String iconoSeleccionado = 'directions_run';
  TipoActividad? actividadEditando;
  String filtroBusqueda = '';

  @override
  void initState() {
    super.initState();
    // Cargar los tipos de actividad al iniciar la vista
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TipoActividadProvider>(context, listen: false).cargarTiposActividad();
    });
    buscarController.addListener(() {
      setState(() {
        filtroBusqueda = buscarController.text;
      });
    });
  }

  @override
  void dispose() {
    nombreController.dispose();
    metController.dispose();
    colorController.dispose();
    buscarController.dispose();
    super.dispose();
  }

  // ----------------------------------------------------
  // PARSER DE COLOR HEXADECIMAL A COLOR FLUTTER
  // ----------------------------------------------------
  Color parseColor(String hex) {
    try {
      final buffer = StringBuffer();
      if (hex.length == 6 || hex.length == 7) buffer.write('ff');
      buffer.write(hex.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return lilaIntenso; // Color por defecto si falla el parse
    }
  }

  // HELPER PARA OBTENER EL WIDGET DE ICONO POR SU NOMBRE
  IconData getIconData(String nombre) {
    final match = iconosDeportes.firstWhere(
      (element) => element['nombre'] == nombre,
      orElse: () => {'icono': Icons.directions_run},
    );
    return match['icono'] as IconData;
  }

  // ----------------------------------------------------
  // LIMPIAR Y RESETEAR FORMULARIO
  // ----------------------------------------------------
  void limpiarFormulario() {
    setState(() {
      actividadEditando = null;
      nombreController.clear();
      metController.clear();
      colorController.text = '#8B5CF6';
      colorSeleccionado = '#8B5CF6';
      iconoSeleccionado = 'directions_run';
    });
  }

  // ----------------------------------------------------
  // CARGAR DATOS PARA EDICIÓN
  // ----------------------------------------------------
  void cargarActividadParaEditar(TipoActividad t) {
    setState(() {
      actividadEditando = t;
      nombreController.text = t.nombreTipo;
      metController.text = t.factorCaloricoMet.toString();
      colorController.text = t.colorHex;
      colorSeleccionado = t.colorHex;
      iconoSeleccionado = t.iconoNombre;
    });
  }

  // ----------------------------------------------------
  // VALIDACIONES EN FRONTEND
  // ----------------------------------------------------
  String? validarCampos() {
    final nombre = nombreController.text.trim();
    final metStr = metController.text.trim();
    final color = colorController.text.trim();

    if (nombre.isEmpty || nombre.length < 3) {
      return "El nombre del tipo de actividad debe tener al menos 3 caracteres.";
    }
    if (nombre.length > 20) {
      return "El nombre del tipo de actividad no puede exceder los 20 caracteres.";
    }
    final met = double.tryParse(metStr);
    if (met == null || met < 1.0 || met > 20.0) {
      return "El factor calórico MET debe ser un número entre 1.0 y 20.0.";
    }
    if (!RegExp(r'^#[0-9a-fA-F]{6}$').hasMatch(color)) {
      return "El formato de color hexadecimal debe ser válido (ej: #8B5CF6).";
    }
    return null;
  }

  // ----------------------------------------------------
  // GUARDAR / REGISTRAR O ACTUALIZAR (MODAL FORM)
  // ----------------------------------------------------
  Future<void> guardarActividad() async {
    final error = validarCampos();
    if (error != null) {
      mostrarAlerta(error, esError: true);
      return;
    }

    final provider = Provider.of<TipoActividadProvider>(context, listen: false);

    try {
      if (actividadEditando == null) {
        // REGISTRAR NUEVO
        final exito = await provider.insertar(
          nombreTipo: nombreController.text.trim(),
          factorCaloricoMet: double.parse(metController.text.trim()),
          colorHex: colorController.text.trim(),
          iconoNombre: iconoSeleccionado,
        );
        if (exito) {
          mostrarAlerta("¡Tipo de actividad creado con éxito!");
          Navigator.of(context).pop(); // Cerrar modal del formulario
          limpiarFormulario();
        }
      } else {
        // ACTUALIZAR EXISTENTE
        final actividadActualizada = TipoActividad(
          idTipo: actividadEditando!.idTipo,
          nombreTipo: nombreController.text.trim(),
          factorCaloricoMet: double.parse(metController.text.trim()),
          colorHex: colorController.text.trim(),
          iconoNombre: iconoSeleccionado,
          fechaCreacion: actividadEditando!.fechaCreacion,
        );

        final exito = await provider.actualizar(actividadActualizada);
        if (exito) {
          mostrarAlerta("¡Actividad actualizada con éxito!");
          Navigator.of(context).pop(); // Cerrar modal
          limpiarFormulario();
        }
      }
    } catch (e) {
      mostrarAlerta(e.toString().replaceAll("Exception:", "").trim(), esError: true);
    }
  }

  // ----------------------------------------------------
  // MOSTRAR TOAST O SNACKBAR PERSONALIZADO
  // ----------------------------------------------------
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
  // ABRIR FORMULARIO DE TIPO ACTIVIDAD (MODAL DIALOG)
  // ----------------------------------------------------
  void abrirFormularioModal({TipoActividad? actividad}) {
    if (actividad != null) {
      cargarActividadParaEditar(actividad);
    } else {
      limpiarFormulario();
    }

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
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
                    actividadEditando == null ? "Crear Tipo Actividad" : "Editar Tipo Actividad",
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
                  width: 500,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Divider(color: Colors.white12),
                      const SizedBox(height: 12),
                      // NOMBRE TIPO
                      TextField(
                        controller: nombreController,
                        style: const TextStyle(color: textoClaro),
                        decoration: _inputDecoration("Nombre de la Actividad", Icons.category_outlined),
                      ),
                      const SizedBox(height: 12),
                      // FACTOR MET
                      TextField(
                        controller: metController,
                        style: const TextStyle(color: textoClaro),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: _inputDecoration(
                          "Factor MET (Equivalente Metabólico)", 
                          Icons.bolt_outlined,
                          helper: "Valor entre 1.0 y 20.0. Ej: 3.5 (Caminar), 8.0 (Correr)"
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // SELECTOR DE ICONO
                      const Text(
                        "Selecciona un Icono para la Actividad:",
                        style: TextStyle(
                          color: textoGris,
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 70,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          itemCount: iconosDeportes.length,
                          itemBuilder: (context, index) {
                            final item = iconosDeportes[index];
                            final isSelected = iconoSeleccionado == item['nombre'];
                            final activeColor = parseColor(colorSeleccionado);
                            return Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Tooltip(
                                message: item['label'],
                                child: InkWell(
                                  onTap: () {
                                    setModalState(() {
                                      iconoSeleccionado = item['nombre'];
                                    });
                                  },
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    width: 55,
                                    height: 55,
                                    decoration: BoxDecoration(
                                      color: isSelected ? activeColor.withOpacity(0.12) : fondoInput,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: isSelected ? activeColor : Colors.white.withOpacity(0.08),
                                        width: isSelected ? 2 : 1,
                                      ),
                                      boxShadow: isSelected ? [
                                        BoxShadow(
                                          color: activeColor.withOpacity(0.3),
                                          blurRadius: 8,
                                          spreadRadius: 1,
                                        )
                                      ] : null,
                                    ),
                                    child: Icon(
                                      item['icono'],
                                      color: isSelected ? activeColor : textoGris,
                                      size: 24,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),

                      // SELECTOR DE COLOR
                      const Text(
                        "Color Temático:",
                        style: TextStyle(
                          color: textoGris,
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: coloresPredefinidos.map((colorHexCode) {
                          final colorObject = parseColor(colorHexCode);
                          final isSelected = colorSeleccionado == colorHexCode;
                          return InkWell(
                            onTap: () {
                              setModalState(() {
                                colorSeleccionado = colorHexCode;
                                colorController.text = colorHexCode;
                              });
                            },
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: colorObject,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected ? Colors.white : Colors.transparent,
                                  width: 2,
                                ),
                                boxShadow: isSelected ? [
                                  BoxShadow(
                                    color: colorObject.withOpacity(0.6),
                                    blurRadius: 6,
                                    spreadRadius: 2,
                                  )
                                ] : null,
                              ),
                              child: isSelected
                                  ? const Icon(Icons.check, color: Colors.black, size: 16)
                                  : null,
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 12),
                      
                      // CAMPO TEXTO HEX PERSONALIZADO
                      TextField(
                        controller: colorController,
                        style: const TextStyle(color: textoClaro),
                        decoration: _inputDecoration("Código Hex del Color", Icons.color_lens_outlined),
                        onChanged: (val) {
                          if (RegExp(r'^#[0-9a-fA-F]{6}$').hasMatch(val)) {
                            setModalState(() {
                              colorSeleccionado = val;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                // BOTÓN DE RESETEAR
                TextButton.icon(
                  onPressed: () {
                    setModalState(() {
                      limpiarFormulario();
                    });
                  },
                  icon: const Icon(Icons.refresh, color: Colors.orangeAccent),
                  label: const Text(
                    "Limpiar", 
                    style: TextStyle(color: Colors.orangeAccent, fontFamily: 'Poppins')
                  ),
                ),
                const SizedBox(width: 10),
                // BOTÓN CANCELAR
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
                // BOTÓN GUARDAR / ACTUALIZAR
                ElevatedButton(
                  onPressed: guardarActividad,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: parseColor(colorSeleccionado),
                    foregroundColor: Colors.black,
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: Text(
                    actividadEditando == null ? "Crear" : "Guardar",
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // DECORACIÓN DE INPUTS PREMIUM
  InputDecoration _inputDecoration(String label, IconData icon, {String? helper}) {
    return InputDecoration(
      labelText: label,
      helperText: helper,
      helperStyle: const TextStyle(color: Colors.orangeAccent, fontSize: 11),
      labelStyle: const TextStyle(color: textoGris),
      prefixIcon: Icon(icon, color: parseColor(colorSeleccionado), size: 20),
      filled: true,
      fillColor: fondoInput,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: parseColor(colorSeleccionado), width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
    );
  }

  // ----------------------------------------------------
  // DETALLES INDIVIDUALES (FICHA DE ACTIVIDAD)
  // ----------------------------------------------------
  void abrirDetalleModal(TipoActividad t) {
    final colorAct = parseColor(t.colorHex);
    final iconAct = getIconData(t.iconoNombre);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: fondoTarjeta,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.white.withOpacity(0.08)),
          ),
          title: Row(
            children: [
              Icon(iconAct, color: colorAct),
              const SizedBox(width: 10),
              const Text(
                "Ficha de Actividad",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  color: textoClaro,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close, color: textoGris),
                onPressed: () => Navigator.of(context).pop(),
              )
            ],
          ),
          content: SizedBox(
            width: 450,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(color: Colors.white12),
                const SizedBox(height: 10),
                // NOMBRE
                Text(
                  t.nombreTipo,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: textoClaro,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: colorAct,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "Color Hex: ${t.colorHex}",
                      style: TextStyle(color: colorAct, fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // FACTOR MET CARD
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: fondoInput,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: colorAct.withOpacity(0.3)),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Factor Calórico (MET)",
                        style: TextStyle(color: textoGris, fontSize: 13, fontFamily: 'Poppins'),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        t.factorCaloricoMet.toStringAsFixed(2),
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: colorAct,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _obtenerDescripcionMET(t.factorCaloricoMet),
                        style: const TextStyle(
                          color: textoClaro,
                          fontSize: 13,
                          fontFamily: 'Poppins',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // AUDITORÍA
                const Divider(color: Colors.white12),
                const SizedBox(height: 8),
                Text(
                  "Creado el: ${DateFormat('dd/MM/yyyy HH:mm').format(t.fechaCreacion)}",
                  style: const TextStyle(color: textoGris, fontSize: 11),
                ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: fondoInput,
                foregroundColor: textoClaro,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Cerrar", style: TextStyle(fontFamily: 'Poppins')),
            ),
          ],
        );
      },
    );
  }

  String _obtenerDescripcionMET(double met) {
    if (met < 3.0) return "Intensidad Ligera\n(Bajo esfuerzo físico, ej. Estiramientos)";
    if (met < 6.0) return "Intensidad Moderada\n(Esfuerzo moderado, acelera el ritmo cardíaco)";
    if (met < 9.0) return "Intensidad Vigorosa\n(Esfuerzo alto, respiración fuerte)";
    return "Intensidad Muy Alta\n(Esfuerzo extremo, acondicionamiento deportivo avanzado)";
  }

  // ----------------------------------------------------
  // CONFIRMACIÓN DE ELIMINACIÓN (MODAL DANGER)
  // ----------------------------------------------------
  void confirmarEliminarModal(TipoActividad t) {
    final colorAct = parseColor(t.colorHex);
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
          title: const Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
              const SizedBox(width: 10),
              Text(
                "¿Eliminar Actividad?",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  color: textoClaro,
                ),
              ),
            ],
          ),
          content: RichText(
            text: TextSpan(
              style: const TextStyle(color: textoClaro, fontSize: 15, height: 1.4),
              children: [
                const TextSpan(text: "¿Está seguro de que desea eliminar permanentemente el tipo de actividad "),
                TextSpan(
                  text: t.nombreTipo,
                  style: TextStyle(fontWeight: FontWeight.bold, color: colorAct),
                ),
                const TextSpan(text: "? Esta acción no se puede deshacer y podría afectar el registro de actividades que lo utilicen."),
              ],
            ),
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
                Navigator.of(context).pop(); // Cerrar diálogo
                final provider = Provider.of<TipoActividadProvider>(context, listen: false);
                await provider.eliminar(t.idTipo);
                mostrarAlerta("Tipo de actividad eliminado del sistema.");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                "Eliminar", 
                style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold)
              ),
            ),
          ],
        );
      },
    );
  }

  // ----------------------------------------------------
  // CONSTRUCCIÓN DE LA PANTALLA PRINCIPAL
  // ----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TipoActividadProvider>(context);
    final isDesktop = MediaQuery.of(context).size.width >= 850;

    // Filtrar actividades por búsqueda (nombre)
    final actividadesFiltradas = provider.tiposActividad.where((t) {
      final query = filtroBusqueda.toLowerCase();
      return t.nombreTipo.toLowerCase().contains(query);
    }).toList();

    // Métricas
    final totalActividades = provider.tiposActividad.length;
    double metPromedio = 0.0;
    String actividadMaxima = "Ninguna";
    double maxMet = 0.0;

    if (totalActividades > 0) {
      metPromedio = provider.tiposActividad.map((t) => t.factorCaloricoMet).reduce((a, b) => a + b) / totalActividades;
      for (var t in provider.tiposActividad) {
        if (t.factorCaloricoMet > maxMet) {
          maxMet = t.factorCaloricoMet;
          actividadMaxima = "${t.nombreTipo} (${t.factorCaloricoMet.toStringAsFixed(1)})";
        }
      }
    }

    return Scaffold(
      backgroundColor: fondoOscuro,
      drawer: const AppNavigationDrawer(currentRoute: 'actividades'),
      appBar: AppBar(
        backgroundColor: fondoTarjeta,
        elevation: 0,
        title: const Text(
          "Catálogo de Actividades",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: textoClaro,
            letterSpacing: 0.8,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 15),
            child: ElevatedButton.icon(
              onPressed: () => abrirFormularioModal(),
              icon: const Icon(Icons.add, size: 20, color: Colors.black),
              label: const Text(
                "Añadir Actividad",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 13,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: lilaIntenso,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          )
        ],
      ),
      body: provider.cargando && provider.tiposActividad.isEmpty
          ? const Center(child: CircularProgressIndicator(color: lilaIntenso))
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ----------------------------------------------------
                  // SECCIÓN DE ESTADÍSTICAS / METRIC CARDS
                  // ----------------------------------------------------
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final screenWidth = MediaQuery.of(context).size.width;
                      if (screenWidth >= 600) {
                        return GridView.count(
                          crossAxisCount: 3,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 12,
                          childAspectRatio: screenWidth >= 850 ? 3.2 : 2.4,
                          children: [
                            _metricaCard(
                              "Total Actividades",
                              totalActividades.toString(),
                              Icons.category_outlined,
                              lilaIntenso,
                            ),
                            _metricaCard(
                              "Factor MET Promedio",
                              metPromedio.toStringAsFixed(2),
                              Icons.speed_outlined,
                              Colors.blueAccent,
                            ),
                            _metricaCard(
                              "Actividad Más Intensa",
                              actividadMaxima,
                              Icons.local_fire_department_outlined,
                              Colors.orangeAccent,
                            ),
                          ],
                        );
                      } else {
                        return SizedBox(
                          height: 90,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            children: [
                              SizedBox(
                                width: 220,
                                child: _metricaCard(
                                  "Total Actividades",
                                  totalActividades.toString(),
                                  Icons.category_outlined,
                                  lilaIntenso,
                                ),
                              ),
                              const SizedBox(width: 12),
                              SizedBox(
                                width: 220,
                                child: _metricaCard(
                                  "Factor MET Promedio",
                                  metPromedio.toStringAsFixed(2),
                                  Icons.speed_outlined,
                                  Colors.blueAccent,
                                ),
                              ),
                              const SizedBox(width: 12),
                              SizedBox(
                                width: 220,
                                child: _metricaCard(
                                  "Actividad Más Intensa",
                                  actividadMaxima,
                                  Icons.local_fire_department_outlined,
                                  Colors.orangeAccent,
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 20),

                  // ----------------------------------------------------
                  // FILTRADO / BUSCADOR EN VIVO
                  // ----------------------------------------------------
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: buscarController,
                          style: const TextStyle(color: textoClaro),
                          decoration: InputDecoration(
                            hintText: "Buscar actividad...",
                            hintStyle: const TextStyle(color: textoGris),
                            prefixIcon: const Icon(Icons.search, color: lilaIntenso),
                            suffixIcon: filtroBusqueda.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear, color: textoGris),
                                    onPressed: () {
                                      buscarController.clear();
                                    },
                                  )
                                : null,
                            filled: true,
                            fillColor: fondoTarjeta,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: lilaIntenso, width: 1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // ----------------------------------------------------
                  // TABLA DE RESULTADOS / VISTA DE LISTA
                  // ----------------------------------------------------
                  const Text(
                    "Catálogo registrado",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textoClaro,
                    ),
                  ),
                  const SizedBox(height: 10),

                  Expanded(
                    child: actividadesFiltradas.isEmpty
                        ? Center(
                            child: SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.directions_run, size: 60, color: Colors.white.withOpacity(0.1)),
                                  const SizedBox(height: 10),
                                  Text(
                                    filtroBusqueda.isEmpty
                                        ? "No hay actividades registradas aún"
                                        : "No se encontraron resultados para su búsqueda",
                                    style: const TextStyle(color: textoGris, fontSize: 16, fontFamily: 'Poppins'),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          )
                        : isDesktop
                            ? _tablaActividades(actividadesFiltradas)
                            : _listaActividadesCards(actividadesFiltradas),
                  ),
                ],
              ),
            ),
    );
  }

  // TARJETA DE ESTADÍSTICA INDIVIDUAL
  Widget _metricaCard(String etiqueta, String valor, IconData icono, Color colorAcento) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: fondoTarjeta,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: colorAcento.withOpacity(0.12),
            radius: 24,
            child: Icon(icono, color: colorAcento, size: 24),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  etiqueta,
                  style: const TextStyle(color: textoGris, fontSize: 12, fontFamily: 'Poppins'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  valor,
                  style: const TextStyle(
                    color: textoClaro,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // VISTA TABLA (DESKTOP / TABLET)
  Widget _tablaActividades(List<TipoActividad> list) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: fondoTarjeta,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        physics: const BouncingScrollPhysics(),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: DataTable(
            headingRowColor: MaterialStateProperty.all(fondoInput),
            dataRowHeight: 65,
            columnSpacing: 36,
            columns: const [
              DataColumn(label: Text("ID", style: TextStyle(color: lilaIntenso, fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Icono", style: TextStyle(color: textoClaro, fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Nombre Actividad", style: TextStyle(color: textoClaro, fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Factor MET", style: TextStyle(color: textoClaro, fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Código Color", style: TextStyle(color: textoClaro, fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Fecha Creación", style: TextStyle(color: textoClaro, fontWeight: FontWeight.bold))),
              DataColumn(label: Text("Acciones", style: TextStyle(color: lilaIntenso, fontWeight: FontWeight.bold))),
            ],
            rows: list.map((t) {
              final colorTheme = parseColor(t.colorHex);
              final iconTheme = getIconData(t.iconoNombre);
              final fechaStr = DateFormat('dd/MM/yyyy').format(t.fechaCreacion);
              return DataRow(
                cells: [
                  DataCell(Text("#${t.idTipo}", style: const TextStyle(color: textoGris))),
                  DataCell(
                    CircleAvatar(
                      backgroundColor: colorTheme.withOpacity(0.12),
                      radius: 18,
                      child: Icon(iconTheme, color: colorTheme, size: 18),
                    ),
                  ),
                  DataCell(
                    Text(
                      t.nombreTipo,
                      style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold),
                    ),
                  ),
                  DataCell(
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: colorTheme.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "${t.factorCaloricoMet.toStringAsFixed(2)} MET",
                        style: TextStyle(color: colorTheme, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  DataCell(
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(color: colorTheme, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 8),
                        Text(t.colorHex, style: const TextStyle(color: textoGris, fontFamily: 'monospace')),
                      ],
                    ),
                  ),
                  DataCell(Text(fechaStr, style: const TextStyle(color: textoGris))),
                  DataCell(
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // DETALLE
                        IconButton(
                          tooltip: "Ver Ficha",
                          icon: Icon(Icons.visibility_outlined, color: colorTheme),
                          onPressed: () => abrirDetalleModal(t),
                        ),
                        // EDITAR
                        IconButton(
                          tooltip: "Editar",
                          icon: const Icon(Icons.edit_outlined, color: Colors.amberAccent),
                          onPressed: () => abrirFormularioModal(actividad: t),
                        ),
                        // ELIMINAR
                        IconButton(
                          tooltip: "Eliminar",
                          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                          onPressed: () => confirmarEliminarModal(t),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  // VISTA DE MÓVIL (CARDS DE TIPO ACTIVIDAD)
  Widget _listaActividadesCards(List<TipoActividad> list) {
    return ListView.builder(
      itemCount: list.length,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        final t = list[index];
        final colorTheme = parseColor(t.colorHex);
        final iconTheme = getIconData(t.iconoNombre);
        final fechaStr = DateFormat('dd/MM/yyyy').format(t.fechaCreacion);

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: fondoTarjeta,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: colorTheme.withOpacity(0.12),
                        radius: 20,
                        child: Icon(iconTheme, color: colorTheme, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        t.nombreTipo,
                        style: const TextStyle(
                          color: textoClaro,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: colorTheme.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "${t.factorCaloricoMet.toStringAsFixed(2)} MET",
                      style: TextStyle(color: colorTheme, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 12),
              const Divider(color: Colors.white12),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(color: colorTheme, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Color: ${t.colorHex}",
                        style: const TextStyle(color: textoGris, fontSize: 13, fontFamily: 'Poppins'),
                      ),
                    ],
                  ),
                  _datoMini(Icons.calendar_today_outlined, fechaStr),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(color: Colors.white12),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // DETALLE
                  TextButton.icon(
                    onPressed: () => abrirDetalleModal(t),
                    icon: Icon(Icons.visibility_outlined, size: 16, color: colorTheme),
                    label: Text("Ficha", style: TextStyle(color: colorTheme, fontSize: 12, fontFamily: 'Poppins')),
                  ),
                  const SizedBox(width: 8),
                  // EDITAR
                  TextButton.icon(
                    onPressed: () => abrirFormularioModal(actividad: t),
                    icon: const Icon(Icons.edit_outlined, size: 16, color: Colors.amberAccent),
                    label: const Text("Editar", style: TextStyle(color: Colors.amberAccent, fontSize: 12, fontFamily: 'Poppins')),
                  ),
                  const SizedBox(width: 8),
                  // ELIMINAR
                  TextButton.icon(
                    onPressed: () => confirmarEliminarModal(t),
                    icon: const Icon(Icons.delete_outline, size: 16, color: Colors.redAccent),
                    label: const Text("Eliminar", style: TextStyle(color: Colors.redAccent, fontSize: 12, fontFamily: 'Poppins')),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  Widget _datoMini(IconData icon, String valor) {
    return Row(
      children: [
        Icon(icon, color: lilaIntenso, size: 16),
        const SizedBox(width: 5),
        Text(
          valor,
          style: const TextStyle(color: textoClaro, fontSize: 13, fontFamily: 'Poppins'),
        ),
      ],
    );
  }
}
