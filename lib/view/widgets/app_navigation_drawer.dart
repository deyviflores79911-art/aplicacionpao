import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/usuario_provider.dart';
import '../usuario_view.dart';
import '../tipo_actividad_view.dart';
import '../actividad_view.dart';
import '../sesion_view.dart';
import '../analisis_view.dart';
import '../sincronizacion_view.dart';
import '../seleccion_perfil_view.dart';

class AppNavigationDrawer extends StatelessWidget {
  final String currentRoute;

  const AppNavigationDrawer({
    super.key,
    required this.currentRoute,
  });

  static const Color lilaIntenso = Color(0xFF8B5CF6);
  static const Color fondoTarjeta = Color(0xFF161616);
  static const Color fondoInput = Color(0xFF222222);
  static const Color textoClaro = Color(0xFFF5F5F5);
  static const Color textoGris = Color(0xFFA0A0A0);

  int calcularEdad(DateTime fechaNacimiento) {
    final fechaActual = DateTime.now();
    int edad = fechaActual.year - fechaNacimiento.year;
    if (fechaActual.month < fechaNacimiento.month ||
        (fechaActual.month == fechaNacimiento.month && fechaActual.day < fechaNacimiento.day)) {
      edad--;
    }
    return edad;
  }

  @override
  Widget build(BuildContext context) {
    final usuarioProvider = Provider.of<UsuarioProvider>(context);
    final u = usuarioProvider.usuarioActual;

    final String inicial = u != null && u.nombre.isNotEmpty ? u.nombre[0].toUpperCase() : '?';
    final List<Color> avatarGradient = u != null && u.genero == 'F'
        ? [const Color(0xFFEC4899), const Color(0xFF8B5CF6)]
        : u != null && u.genero == 'M'
            ? [const Color(0xFF3B82F6), const Color(0xFF8B5CF6)]
            : [const Color(0xFF10B981), const Color(0xFF8B5CF6)];

    return Drawer(
      backgroundColor: fondoTarjeta,
      child: Column(
        children: [
          // CABECERA DEL MENÚ CON PERFIL ACTIVO
          DrawerHeader(
            decoration: BoxDecoration(
              color: fondoTarjeta,
              border: Border(
                bottom: BorderSide(
                  color: Colors.white.withOpacity(0.06),
                  width: 1,
                ),
              ),
            ),
            child: u == null
                ? Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: lilaIntenso.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.fitness_center,
                          color: lilaIntenso,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Velox",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                              color: textoClaro,
                              letterSpacing: 0.8,
                            ),
                          ),
                          Text(
                            "Rendimiento Deportivo",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              color: textoGris,
                            ),
                          ),
                        ],
                      ),
                    ],
                  )
                : Row(
                    children: [
                      Container(
                        width: 55,
                        height: 55,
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
                              blurRadius: 10,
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
                              fontSize: 22,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${u.nombre} ${u.apellido}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: textoClaro,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "${u.pesoKg} kg | ${calcularEdad(u.fechaNacimiento)} años",
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12,
                                color: textoGris,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),

          const SizedBox(height: 15),

          // MENÚ DE NAVEGACIÓN
          _drawerItem(
            context: context,
            icon: Icons.person_outline,
            title: "Mi Perfil",
            subtitle: "Mi ficha corporal e IMC",
            isSelected: currentRoute == 'deportistas',
            onTap: () {
              if (currentRoute == 'deportistas') {
                Navigator.of(context).pop();
              } else {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const UsuarioView()),
                );
              }
            },
          ),

          const SizedBox(height: 8),

          _drawerItem(
            context: context,
            icon: Icons.map_outlined,
            title: "Mi Monitoreo",
            subtitle: "Mis sesiones y desniveles",
            isSelected: currentRoute == 'monitoreo',
            onTap: () {
              if (currentRoute == 'monitoreo') {
                Navigator.of(context).pop();
              } else {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const ActividadView()),
                );
              }
            },
          ),

          const SizedBox(height: 8),

          _drawerItem(
            context: context,
            icon: Icons.assignment_outlined,
            title: "Mis Planes",
            subtitle: "Planificación de sesiones",
            isSelected: currentRoute == 'entrenamientos',
            onTap: () {
              if (currentRoute == 'entrenamientos') {
                Navigator.of(context).pop();
              } else {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const SesionView()),
                );
              }
            },
          ),

          const SizedBox(height: 8),

          _drawerItem(
            context: context,
            icon: Icons.analytics_outlined,
            title: "Mi Rendimiento",
            subtitle: "Estadísticas y análisis",
            isSelected: currentRoute == 'analisis',
            onTap: () {
              if (currentRoute == 'analisis') {
                Navigator.of(context).pop();
              } else {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const AnalisisView()),
                );
              }
            },
          ),

          const SizedBox(height: 8),

          _drawerItem(
            context: context,
            icon: Icons.directions_run_outlined,
            title: "Tipos de Actividad",
            subtitle: "Catálogo y factor MET",
            isSelected: currentRoute == 'actividades',
            onTap: () {
              if (currentRoute == 'actividades') {
                Navigator.of(context).pop();
              } else {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const TipoActividadView()),
                );
              }
            },
          ),

          const SizedBox(height: 8),

          _drawerItem(
            context: context,
            icon: Icons.cloud_sync_outlined,
            title: "Sincronización",
            subtitle: "Respaldo y bitácora",
            isSelected: currentRoute == 'sincronizacion',
            onTap: () {
              if (currentRoute == 'sincronizacion') {
                Navigator.of(context).pop();
              } else {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const SincronizacionView()),
                );
              }
            },
          ),

          const Spacer(),

          // CAMBIAR DE PERFIL / CERRAR SESIÓN
          if (u != null) ...[
            _drawerItem(
              context: context,
              icon: Icons.logout_rounded,
              title: "Cambiar Deportista",
              subtitle: "Cerrar sesión actual",
              isSelected: false,
              onTap: () {
                usuarioProvider.seleccionarUsuario(null);
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const SeleccionPerfilView()),
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: 8),
          ],

          // PIE DE PÁGINA
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Divider(color: Colors.white.withOpacity(0.06)),
                const SizedBox(height: 10),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shield_outlined, color: textoGris, size: 14),
                    SizedBox(width: 6),
                    Text(
                      "Velox App v1.0",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: textoGris,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: isSelected ? lilaIntenso.withOpacity(0.08) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? lilaIntenso.withOpacity(0.2) : Colors.transparent,
          width: 1,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        leading: Icon(
          icon,
          color: isSelected ? lilaIntenso : (title == "Cambiar Deportista" ? Colors.redAccent.withOpacity(0.8) : textoGris),
          size: 24,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontFamily: 'Poppins',
            color: isSelected ? textoClaro : (title == "Cambiar Deportista" ? Colors.redAccent : textoClaro.withOpacity(0.9)),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 15,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontFamily: 'Poppins',
            color: isSelected ? lilaIntenso.withOpacity(0.7) : (title == "Cambiar Deportista" ? Colors.redAccent.withOpacity(0.5) : textoGris),
            fontSize: 11,
          ),
        ),
        trailing: isSelected
            ? const Icon(
                Icons.chevron_right,
                color: lilaIntenso,
                size: 20,
              )
            : null,
      ),
    );
  }
}
