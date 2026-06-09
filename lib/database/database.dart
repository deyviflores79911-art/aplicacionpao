import 'package:drift/drift.dart';

import 'database_stub.dart'
    if (dart.library.io) 'database_io.dart'
    if (dart.library.js_interop) 'database_web.dart';

part 'database.g.dart';

// =======================================
// TABLA 1: USUARIO
// =======================================
class Usuarios extends Table {
  IntColumn get idUsuario => integer().autoIncrement()();
  TextColumn get nombre => text().withLength(min: 2, max: 50)();
  TextColumn get apellido => text().withLength(min: 2, max: 50)();
  TextColumn get email => text().unique()();
  DateTimeColumn get fechaNacimiento => dateTime()();
  RealColumn get pesoKg => real()();
  RealColumn get alturaM => real()();
  TextColumn get genero => text()(); // 'M', 'F', 'O'
  DateTimeColumn get fechaRegistro => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get ultimoAcceso => dateTime().nullable()();
}

// =======================================
// TABLA 2: TIPO ACTIVIDAD (CATÁLOGO)
// =======================================
@DataClassName("TipoActividad")
class TipoActividades extends Table {
  IntColumn get idTipo => integer().autoIncrement()();
  TextColumn get nombreTipo => text().withLength(min: 1, max: 20).unique()();
  RealColumn get factorCaloricoMet => real()();
  TextColumn get colorHex => text().withLength(min: 7, max: 7).withDefault(const Constant('#8B5CF6'))();
  TextColumn get iconoNombre => text().withLength(min: 1, max: 30).withDefault(const Constant('directions_run'))();
  DateTimeColumn get fechaCreacion => dateTime().withDefault(currentDateAndTime)();
}

