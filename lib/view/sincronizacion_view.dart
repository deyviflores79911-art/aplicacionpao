import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../provider/usuario_provider.dart';
import '../provider/sincronizacion_provider.dart';
import '../database/database.dart';
import 'widgets/app_navigation_drawer.dart';

class SincronizacionView extends StatefulWidget {
  const SincronizacionView({super.key});

  @override
  State<SincronizacionView> createState() => _SincronizacionViewState();
}

class _SincronizacionViewState extends State<SincronizacionView> {
  static const Color lilaIntenso = Color(0xFF8B5CF6);
  static const Color fondoOscuro = Color(0xFF0A0A0A);
  static const Color fondoTarjeta = Color(0xFF161616);
  static const Color fondoInput = Color(0xFF222222);
  static const Color textoClaro = Color(0xFFF5F5F5);
  static const Color textoGris = Color(0xFFA0A0A0);

  int? usuarioSeleccionadoId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final uProv = Provider.of<UsuarioProvider>(context, listen: false);
      final syncProv = Provider.of<SincronizacionProvider>(context, listen: false);
      
      final activeUser = uProv.usuarioActual;
      if (activeUser != null) {
        setState(() {
          usuarioSeleccionadoId = activeUser.idUsuario;
        });
        syncProv.cargarLogsPendientes(activeUser.idUsuario);
      } else {
        uProv.cargarUsuarios().then((_) {
          if (uProv.usuarios.isNotEmpty) {
            setState(() {
              usuarioSeleccionadoId = uProv.usuarios.first.idUsuario;
            });
            syncProv.cargarLogsPendientes(usuarioSeleccionadoId!);
          }
        });
      }
    });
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

  Future<void> sincronizar() async {
    if (usuarioSeleccionadoId == null) return;
    final provider = Provider.of<SincronizacionProvider>(context, listen: false);
    
    if (provider.logsPendientes.isEmpty) {
      mostrarAlerta("No hay registros pendientes para sincronizar con la nube.");
      return;
    }

    try {
      await provider.sincronizarConNube(usuarioSeleccionadoId!);
      mostrarAlerta("¡Sincronización en la nube completada! Todos los cambios respaldados.");
    } catch (e) {
      mostrarAlerta("Error en la sincronización remota: $e", esError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UsuarioProvider>(context);
    final syncProvider = Provider.of<SincronizacionProvider>(context);

    return Scaffold(
      backgroundColor: fondoOscuro,
      drawer: const AppNavigationDrawer(currentRoute: 'sincronizacion'),
      appBar: AppBar(
        backgroundColor: fondoTarjeta,
        title: const Text("Bitácora de Sincronización", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold, fontSize: 20, color: textoClaro)),
        actions: [
          if (usuarioSeleccionadoId != null && syncProvider.logsPendientes.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(right: 15),
              child: ElevatedButton.icon(
                onPressed: syncProvider.cargando ? null : sincronizar,
                icon: const Icon(Icons.cloud_upload_outlined, color: Colors.black, size: 18),
                label: const Text("Respaldar Cambios", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: lilaIntenso,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            )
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
                  const Icon(Icons.person, color: lilaIntenso),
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
                              syncProvider.cargarLogsPendientes(val);
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // PANELES DE ESTADO / PROGRESO
          if (syncProvider.cargando)
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(color: lilaIntenso.withOpacity(0.08), borderRadius: BorderRadius.circular(12), border: Border.all(color: lilaIntenso.withOpacity(0.3))),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: lilaIntenso)),
                          SizedBox(width: 12),
                          Text("Sincronizando cola local con servidor...", style: TextStyle(color: textoClaro, fontWeight: FontWeight.bold, fontSize: 13)),
                        ],
                      ),
                      Text("${(syncProvider.progresoSincronizacion * 100).toInt()}%", style: const TextStyle(color: lilaIntenso, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: syncProvider.progresoSincronizacion,
                    backgroundColor: Colors.white10,
                    color: lilaIntenso,
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(3),
                  )
                ],
              ),
            ),

          // MUESTRA CONSOLA
          Expanded(
            child: syncProvider.cargando && syncProvider.progresoSincronizacion == 0.0
                ? const Center(child: CircularProgressIndicator(color: lilaIntenso))
                : usuarioSeleccionadoId == null
                    ? const Center(child: Text("Seleccione o registre deportistas para verificar su bitácora.", style: TextStyle(color: textoGris)))
                    : syncProvider.logsPendientes.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.cloud_done_outlined, size: 64, color: Colors.greenAccent.withOpacity(0.6)),
                                const SizedBox(height: 12),
                                const Text("Todo sincronizado en la nube.", style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 16)),
                                const SizedBox(height: 6),
                                const Text("No hay cambios pendientes de respaldo.", style: TextStyle(color: textoGris, fontSize: 13)),
                                const SizedBox(height: 15),
                                ElevatedButton(
                                  onPressed: () {
                                    if (usuarioSeleccionadoId != null) {
                                      syncProvider.registrarOperacionManual(usuarioSeleccionadoId!, 'actividad', 'update');
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(backgroundColor: fondoTarjeta, foregroundColor: textoClaro),
                                  child: const Text("Simular cambio / Añadir log manual"),
                                )
                              ],
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(16),
                            physics: const BouncingScrollPhysics(),
                            itemCount: syncProvider.logsPendientes.length,
                            itemBuilder: (context, index) {
                              final log = syncProvider.logsPendientes[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: fondoTarjeta,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.white.withOpacity(0.04)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            _badgeOperacion(log.operacion),
                                            const SizedBox(width: 8),
                                            Text(
                                              log.entidad.toUpperCase(),
                                              style: const TextStyle(color: textoClaro, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 0.5),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          "ID Local: ${log.idEntidadLocal} • Creado: ${DateFormat('HH:mm:ss').format(log.fechaCreacion)}",
                                          style: const TextStyle(color: textoGris, fontSize: 11),
                                        )
                                      ],
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(color: Colors.orangeAccent.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                                      child: const Text("Pendiente", style: TextStyle(color: Colors.orangeAccent, fontSize: 9, fontWeight: FontWeight.bold)),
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

  Widget _badgeOperacion(String operacion) {
    Color color;
    String label;
    switch (operacion) {
      case 'insert':
        color = Colors.greenAccent;
        label = "INSERTAR";
        break;
      case 'delete':
        color = Colors.redAccent;
        label = "ELIMINAR";
        break;
      default:
        color = Colors.blueAccent;
        label = "ACTUALIZAR";
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(4)),
      child: Text(label, style: TextStyle(color: color, fontSize: 8, fontWeight: FontWeight.bold)),
    );
  }
}
