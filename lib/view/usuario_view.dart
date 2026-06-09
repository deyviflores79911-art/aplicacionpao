import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' show Value;

import '../provider/usuario_provider.dart';
import '../model/model.dart';
import 'widgets/app_navigation_drawer.dart';
import 'seleccion_perfil_view.dart';

class UsuarioView extends StatefulWidget {
  const UsuarioView({super.key});

  @override
  State<UsuarioView> createState() => _UsuarioViewState();
}

class _UsuarioViewState extends State<UsuarioView> {
  static const Color lilaIntenso = Color(0xFF8B5CF6);
  static const Color fondoOscuro = Color(0xFF0A0A0A);
  static const Color fondoTarjeta = Color(0xFF161616);
  static const Color fondoInput = Color(0xFF222222);
  static const Color textoClaro = Color(0xFFF5F5F5);
  static const Color textoGris = Color(0xFFA0A0A0);

  // Form controllers
  final nombreController = TextEditingController();
  final apellidoController = TextEditingController();
  final pesoController = TextEditingController();
  final alturaController = TextEditingController();

  DateTime? fechaNacimientoSeleccionada;
  String generoSeleccionado = 'M';

  @override
  void dispose() {
    nombreController.dispose();
    apellidoController.dispose();
    pesoController.dispose();
    alturaController.dispose();
    super.dispose();
  }

  int calcularEdad(DateTime fechaNacimiento) {
    final fechaActual = DateTime.now();
    int edad = fechaActual.year - fechaNacimiento.year;
    if (fechaActual.month < fechaNacimiento.month ||
        (fechaActual.month == fechaNacimiento.month && fechaActual.day < fechaNacimiento.day)) {
      edad--;
    }
    return edad;
  }

  double calcularIMC(double peso, double alturaM) {
    if (alturaM <= 0) return 0.0;
    return peso / (alturaM * alturaM);
  }

  String clasificarIMC(double imc) {
    if (imc < 18.5) return "Bajo Peso";
    if (imc < 25.0) return "Normal (Saludable)";
    if (imc < 30.0) return "Sobrepeso";
    return "Obesidad";
  }

  Color colorIMC(double imc) {
    if (imc < 18.5) return Colors.blueAccent;
    if (imc < 25.0) return Colors.greenAccent;
    if (imc < 30.0) return Colors.orangeAccent;
    return Colors.redAccent;
  }

  void cargarDatosParaEditar(Usuario u) {
    nombreController.text = u.nombre;
    apellidoController.text = u.apellido;
    pesoController.text = u.pesoKg.toString();
    alturaController.text = u.alturaM.toStringAsFixed(2).replaceAll('.', ',');
    fechaNacimientoSeleccionada = u.fechaNacimiento;
    generoSeleccionado = u.genero;
  }

