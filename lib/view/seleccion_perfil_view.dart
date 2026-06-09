import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../provider/usuario_provider.dart';
import '../model/model.dart';
import 'actividad_view.dart';

class SeleccionPerfilView extends StatefulWidget {
  const SeleccionPerfilView({super.key});

  @override
  State<SeleccionPerfilView> createState() => _SeleccionPerfilViewState();
}

class _SeleccionPerfilViewState extends State<SeleccionPerfilView> {
  static const Color lilaIntenso = Color(0xFF8B5CF6);
  static const Color violetaOscuro = Color(0xFF6D28D9);
  static const Color fondoOscuro = Color(0xFF0A0A0A);
  static const Color fondoTarjeta = Color(0xFF161616);
  static const Color fondoInput = Color(0xFF222222);
  static const Color textoClaro = Color(0xFFF5F5F5);
  static const Color textoGris = Color(0xFFA0A0A0);

  // Form controllers for new profile creation
  final nombreController = TextEditingController();
  final apellidoController = TextEditingController();
  final emailController = TextEditingController();
  final pesoController = TextEditingController();
  final alturaController = TextEditingController();

  DateTime? fechaNacimientoSeleccionada;
  String generoSeleccionado = 'M';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<UsuarioProvider>(context, listen: false).cargarUsuarios();
    });
  }

  @override
  void dispose() {
    nombreController.dispose();
    apellidoController.dispose();
    emailController.dispose();
    pesoController.dispose();
    alturaController.dispose();
    super.dispose();
  }

  void limpiarFormulario() {
    nombreController.clear();
    apellidoController.clear();
    emailController.clear();
    pesoController.clear();
    alturaController.clear();
    fechaNacimientoSeleccionada = null;
    generoSeleccionado = 'M';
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

  String? validarCampos() {
    final nombre = nombreController.text.trim();
    final apellido = apellidoController.text.trim();
    final email = emailController.text.trim();
    final pesoStr = pesoController.text.trim();
    final alturaStr = alturaController.text.trim();

    if (nombre.length < 2 || !RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$').hasMatch(nombre)) {
      return "El Nombre debe tener letras y mínimo 2 caracteres.";
    }
    if (apellido.length < 2 || !RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$').hasMatch(apellido)) {
      return "El Apellido debe tener letras y mínimo 2 caracteres.";
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      return "Formato de correo electrónico inválido.";
    }
    if (fechaNacimientoSeleccionada == null) {
      return "Por favor, seleccione su fecha de nacimiento.";
    }
    final edad = calcularEdad(fechaNacimientoSeleccionada!);
    if (edad < 10) {
      return "La edad mínima permitida es de 10 años (edad actual: $edad).";
    }
    final peso = double.tryParse(pesoStr);
    if (peso == null || peso < 20 || peso > 300) {
      return "El Peso debe ser un valor numérico entre 20 y 300 kg.";
    }
    final alturaStrNormalized = alturaStr.replaceAll(',', '.');
    final alturaMetros = double.tryParse(alturaStrNormalized);
    if (alturaMetros == null || alturaMetros < 0.50 || alturaMetros > 2.80) {
      return "La Altura debe ser un valor numérico entre 0,50 y 2,80 metros.";
    }
    return null;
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

  Future<void> registrarDeportista() async {
    final error = validarCampos();
    if (error != null) {
      mostrarAlerta(error, esError: true);
      return;
    }

    final provider = Provider.of<UsuarioProvider>(context, listen: false);
    try {
      final exito = await provider.insertar(
        nombre: nombreController.text.trim(),
        apellido: apellidoController.text.trim(),
        email: emailController.text.trim(),
        fechaNacimiento: fechaNacimientoSeleccionada!,
        pesoKg: double.parse(pesoController.text.trim()),
        alturaM: double.parse(alturaController.text.trim().replaceAll(',', '.')),
        genero: generoSeleccionado,
      );
      if (exito) {
        mostrarAlerta("¡Perfil creado con éxito!");
        Navigator.of(context).pop();
        limpiarFormulario();
      }
    } catch (e) {
      mostrarAlerta(e.toString().replaceAll("Exception:", "").trim(), esError: true);
    }
  }

  void abrirFormularioModal() {
    limpiarFormulario();
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            Future<void> seleccionarFecha() async {
              final fecha = await showDatePicker(
                context: context,
                initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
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
                "Crear Perfil Deportivo",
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
                      TextField(
                        controller: emailController,
                        style: const TextStyle(color: textoClaro),
                        keyboardType: TextInputType.emailAddress,
                        decoration: _inputDecoration("Correo Electrónico", Icons.email_outlined),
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
                  onPressed: registrarDeportista,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: lilaIntenso,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text("Crear Perfil", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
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
    final provider = Provider.of<UsuarioProvider>(context);

    return Scaffold(
      backgroundColor: fondoOscuro,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo/Brand Icon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [lilaIntenso, violetaOscuro],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: lilaIntenso.withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.fitness_center_rounded,
                  color: Colors.black,
                  size: 64,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                "Velox App",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                  fontSize: 36,
                  color: textoClaro,
                  letterSpacing: 1.5,
                ),
              ),
              const Text(
                "Control de Rendimiento Deportivo",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  color: textoGris,
                ),
              ),
              const SizedBox(height: 50),
              
              if (provider.cargando)
                const CircularProgressIndicator(color: lilaIntenso)
              else if (provider.usuarios.isEmpty)
                _buildNoProfilesView()
              else
                _buildProfileSelectionGrid(provider.usuarios),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNoProfilesView() {
    return Container(
      width: 480,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: fondoTarjeta,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.people_outline_rounded,
            size: 48,
            color: lilaIntenso,
          ),
          const SizedBox(height: 16),
          const Text(
            "No hay perfiles registrados",
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: textoClaro,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Crea tu perfil deportivo para empezar a registrar tus entrenamientos, simular rutas GPS y analizar tus estadísticas.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: textoGris,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: abrirFormularioModal,
            icon: const Icon(Icons.add, color: Colors.black),
            label: const Text(
              "Crear mi Perfil Deportivo",
              style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, color: Colors.black),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: lilaIntenso,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSelectionGrid(List<Usuario> usuarios) {
    return Column(
      children: [
        const Text(
          "¿Quién está entrenando hoy?",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: textoClaro,
          ),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 24,
          runSpacing: 24,
          alignment: WrapAlignment.center,
          children: [
            ...usuarios.map((u) => _buildProfileCard(u)),
            
            // Add Profile Button Card
            InkWell(
              onTap: abrirFormularioModal,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 140,
                height: 170,
                decoration: BoxDecoration(
                  color: fondoTarjeta.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.04)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: fondoInput,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withOpacity(0.08)),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: lilaIntenso,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      "Nuevo Perfil",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: textoGris,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileCard(Usuario u) {
    final String inicial = u.nombre.isNotEmpty ? u.nombre[0].toUpperCase() : '?';
    
    // Choose gradient based on genre
    final List<Color> avatarGradient = u.genero == 'F' 
        ? [const Color(0xFFEC4899), const Color(0xFF8B5CF6)]
        : u.genero == 'M'
            ? [const Color(0xFF3B82F6), const Color(0xFF8B5CF6)]
            : [const Color(0xFF10B981), const Color(0xFF8B5CF6)];

    return InkWell(
      onTap: () {
        final provider = Provider.of<UsuarioProvider>(context, listen: false);
        provider.seleccionarUsuario(u);
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const ActividadView()),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 140,
        height: 170,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: fondoTarjeta,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 70,
              height: 70,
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
                    blurRadius: 12,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  inicial,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              u.nombre,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: textoClaro,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              "${u.pesoKg} kg | ${u.genero}",
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                color: textoGris,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
