import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'provider/usuario_provider.dart';
import 'provider/tipo_actividad_provider.dart';
import 'provider/actividad_provider.dart';
import 'provider/sesion_provider.dart';
import 'provider/analisis_provider.dart';
import 'provider/sincronizacion_provider.dart';
import 'view/seleccion_perfil_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es', null);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UsuarioProvider()..cargarUsuarios()),
        ChangeNotifierProvider(create: (_) => TipoActividadProvider()..cargarTiposActividad()),
        ChangeNotifierProvider(create: (_) => ActividadProvider()..cargarActividades()),
        ChangeNotifierProvider(create: (_) => SesionProvider()),
        ChangeNotifierProvider(create: (_) => AnalisisProvider()),
        ChangeNotifierProvider(create: (_) => SincronizacionProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Velox',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        colorScheme: const ColorScheme.dark(
          primary: const Color(0xFF8B5CF6),
          secondary: const Color(0xFFA855F7),
          surface: const Color(0xFF161616),
          background: const Color(0xFF0A0A0A),
        ),
      ),
      home: const SeleccionPerfilView(),
    );
  }
}