  void mostrarAlerta(String mensaje, {bool esError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje, style: const TextStyle(color: Colors.white, fontFamily: 'Poppins')),
        backgroundColor: esError ? Colors.redAccent : lilaIntenso,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Future<void> guardarPerfil(Usuario actual) async {
    final nombre = nombreController.text.trim();
    final apellido = apellidoController.text.trim();
    final pesoStr = pesoController.text.trim();
    final alturaStr = alturaController.text.trim();

    if (nombre.length < 2) {
      mostrarAlerta("El Nombre debe tener al menos 2 caracteres.", esError: true);
      return;
    }
    if (apellido.length < 2) {
      mostrarAlerta("El Apellido debe tener al menos 2 caracteres.", esError: true);
      return;
    }
    final peso = double.tryParse(pesoStr);
    if (peso == null || peso < 20 || peso > 300) {
      mostrarAlerta("El Peso debe estar entre 20 y 300 kg.", esError: true);
      return;
    }
    final altura = double.tryParse(alturaStr.replaceAll(',', '.'));
    if (altura == null || altura < 0.50 || altura > 2.80) {
      mostrarAlerta("La Altura debe estar entre 0.50 y 2.80 metros.", esError: true);
      return;
    }
    if (fechaNacimientoSeleccionada == null) {
      mostrarAlerta("Por favor, seleccione su fecha de nacimiento.", esError: true);
      return;
    }

    final provider = Provider.of<UsuarioProvider>(context, listen: false);

    try {
      final usuarioActualizado = actual.copyWith(
        nombre: nombre,
        apellido: apellido,
        pesoKg: peso,
        alturaM: altura,
        fechaNacimiento: fechaNacimientoSeleccionada!,
        genero: generoSeleccionado,
        ultimoAcceso: Value(DateTime.now()),
      );

      final exito = await provider.actualizar(usuarioActualizado);
      if (exito) {
        provider.seleccionarUsuario(usuarioActualizado);
        mostrarAlerta("¡Perfil actualizado con éxito!");
        Navigator.of(context).pop();
      }
    } catch (e) {
      mostrarAlerta(e.toString().replaceAll("Exception:", "").trim(), esError: true);
    }
  }

  void abrirEditarModal(Usuario u) {
    cargarDatosParaEditar(u);
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Future<void> seleccionarFecha() async {
              final fecha = await showDatePicker(
                context: context,
                initialDate: fechaNacimientoSeleccionada ?? DateTime.now().subtract(const Duration(days: 365 * 18)),
                firstDate: DateTime(1920),
                lastDate: DateTime.now(),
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
                setModalState(() {
                  fechaNacimientoSeleccionada = fecha;
                });
              }
            }

            return AlertDialog(
              backgroundColor: fondoTarjeta,
              surfaceTintColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.white.withOpacity(0.08)),
              ),
              title: const Text(
                "Editar Mi Perfil",
                style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: textoClaro),
              ),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: 400,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: nombreController,
                        style: const TextStyle(color: textoClaro),
                        decoration: _inputDecoration("Nombre", Icons.person_outline),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: apellidoController,
                        style: const TextStyle(color: textoClaro),
                        decoration: _inputDecoration("Apellido", Icons.person_outline),
                      ),
                      const SizedBox(height: 12),
                      InkWell(
                        onTap: seleccionarFecha,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                          decoration: BoxDecoration(
                            color: fondoInput,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withOpacity(0.08)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month_outlined, color: lilaIntenso, size: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  fechaNacimientoSeleccionada == null
                                      ? "Fecha de Nacimiento"
                                      : DateFormat('dd/MM/yyyy').format(fechaNacimientoSeleccionada!),
                                  style: TextStyle(
                                    color: fechaNacimientoSeleccionada == null ? textoGris : textoClaro,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: pesoController,
                              style: const TextStyle(color: textoClaro),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: _inputDecoration("Peso (kg)", Icons.monitor_weight_outlined),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              controller: alturaController,
                              style: const TextStyle(color: textoClaro),
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: _inputDecoration("Altura (m)", Icons.height_outlined, helper: "Ej: 1,72"),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: fondoInput,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withOpacity(0.08)),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: generoSeleccionado,
                            dropdownColor: fondoTarjeta,
                            style: const TextStyle(color: textoClaro, fontSize: 16),
                            icon: const Icon(Icons.arrow_drop_down, color: lilaIntenso),
                            isExpanded: true,
                            items: const [
                              DropdownMenuItem(value: 'M', child: Text("Masculino")),
                              DropdownMenuItem(value: 'F', child: Text("Femenino")),
                              DropdownMenuItem(value: 'O', child: Text("Otro")),
                            ],
                            onChanged: (val) {
                              if (val != null) {
                                setModalState(() {
                                  generoSeleccionado = val;
                                });
                              }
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
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white.withOpacity(0.12)),
                    foregroundColor: textoClaro,
                  ),
                  child: const Text("Cancelar", style: TextStyle(fontFamily: 'Poppins')),
                ),
                ElevatedButton(
                  onPressed: () => guardarPerfil(u),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: lilaIntenso,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text("Guardar Cambios", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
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
      labelStyle: const TextStyle(color: textoGris),
      prefixIcon: Icon(icon, color: lilaIntenso, size: 20),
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
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
    );
  }

  @override
  Widget build(BuildContext context) {
    final usuarioProvider = Provider.of<UsuarioProvider>(context);
    final u = usuarioProvider.usuarioActual;

    // Redirect to profile selection if no active user session
    if (u == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const SeleccionPerfilView()),
        );
      });
      return const Scaffold(
        backgroundColor: fondoOscuro,
        body: Center(child: CircularProgressIndicator(color: lilaIntenso)),
      );
    }

    final edad = calcularEdad(u.fechaNacimiento);
    final imc = calcularIMC(u.pesoKg, u.alturaM);
    final clasificacionImc = clasificarIMC(imc);
    final colorClasif = colorIMC(imc);

    final List<Color> avatarGradient = u.genero == 'F'
        ? [const Color(0xFFEC4899), const Color(0xFF8B5CF6)]
        : u.genero == 'M'
            ? [const Color(0xFF3B82F6), const Color(0xFF8B5CF6)]
            : [const Color(0xFF10B981), const Color(0xFF8B5CF6)];

    return Scaffold(
      backgroundColor: fondoOscuro,
      drawer: const AppNavigationDrawer(currentRoute: 'deportistas'),
      appBar: AppBar(
        backgroundColor: fondoTarjeta,
        elevation: 0,
        title: const Text(
          "Mi Perfil Deportivo",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: textoClaro,
            letterSpacing: 0.8,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              children: [
                // PROFILE MAIN CARD
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: fondoTarjeta,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white.withOpacity(0.06)),
                  ),
                  child: Column(
                    children: [
                      // Avatar and Name Row
                      Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: avatarGradient,
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: avatarGradient.first.withOpacity(0.3),
                                  blurRadius: 15,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                u.nombre.isNotEmpty ? u.nombre[0].toUpperCase() : '?',
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 36,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${u.nombre} ${u.apellido}",
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                    color: textoClaro,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  u.email,
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 14,
                                    color: lilaIntenso,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  "Deportista desde: ${DateFormat('dd/MM/yyyy').format(u.fechaRegistro)}",
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11,
                                    color: textoGris,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      const Divider(color: Colors.white10),
                      const SizedBox(height: 20),

                      // BIOMETRICS GRID
                      GridView.count(
                        crossAxisCount: 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 2.5,
                        children: [
                          _buildBiometricTile("Peso Corporal", "${u.pesoKg} kg", Icons.monitor_weight_outlined),
                          _buildBiometricTile("Estatura / Altura", "${u.alturaM.toStringAsFixed(2).replaceAll('.', ',')} m", Icons.height_outlined),
                          _buildBiometricTile("Edad actual", "$edad años", Icons.cake_outlined),
                          _buildBiometricTile("Género", u.genero == 'M' ? "Masculino" : (u.genero == 'F' ? "Femenino" : "Otro"), 
                            u.genero == 'M' ? Icons.male : (u.genero == 'F' ? Icons.female : Icons.transgender)),
                        ],
                      ),
                      
                      const SizedBox(height: 30),
                      ElevatedButton.icon(
                        onPressed: () => abrirEditarModal(u),
                        icon: const Icon(Icons.edit_outlined, color: Colors.black, size: 20),
                        label: const Text("Editar Mis Datos Biométricos", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: Colors.black)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: lilaIntenso,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),

                // IMC DOCK
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: fondoTarjeta,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: colorClasif.withOpacity(0.2)),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "Composición Corporal e IMC",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: textoClaro,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "El Índice de Masa Corporal estima si tu relación peso/estatura es saludable.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          color: textoGris,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Column(
                            children: [
                              Text(
                                imc.toStringAsFixed(1),
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: colorClasif,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                decoration: BoxDecoration(
                                  color: colorClasif.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  clasificacionImc,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: colorClasif,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      const Divider(color: Colors.white10),
                      const SizedBox(height: 15),
                      _buildImcScale(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBiometricTile(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: fondoInput,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: lilaIntenso.withOpacity(0.08),
            radius: 20,
            child: Icon(icon, color: lilaIntenso, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(label, style: const TextStyle(color: textoGris, fontSize: 11, fontFamily: 'Poppins')),
                Text(
                  value,
                  style: const TextStyle(
                    color: textoClaro,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImcScale() {
    return Column(
      children: [
        Row(
          children: [
            _buildScaleBarSegment("Bajo", Colors.blueAccent, true),
            _buildScaleBarSegment("Normal", Colors.greenAccent, false),
            _buildScaleBarSegment("Sobrepeso", Colors.orangeAccent, false),
            _buildScaleBarSegment("Obeso", Colors.redAccent, false),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text("< 18.5", style: TextStyle(color: textoGris, fontSize: 10)),
            Text("18.5 - 24.9", style: TextStyle(color: textoGris, fontSize: 10)),
            Text("25.0 - 29.9", style: TextStyle(color: textoGris, fontSize: 10)),
            Text(">= 30.0", style: TextStyle(color: textoGris, fontSize: 10)),
          ],
        )
      ],
    );
  }

  Widget _buildScaleBarSegment(String label, Color color, bool isFirst) {
    return Expanded(
      child: Container(
        height: 6,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }
}