// =======================================
// TABLA 3: ACTIVIDAD
// =======================================
@DataClassName("Actividad")
class Actividades extends Table {
  IntColumn get idActividad => integer().autoIncrement()();
  IntColumn get idUsuario => integer().references(Usuarios, #idUsuario, onDelete: KeyAction.cascade)();
  IntColumn get idTipo => integer().references(TipoActividades, #idTipo)();
  DateTimeColumn get fechaHoraInicio => dateTime()();
  DateTimeColumn get fechaHoraFin => dateTime()();
  IntColumn get distanciaMetros => integer()();
  IntColumn get duracionSegundos => integer()();
  RealColumn get velocidadPromedioMs => real().nullable()();
  IntColumn get ritmoPromedioSegKm => integer().nullable()();
  IntColumn get desnivelPositivoMetros => integer().withDefault(const Constant(0))();
  IntColumn get desnivelNegativoMetros => integer().withDefault(const Constant(0))();
  IntColumn get caloriasEstimadas => integer().nullable()();
  TextColumn get estado => text().withDefault(const Constant('completada'))(); // 'completada', 'cancelada', 'pausada'
  TextColumn get nota => text().nullable()();
  DateTimeColumn get fechaCreacion => dateTime().withDefault(currentDateAndTime)();
}

// =======================================
// TABLA 4: PUNTO RUTA
// =======================================
@DataClassName("PuntoRuta")
class PuntoRutas extends Table {
  IntColumn get idPunto => integer().autoIncrement()();
  IntColumn get idActividad => integer().references(Actividades, #idActividad, onDelete: KeyAction.cascade)();
  RealColumn get latitud => real()();
  RealColumn get longitud => real()();
  RealColumn get altitudMetros => real().nullable()();
  IntColumn get timestampRelativoSeg => integer()();
  RealColumn get velocidadInstantaneaMs => real().nullable()();
  IntColumn get distanciaDesdeInicioMetros => integer().nullable()();
  IntColumn get frecuenciaCardiaca => integer().nullable()();
}

// =======================================
// TABLA 5: ANALISIS RENDIMIENTO
// =======================================
@DataClassName("AnalisisRendimiento")
class AnalisisRendimientos extends Table {
  IntColumn get idAnalisis => integer().autoIncrement()();
  IntColumn get idUsuario => integer().references(Usuarios, #idUsuario, onDelete: KeyAction.cascade)();
  DateTimeColumn get periodo => dateTime()(); // represents period (month/year or specific date)
  RealColumn get totalKm => real().withDefault(const Constant(0.0))();
  IntColumn get totalActividades => integer().withDefault(const Constant(0))();
  IntColumn get totalTiempoSegundos => integer().withDefault(const Constant(0))();
  RealColumn get promedioVelocidadMs => real().nullable()();
  IntColumn get totalCalorias => integer().withDefault(const Constant(0))();
  IntColumn get tipoActividadMasRealizada => integer().nullable().references(TipoActividades, #idTipo)();
  RealColumn get mejorDistanciaKm => real().withDefault(const Constant(0.0))();
  DateTimeColumn get fechaActualizacion => dateTime().withDefault(currentDateAndTime)();
}

// =======================================
// TABLA 6: SESION ENTRENAMIENTO
// =======================================
@DataClassName("SesionEntrenamiento")
class SesionEntrenamientos extends Table {
  IntColumn get idSesion => integer().autoIncrement()();
  IntColumn get idUsuario => integer().references(Usuarios, #idUsuario, onDelete: KeyAction.cascade)();
  TextColumn get titulo => text().withLength(min: 1, max: 100)();
  TextColumn get descripcion => text().nullable()();
  TextColumn get tipoEntrenamiento => text().withDefault(const Constant('libre'))(); // 'libre', 'planificado', 'reto'
  RealColumn get objetivoDistanciaKm => real().nullable()();
  IntColumn get objetivoTiempoSegundos => integer().nullable()();
  DateTimeColumn get fechaProgramada => dateTime().nullable()();
  BoolColumn get completada => boolean().withDefault(const Constant(false))();
  IntColumn get idActividadRelacionada => integer().nullable().references(Actividades, #idActividad, onDelete: KeyAction.setNull)();
  DateTimeColumn get fechaCreacion => dateTime().withDefault(currentDateAndTime)();
}

// =======================================
// TABLA 7: LOG SINCRONIZACION
// =======================================
@DataClassName("LogSincronizacion")
class LogSincronizaciones extends Table {
  IntColumn get idLog => integer().autoIncrement()();
  IntColumn get idUsuario => integer().references(Usuarios, #idUsuario, onDelete: KeyAction.cascade)();
  TextColumn get entidad => text().withLength(min: 1, max: 50)();
  IntColumn get idEntidadLocal => integer()();
  IntColumn get idEntidadRemoto => integer().nullable()();
  TextColumn get operacion => text()(); // 'insert', 'update', 'delete'
  TextColumn get estado => text().withDefault(const Constant('pendiente'))(); // 'pendiente', 'sincronizado', 'error'
  DateTimeColumn get fechaIntento => dateTime().nullable()();
  TextColumn get errorMensaje => text().nullable()();
  DateTimeColumn get fechaCreacion => dateTime().withDefault(currentDateAndTime)();
}

// =======================================
// BASE DE DATOS
// =======================================
@DriftDatabase(tables: [
  Usuarios, 
  TipoActividades, 
  Actividades, 
  PuntoRutas, 
  AnalisisRendimientos, 
  SesionEntrenamientos, 
  LogSincronizaciones
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (migrator, from, to) async {
          if (from < 2) {
            await migrator.createTable(tipoActividades);
          }
          if (from < 3) {
            await migrator.createTable(actividades);
            await migrator.createTable(puntoRutas);
            await migrator.createTable(analisisRendimientos);
            await migrator.createTable(sesionEntrenamientos);
            await migrator.createTable(logSincronizaciones);
          }
        },
      );

  // =======================================
  // OPERACIONES USUARIOS
  // =======================================
  
  Future<int> insertarUsuario(UsuariosCompanion usuario) {
    return into(usuarios).insert(usuario);
  }

  Future<List<Usuario>> listarUsuarios() {
    return select(usuarios).get();
  }

  Future<bool> actualizarUsuario(Usuario usuario) {
    return update(usuarios).replace(usuario);
  }

  Future<int> eliminarUsuario(int id) {
    return (delete(usuarios)..where((tbl) => tbl.idUsuario.equals(id))).go();
  }

  Future<Usuario?> buscarUsuarioPorId(int id) {
    return (select(usuarios)..where((tbl) => tbl.idUsuario.equals(id))).getSingleOrNull();
  }

  // =======================================
  // OPERACIONES TIPO ACTIVIDAD
  // =======================================
  
  Future<int> insertarTipoActividad(TipoActividadesCompanion tipo) {
    return into(tipoActividades).insert(tipo);
  }

  Future<List<TipoActividad>> listarTipoActividades() {
    return select(tipoActividades).get();
  }

  Future<bool> actualizarTipoActividad(TipoActividad tipo) {
    return update(tipoActividades).replace(tipo);
  }

  Future<int> eliminarTipoActividad(int id) {
    return (delete(tipoActividades)..where((tbl) => tbl.idTipo.equals(id))).go();
  }

  Future<TipoActividad?> buscarTipoActividadPorId(int id) {
    return (select(tipoActividades)..where((tbl) => tbl.idTipo.equals(id))).getSingleOrNull();
  }

  // =======================================
  // OPERACIONES ACTIVIDAD
  // =======================================

  Future<int> insertarActividad(ActividadesCompanion actividad) {
    return into(actividades).insert(actividad);
  }

  Future<List<Actividad>> listarActividades() {
    return select(actividades).get();
  }

  Future<List<Actividad>> listarActividadesPorUsuario(int idUsuario) {
    return (select(actividades)..where((tbl) => tbl.idUsuario.equals(idUsuario))).get();
  }

  Future<bool> actualizarActividad(Actividad actividad) {
    return update(actividades).replace(actividad);
  }

  Future<int> eliminarActividad(int id) {
    return (delete(actividades)..where((tbl) => tbl.idActividad.equals(id))).go();
  }

  Future<Actividad?> buscarActividadPorId(int id) {
    return (select(actividades)..where((tbl) => tbl.idActividad.equals(id))).getSingleOrNull();
  }

  // =======================================
  // OPERACIONES PUNTO RUTA
  // =======================================

  Future<int> insertarPuntoRuta(PuntoRutasCompanion punto) {
    return into(puntoRutas).insert(punto);
  }

  Future<List<PuntoRuta>> listarPuntosRutaPorActividad(int idActividad) {
    return (select(puntoRutas)..where((tbl) => tbl.idActividad.equals(idActividad))).get();
  }

  Future<int> eliminarPuntosRutaPorActividad(int idActividad) {
    return (delete(puntoRutas)..where((tbl) => tbl.idActividad.equals(idActividad))).go();
  }

  // =======================================
  // OPERACIONES ANALISIS RENDIMIENTO
  // =======================================

  Future<int> insertarAnalisis(AnalisisRendimientosCompanion analisis) {
    return into(analisisRendimientos).insert(analisis);
  }

  Future<List<AnalisisRendimiento>> listarAnalisisPorUsuario(int idUsuario) {
    return (select(analisisRendimientos)..where((tbl) => tbl.idUsuario.equals(idUsuario))).get();
  }

  Future<bool> actualizarAnalisis(AnalisisRendimiento analisis) {
    return update(analisisRendimientos).replace(analisis);
  }

  // =======================================
  // OPERACIONES SESION ENTRENAMIENTO
  // =======================================

  Future<int> insertarSesion(SesionEntrenamientosCompanion sesion) {
    return into(sesionEntrenamientos).insert(sesion);
  }

  Future<List<SesionEntrenamiento>> listarSesionesPorUsuario(int idUsuario) {
    return (select(sesionEntrenamientos)..where((tbl) => tbl.idUsuario.equals(idUsuario))).get();
  }

  Future<bool> actualizarSesion(SesionEntrenamiento sesion) {
    return update(sesionEntrenamientos).replace(sesion);
  }

  Future<int> eliminarSesion(int id) {
    return (delete(sesionEntrenamientos)..where((tbl) => tbl.idSesion.equals(id))).go();
  }

  // =======================================
  // OPERACIONES LOG SINCRONIZACION
  // =======================================

  Future<int> insertarLog(LogSincronizacionesCompanion logVal) {
    return into(logSincronizaciones).insert(logVal);
  }

  Future<List<LogSincronizacion>> listarLogsPendientes(int idUsuario) {
    return (select(logSincronizaciones)
          ..where((tbl) => tbl.idUsuario.equals(idUsuario) & tbl.estado.equals('pendiente')))
        .get();
  }

  Future<bool> actualizarLog(LogSincronizacion logVal) {
    return update(logSincronizaciones).replace(logVal);
  }
}
