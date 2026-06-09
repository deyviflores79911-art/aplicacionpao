// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $UsuariosTable extends Usuarios with TableInfo<$UsuariosTable, Usuario> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsuariosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<int> idUsuario = GeneratedColumn<int>(
    'id_usuario',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _apellidoMeta = const VerificationMeta(
    'apellido',
  );
  @override
  late final GeneratedColumn<String> apellido = GeneratedColumn<String>(
    'apellido',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _fechaNacimientoMeta = const VerificationMeta(
    'fechaNacimiento',
  );
  @override
  late final GeneratedColumn<DateTime> fechaNacimiento =
      GeneratedColumn<DateTime>(
        'fecha_nacimiento',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _pesoKgMeta = const VerificationMeta('pesoKg');
  @override
  late final GeneratedColumn<double> pesoKg = GeneratedColumn<double>(
    'peso_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alturaMMeta = const VerificationMeta(
    'alturaM',
  );
  @override
  late final GeneratedColumn<double> alturaM = GeneratedColumn<double>(
    'altura_m',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _generoMeta = const VerificationMeta('genero');
  @override
  late final GeneratedColumn<String> genero = GeneratedColumn<String>(
    'genero',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaRegistroMeta = const VerificationMeta(
    'fechaRegistro',
  );
  @override
  late final GeneratedColumn<DateTime> fechaRegistro =
      GeneratedColumn<DateTime>(
        'fecha_registro',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  static const VerificationMeta _ultimoAccesoMeta = const VerificationMeta(
    'ultimoAcceso',
  );
  @override
  late final GeneratedColumn<DateTime> ultimoAcceso = GeneratedColumn<DateTime>(
    'ultimo_acceso',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    idUsuario,
    nombre,
    apellido,
    email,
    fechaNacimiento,
    pesoKg,
    alturaM,
    genero,
    fechaRegistro,
    ultimoAcceso,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usuarios';
  @override
  VerificationContext validateIntegrity(
    Insertable<Usuario> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('apellido')) {
      context.handle(
        _apellidoMeta,
        apellido.isAcceptableOrUnknown(data['apellido']!, _apellidoMeta),
      );
    } else if (isInserting) {
      context.missing(_apellidoMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('fecha_nacimiento')) {
      context.handle(
        _fechaNacimientoMeta,
        fechaNacimiento.isAcceptableOrUnknown(
          data['fecha_nacimiento']!,
          _fechaNacimientoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaNacimientoMeta);
    }
    if (data.containsKey('peso_kg')) {
      context.handle(
        _pesoKgMeta,
        pesoKg.isAcceptableOrUnknown(data['peso_kg']!, _pesoKgMeta),
      );
    } else if (isInserting) {
      context.missing(_pesoKgMeta);
    }
    if (data.containsKey('altura_m')) {
      context.handle(
        _alturaMMeta,
        alturaM.isAcceptableOrUnknown(data['altura_m']!, _alturaMMeta),
      );
    } else if (isInserting) {
      context.missing(_alturaMMeta);
    }
    if (data.containsKey('genero')) {
      context.handle(
        _generoMeta,
        genero.isAcceptableOrUnknown(data['genero']!, _generoMeta),
      );
    } else if (isInserting) {
      context.missing(_generoMeta);
    }
    if (data.containsKey('fecha_registro')) {
      context.handle(
        _fechaRegistroMeta,
        fechaRegistro.isAcceptableOrUnknown(
          data['fecha_registro']!,
          _fechaRegistroMeta,
        ),
      );
    }
    if (data.containsKey('ultimo_acceso')) {
      context.handle(
        _ultimoAccesoMeta,
        ultimoAcceso.isAcceptableOrUnknown(
          data['ultimo_acceso']!,
          _ultimoAccesoMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idUsuario};
  @override
  Usuario map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Usuario(
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_usuario'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      apellido: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}apellido'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      fechaNacimiento: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_nacimiento'],
      )!,
      pesoKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}peso_kg'],
      )!,
      alturaM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}altura_m'],
      )!,
      genero: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}genero'],
      )!,
      fechaRegistro: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_registro'],
      )!,
      ultimoAcceso: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ultimo_acceso'],
      ),
    );
  }

  @override
  $UsuariosTable createAlias(String alias) {
    return $UsuariosTable(attachedDatabase, alias);
  }
}

class Usuario extends DataClass implements Insertable<Usuario> {
  final int idUsuario;
  final String nombre;
  final String apellido;
  final String email;
  final DateTime fechaNacimiento;
  final double pesoKg;
  final double alturaM;
  final String genero;
  final DateTime fechaRegistro;
  final DateTime? ultimoAcceso;
  const Usuario({
    required this.idUsuario,
    required this.nombre,
    required this.apellido,
    required this.email,
    required this.fechaNacimiento,
    required this.pesoKg,
    required this.alturaM,
    required this.genero,
    required this.fechaRegistro,
    this.ultimoAcceso,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_usuario'] = Variable<int>(idUsuario);
    map['nombre'] = Variable<String>(nombre);
    map['apellido'] = Variable<String>(apellido);
    map['email'] = Variable<String>(email);
    map['fecha_nacimiento'] = Variable<DateTime>(fechaNacimiento);
    map['peso_kg'] = Variable<double>(pesoKg);
    map['altura_m'] = Variable<double>(alturaM);
    map['genero'] = Variable<String>(genero);
    map['fecha_registro'] = Variable<DateTime>(fechaRegistro);
    if (!nullToAbsent || ultimoAcceso != null) {
      map['ultimo_acceso'] = Variable<DateTime>(ultimoAcceso);
    }
    return map;
  }

  UsuariosCompanion toCompanion(bool nullToAbsent) {
    return UsuariosCompanion(
      idUsuario: Value(idUsuario),
      nombre: Value(nombre),
      apellido: Value(apellido),
      email: Value(email),
      fechaNacimiento: Value(fechaNacimiento),
      pesoKg: Value(pesoKg),
      alturaM: Value(alturaM),
      genero: Value(genero),
      fechaRegistro: Value(fechaRegistro),
      ultimoAcceso: ultimoAcceso == null && nullToAbsent
          ? const Value.absent()
          : Value(ultimoAcceso),
    );
  }

  factory Usuario.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Usuario(
      idUsuario: serializer.fromJson<int>(json['idUsuario']),
      nombre: serializer.fromJson<String>(json['nombre']),
      apellido: serializer.fromJson<String>(json['apellido']),
      email: serializer.fromJson<String>(json['email']),
      fechaNacimiento: serializer.fromJson<DateTime>(json['fechaNacimiento']),
      pesoKg: serializer.fromJson<double>(json['pesoKg']),
      alturaM: serializer.fromJson<double>(json['alturaM']),
      genero: serializer.fromJson<String>(json['genero']),
      fechaRegistro: serializer.fromJson<DateTime>(json['fechaRegistro']),
      ultimoAcceso: serializer.fromJson<DateTime?>(json['ultimoAcceso']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idUsuario': serializer.toJson<int>(idUsuario),
      'nombre': serializer.toJson<String>(nombre),
      'apellido': serializer.toJson<String>(apellido),
      'email': serializer.toJson<String>(email),
      'fechaNacimiento': serializer.toJson<DateTime>(fechaNacimiento),
      'pesoKg': serializer.toJson<double>(pesoKg),
      'alturaM': serializer.toJson<double>(alturaM),
      'genero': serializer.toJson<String>(genero),
      'fechaRegistro': serializer.toJson<DateTime>(fechaRegistro),
      'ultimoAcceso': serializer.toJson<DateTime?>(ultimoAcceso),
    };
  }

  Usuario copyWith({
    int? idUsuario,
    String? nombre,
    String? apellido,
    String? email,
    DateTime? fechaNacimiento,
    double? pesoKg,
    double? alturaM,
    String? genero,
    DateTime? fechaRegistro,
    Value<DateTime?> ultimoAcceso = const Value.absent(),
  }) => Usuario(
    idUsuario: idUsuario ?? this.idUsuario,
    nombre: nombre ?? this.nombre,
    apellido: apellido ?? this.apellido,
    email: email ?? this.email,
    fechaNacimiento: fechaNacimiento ?? this.fechaNacimiento,
    pesoKg: pesoKg ?? this.pesoKg,
    alturaM: alturaM ?? this.alturaM,
    genero: genero ?? this.genero,
    fechaRegistro: fechaRegistro ?? this.fechaRegistro,
    ultimoAcceso: ultimoAcceso.present ? ultimoAcceso.value : this.ultimoAcceso,
  );
  Usuario copyWithCompanion(UsuariosCompanion data) {
    return Usuario(
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      apellido: data.apellido.present ? data.apellido.value : this.apellido,
      email: data.email.present ? data.email.value : this.email,
      fechaNacimiento: data.fechaNacimiento.present
          ? data.fechaNacimiento.value
          : this.fechaNacimiento,
      pesoKg: data.pesoKg.present ? data.pesoKg.value : this.pesoKg,
      alturaM: data.alturaM.present ? data.alturaM.value : this.alturaM,
      genero: data.genero.present ? data.genero.value : this.genero,
      fechaRegistro: data.fechaRegistro.present
          ? data.fechaRegistro.value
          : this.fechaRegistro,
      ultimoAcceso: data.ultimoAcceso.present
          ? data.ultimoAcceso.value
          : this.ultimoAcceso,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Usuario(')
          ..write('idUsuario: $idUsuario, ')
          ..write('nombre: $nombre, ')
          ..write('apellido: $apellido, ')
          ..write('email: $email, ')
          ..write('fechaNacimiento: $fechaNacimiento, ')
          ..write('pesoKg: $pesoKg, ')
          ..write('alturaM: $alturaM, ')
          ..write('genero: $genero, ')
          ..write('fechaRegistro: $fechaRegistro, ')
          ..write('ultimoAcceso: $ultimoAcceso')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idUsuario,
    nombre,
    apellido,
    email,
    fechaNacimiento,
    pesoKg,
    alturaM,
    genero,
    fechaRegistro,
    ultimoAcceso,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Usuario &&
          other.idUsuario == this.idUsuario &&
          other.nombre == this.nombre &&
          other.apellido == this.apellido &&
          other.email == this.email &&
          other.fechaNacimiento == this.fechaNacimiento &&
          other.pesoKg == this.pesoKg &&
          other.alturaM == this.alturaM &&
          other.genero == this.genero &&
          other.fechaRegistro == this.fechaRegistro &&
          other.ultimoAcceso == this.ultimoAcceso);
}

class UsuariosCompanion extends UpdateCompanion<Usuario> {
  final Value<int> idUsuario;
  final Value<String> nombre;
  final Value<String> apellido;
  final Value<String> email;
  final Value<DateTime> fechaNacimiento;
  final Value<double> pesoKg;
  final Value<double> alturaM;
  final Value<String> genero;
  final Value<DateTime> fechaRegistro;
  final Value<DateTime?> ultimoAcceso;
  const UsuariosCompanion({
    this.idUsuario = const Value.absent(),
    this.nombre = const Value.absent(),
    this.apellido = const Value.absent(),
    this.email = const Value.absent(),
    this.fechaNacimiento = const Value.absent(),
    this.pesoKg = const Value.absent(),
    this.alturaM = const Value.absent(),
    this.genero = const Value.absent(),
    this.fechaRegistro = const Value.absent(),
    this.ultimoAcceso = const Value.absent(),
  });
  UsuariosCompanion.insert({
    this.idUsuario = const Value.absent(),
    required String nombre,
    required String apellido,
    required String email,
    required DateTime fechaNacimiento,
    required double pesoKg,
    required double alturaM,
    required String genero,
    this.fechaRegistro = const Value.absent(),
    this.ultimoAcceso = const Value.absent(),
  }) : nombre = Value(nombre),
       apellido = Value(apellido),
       email = Value(email),
       fechaNacimiento = Value(fechaNacimiento),
       pesoKg = Value(pesoKg),
       alturaM = Value(alturaM),
       genero = Value(genero);
  static Insertable<Usuario> custom({
    Expression<int>? idUsuario,
    Expression<String>? nombre,
    Expression<String>? apellido,
    Expression<String>? email,
    Expression<DateTime>? fechaNacimiento,
    Expression<double>? pesoKg,
    Expression<double>? alturaM,
    Expression<String>? genero,
    Expression<DateTime>? fechaRegistro,
    Expression<DateTime>? ultimoAcceso,
  }) {
    return RawValuesInsertable({
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (nombre != null) 'nombre': nombre,
      if (apellido != null) 'apellido': apellido,
      if (email != null) 'email': email,
      if (fechaNacimiento != null) 'fecha_nacimiento': fechaNacimiento,
      if (pesoKg != null) 'peso_kg': pesoKg,
      if (alturaM != null) 'altura_m': alturaM,
      if (genero != null) 'genero': genero,
      if (fechaRegistro != null) 'fecha_registro': fechaRegistro,
      if (ultimoAcceso != null) 'ultimo_acceso': ultimoAcceso,
    });
  }

  UsuariosCompanion copyWith({
    Value<int>? idUsuario,
    Value<String>? nombre,
    Value<String>? apellido,
    Value<String>? email,
    Value<DateTime>? fechaNacimiento,
    Value<double>? pesoKg,
    Value<double>? alturaM,
    Value<String>? genero,
    Value<DateTime>? fechaRegistro,
    Value<DateTime?>? ultimoAcceso,
  }) {
    return UsuariosCompanion(
      idUsuario: idUsuario ?? this.idUsuario,
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      email: email ?? this.email,
      fechaNacimiento: fechaNacimiento ?? this.fechaNacimiento,
      pesoKg: pesoKg ?? this.pesoKg,
      alturaM: alturaM ?? this.alturaM,
      genero: genero ?? this.genero,
      fechaRegistro: fechaRegistro ?? this.fechaRegistro,
      ultimoAcceso: ultimoAcceso ?? this.ultimoAcceso,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idUsuario.present) {
      map['id_usuario'] = Variable<int>(idUsuario.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (apellido.present) {
      map['apellido'] = Variable<String>(apellido.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (fechaNacimiento.present) {
      map['fecha_nacimiento'] = Variable<DateTime>(fechaNacimiento.value);
    }
    if (pesoKg.present) {
      map['peso_kg'] = Variable<double>(pesoKg.value);
    }
    if (alturaM.present) {
      map['altura_m'] = Variable<double>(alturaM.value);
    }
    if (genero.present) {
      map['genero'] = Variable<String>(genero.value);
    }
    if (fechaRegistro.present) {
      map['fecha_registro'] = Variable<DateTime>(fechaRegistro.value);
    }
    if (ultimoAcceso.present) {
      map['ultimo_acceso'] = Variable<DateTime>(ultimoAcceso.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsuariosCompanion(')
          ..write('idUsuario: $idUsuario, ')
          ..write('nombre: $nombre, ')
          ..write('apellido: $apellido, ')
          ..write('email: $email, ')
          ..write('fechaNacimiento: $fechaNacimiento, ')
          ..write('pesoKg: $pesoKg, ')
          ..write('alturaM: $alturaM, ')
          ..write('genero: $genero, ')
          ..write('fechaRegistro: $fechaRegistro, ')
          ..write('ultimoAcceso: $ultimoAcceso')
          ..write(')'))
        .toString();
  }
}

class $TipoActividadesTable extends TipoActividades
    with TableInfo<$TipoActividadesTable, TipoActividad> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TipoActividadesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idTipoMeta = const VerificationMeta('idTipo');
  @override
  late final GeneratedColumn<int> idTipo = GeneratedColumn<int>(
    'id_tipo',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreTipoMeta = const VerificationMeta(
    'nombreTipo',
  );
  @override
  late final GeneratedColumn<String> nombreTipo = GeneratedColumn<String>(
    'nombre_tipo',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 20,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _factorCaloricoMetMeta = const VerificationMeta(
    'factorCaloricoMet',
  );
  @override
  late final GeneratedColumn<double> factorCaloricoMet =
      GeneratedColumn<double>(
        'factor_calorico_met',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _colorHexMeta = const VerificationMeta(
    'colorHex',
  );
  @override
  late final GeneratedColumn<String> colorHex = GeneratedColumn<String>(
    'color_hex',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 7,
      maxTextLength: 7,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('#8B5CF6'),
  );
  static const VerificationMeta _iconoNombreMeta = const VerificationMeta(
    'iconoNombre',
  );
  @override
  late final GeneratedColumn<String> iconoNombre = GeneratedColumn<String>(
    'icono_nombre',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 30,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('directions_run'),
  );
  static const VerificationMeta _fechaCreacionMeta = const VerificationMeta(
    'fechaCreacion',
  );
  @override
  late final GeneratedColumn<DateTime> fechaCreacion =
      GeneratedColumn<DateTime>(
        'fecha_creacion',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  @override
  List<GeneratedColumn> get $columns => [
    idTipo,
    nombreTipo,
    factorCaloricoMet,
    colorHex,
    iconoNombre,
    fechaCreacion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tipo_actividades';
  @override
  VerificationContext validateIntegrity(
    Insertable<TipoActividad> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_tipo')) {
      context.handle(
        _idTipoMeta,
        idTipo.isAcceptableOrUnknown(data['id_tipo']!, _idTipoMeta),
      );
    }
    if (data.containsKey('nombre_tipo')) {
      context.handle(
        _nombreTipoMeta,
        nombreTipo.isAcceptableOrUnknown(data['nombre_tipo']!, _nombreTipoMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreTipoMeta);
    }
    if (data.containsKey('factor_calorico_met')) {
      context.handle(
        _factorCaloricoMetMeta,
        factorCaloricoMet.isAcceptableOrUnknown(
          data['factor_calorico_met']!,
          _factorCaloricoMetMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_factorCaloricoMetMeta);
    }
    if (data.containsKey('color_hex')) {
      context.handle(
        _colorHexMeta,
        colorHex.isAcceptableOrUnknown(data['color_hex']!, _colorHexMeta),
      );
    }
    if (data.containsKey('icono_nombre')) {
      context.handle(
        _iconoNombreMeta,
        iconoNombre.isAcceptableOrUnknown(
          data['icono_nombre']!,
          _iconoNombreMeta,
        ),
      );
    }
    if (data.containsKey('fecha_creacion')) {
      context.handle(
        _fechaCreacionMeta,
        fechaCreacion.isAcceptableOrUnknown(
          data['fecha_creacion']!,
          _fechaCreacionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idTipo};
  @override
  TipoActividad map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TipoActividad(
      idTipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_tipo'],
      )!,
      nombreTipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre_tipo'],
      )!,
      factorCaloricoMet: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}factor_calorico_met'],
      )!,
      colorHex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_hex'],
      )!,
      iconoNombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icono_nombre'],
      )!,
      fechaCreacion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_creacion'],
      )!,
    );
  }

  @override
  $TipoActividadesTable createAlias(String alias) {
    return $TipoActividadesTable(attachedDatabase, alias);
  }
}

class TipoActividad extends DataClass implements Insertable<TipoActividad> {
  final int idTipo;
  final String nombreTipo;
  final double factorCaloricoMet;
  final String colorHex;
  final String iconoNombre;
  final DateTime fechaCreacion;
  const TipoActividad({
    required this.idTipo,
    required this.nombreTipo,
    required this.factorCaloricoMet,
    required this.colorHex,
    required this.iconoNombre,
    required this.fechaCreacion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_tipo'] = Variable<int>(idTipo);
    map['nombre_tipo'] = Variable<String>(nombreTipo);
    map['factor_calorico_met'] = Variable<double>(factorCaloricoMet);
    map['color_hex'] = Variable<String>(colorHex);
    map['icono_nombre'] = Variable<String>(iconoNombre);
    map['fecha_creacion'] = Variable<DateTime>(fechaCreacion);
    return map;
  }

  TipoActividadesCompanion toCompanion(bool nullToAbsent) {
    return TipoActividadesCompanion(
      idTipo: Value(idTipo),
      nombreTipo: Value(nombreTipo),
      factorCaloricoMet: Value(factorCaloricoMet),
      colorHex: Value(colorHex),
      iconoNombre: Value(iconoNombre),
      fechaCreacion: Value(fechaCreacion),
    );
  }

  factory TipoActividad.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TipoActividad(
      idTipo: serializer.fromJson<int>(json['idTipo']),
      nombreTipo: serializer.fromJson<String>(json['nombreTipo']),
      factorCaloricoMet: serializer.fromJson<double>(json['factorCaloricoMet']),
      colorHex: serializer.fromJson<String>(json['colorHex']),
      iconoNombre: serializer.fromJson<String>(json['iconoNombre']),
      fechaCreacion: serializer.fromJson<DateTime>(json['fechaCreacion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idTipo': serializer.toJson<int>(idTipo),
      'nombreTipo': serializer.toJson<String>(nombreTipo),
      'factorCaloricoMet': serializer.toJson<double>(factorCaloricoMet),
      'colorHex': serializer.toJson<String>(colorHex),
      'iconoNombre': serializer.toJson<String>(iconoNombre),
      'fechaCreacion': serializer.toJson<DateTime>(fechaCreacion),
    };
  }

  TipoActividad copyWith({
    int? idTipo,
    String? nombreTipo,
    double? factorCaloricoMet,
    String? colorHex,
    String? iconoNombre,
    DateTime? fechaCreacion,
  }) => TipoActividad(
    idTipo: idTipo ?? this.idTipo,
    nombreTipo: nombreTipo ?? this.nombreTipo,
    factorCaloricoMet: factorCaloricoMet ?? this.factorCaloricoMet,
    colorHex: colorHex ?? this.colorHex,
    iconoNombre: iconoNombre ?? this.iconoNombre,
    fechaCreacion: fechaCreacion ?? this.fechaCreacion,
  );
  TipoActividad copyWithCompanion(TipoActividadesCompanion data) {
    return TipoActividad(
      idTipo: data.idTipo.present ? data.idTipo.value : this.idTipo,
      nombreTipo: data.nombreTipo.present
          ? data.nombreTipo.value
          : this.nombreTipo,
      factorCaloricoMet: data.factorCaloricoMet.present
          ? data.factorCaloricoMet.value
          : this.factorCaloricoMet,
      colorHex: data.colorHex.present ? data.colorHex.value : this.colorHex,
      iconoNombre: data.iconoNombre.present
          ? data.iconoNombre.value
          : this.iconoNombre,
      fechaCreacion: data.fechaCreacion.present
          ? data.fechaCreacion.value
          : this.fechaCreacion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TipoActividad(')
          ..write('idTipo: $idTipo, ')
          ..write('nombreTipo: $nombreTipo, ')
          ..write('factorCaloricoMet: $factorCaloricoMet, ')
          ..write('colorHex: $colorHex, ')
          ..write('iconoNombre: $iconoNombre, ')
          ..write('fechaCreacion: $fechaCreacion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idTipo,
    nombreTipo,
    factorCaloricoMet,
    colorHex,
    iconoNombre,
    fechaCreacion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TipoActividad &&
          other.idTipo == this.idTipo &&
          other.nombreTipo == this.nombreTipo &&
          other.factorCaloricoMet == this.factorCaloricoMet &&
          other.colorHex == this.colorHex &&
          other.iconoNombre == this.iconoNombre &&
          other.fechaCreacion == this.fechaCreacion);
}

class TipoActividadesCompanion extends UpdateCompanion<TipoActividad> {
  final Value<int> idTipo;
  final Value<String> nombreTipo;
  final Value<double> factorCaloricoMet;
  final Value<String> colorHex;
  final Value<String> iconoNombre;
  final Value<DateTime> fechaCreacion;
  const TipoActividadesCompanion({
    this.idTipo = const Value.absent(),
    this.nombreTipo = const Value.absent(),
    this.factorCaloricoMet = const Value.absent(),
    this.colorHex = const Value.absent(),
    this.iconoNombre = const Value.absent(),
    this.fechaCreacion = const Value.absent(),
  });
  TipoActividadesCompanion.insert({
    this.idTipo = const Value.absent(),
    required String nombreTipo,
    required double factorCaloricoMet,
    this.colorHex = const Value.absent(),
    this.iconoNombre = const Value.absent(),
    this.fechaCreacion = const Value.absent(),
  }) : nombreTipo = Value(nombreTipo),
       factorCaloricoMet = Value(factorCaloricoMet);
  static Insertable<TipoActividad> custom({
    Expression<int>? idTipo,
    Expression<String>? nombreTipo,
    Expression<double>? factorCaloricoMet,
    Expression<String>? colorHex,
    Expression<String>? iconoNombre,
    Expression<DateTime>? fechaCreacion,
  }) {
    return RawValuesInsertable({
      if (idTipo != null) 'id_tipo': idTipo,
      if (nombreTipo != null) 'nombre_tipo': nombreTipo,
      if (factorCaloricoMet != null) 'factor_calorico_met': factorCaloricoMet,
      if (colorHex != null) 'color_hex': colorHex,
      if (iconoNombre != null) 'icono_nombre': iconoNombre,
      if (fechaCreacion != null) 'fecha_creacion': fechaCreacion,
    });
  }

  TipoActividadesCompanion copyWith({
    Value<int>? idTipo,
    Value<String>? nombreTipo,
    Value<double>? factorCaloricoMet,
    Value<String>? colorHex,
    Value<String>? iconoNombre,
    Value<DateTime>? fechaCreacion,
  }) {
    return TipoActividadesCompanion(
      idTipo: idTipo ?? this.idTipo,
      nombreTipo: nombreTipo ?? this.nombreTipo,
      factorCaloricoMet: factorCaloricoMet ?? this.factorCaloricoMet,
      colorHex: colorHex ?? this.colorHex,
      iconoNombre: iconoNombre ?? this.iconoNombre,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idTipo.present) {
      map['id_tipo'] = Variable<int>(idTipo.value);
    }
    if (nombreTipo.present) {
      map['nombre_tipo'] = Variable<String>(nombreTipo.value);
    }
    if (factorCaloricoMet.present) {
      map['factor_calorico_met'] = Variable<double>(factorCaloricoMet.value);
    }
    if (colorHex.present) {
      map['color_hex'] = Variable<String>(colorHex.value);
    }
    if (iconoNombre.present) {
      map['icono_nombre'] = Variable<String>(iconoNombre.value);
    }
    if (fechaCreacion.present) {
      map['fecha_creacion'] = Variable<DateTime>(fechaCreacion.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TipoActividadesCompanion(')
          ..write('idTipo: $idTipo, ')
          ..write('nombreTipo: $nombreTipo, ')
          ..write('factorCaloricoMet: $factorCaloricoMet, ')
          ..write('colorHex: $colorHex, ')
          ..write('iconoNombre: $iconoNombre, ')
          ..write('fechaCreacion: $fechaCreacion')
          ..write(')'))
        .toString();
  }
}

class $ActividadesTable extends Actividades
    with TableInfo<$ActividadesTable, Actividad> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActividadesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idActividadMeta = const VerificationMeta(
    'idActividad',
  );
  @override
  late final GeneratedColumn<int> idActividad = GeneratedColumn<int>(
    'id_actividad',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<int> idUsuario = GeneratedColumn<int>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id_usuario) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _idTipoMeta = const VerificationMeta('idTipo');
  @override
  late final GeneratedColumn<int> idTipo = GeneratedColumn<int>(
    'id_tipo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tipo_actividades (id_tipo)',
    ),
  );
  static const VerificationMeta _fechaHoraInicioMeta = const VerificationMeta(
    'fechaHoraInicio',
  );
  @override
  late final GeneratedColumn<DateTime> fechaHoraInicio =
      GeneratedColumn<DateTime>(
        'fecha_hora_inicio',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _fechaHoraFinMeta = const VerificationMeta(
    'fechaHoraFin',
  );
  @override
  late final GeneratedColumn<DateTime> fechaHoraFin = GeneratedColumn<DateTime>(
    'fecha_hora_fin',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanciaMetrosMeta = const VerificationMeta(
    'distanciaMetros',
  );
  @override
  late final GeneratedColumn<int> distanciaMetros = GeneratedColumn<int>(
    'distancia_metros',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _duracionSegundosMeta = const VerificationMeta(
    'duracionSegundos',
  );
  @override
  late final GeneratedColumn<int> duracionSegundos = GeneratedColumn<int>(
    'duracion_segundos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _velocidadPromedioMsMeta =
      const VerificationMeta('velocidadPromedioMs');
  @override
  late final GeneratedColumn<double> velocidadPromedioMs =
      GeneratedColumn<double>(
        'velocidad_promedio_ms',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ritmoPromedioSegKmMeta =
      const VerificationMeta('ritmoPromedioSegKm');
  @override
  late final GeneratedColumn<int> ritmoPromedioSegKm = GeneratedColumn<int>(
    'ritmo_promedio_seg_km',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _desnivelPositivoMetrosMeta =
      const VerificationMeta('desnivelPositivoMetros');
  @override
  late final GeneratedColumn<int> desnivelPositivoMetros = GeneratedColumn<int>(
    'desnivel_positivo_metros',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _desnivelNegativoMetrosMeta =
      const VerificationMeta('desnivelNegativoMetros');
  @override
  late final GeneratedColumn<int> desnivelNegativoMetros = GeneratedColumn<int>(
    'desnivel_negativo_metros',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _caloriasEstimadasMeta = const VerificationMeta(
    'caloriasEstimadas',
  );
  @override
  late final GeneratedColumn<int> caloriasEstimadas = GeneratedColumn<int>(
    'calorias_estimadas',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('completada'),
  );
  static const VerificationMeta _notaMeta = const VerificationMeta('nota');
  @override
  late final GeneratedColumn<String> nota = GeneratedColumn<String>(
    'nota',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaCreacionMeta = const VerificationMeta(
    'fechaCreacion',
  );
  @override
  late final GeneratedColumn<DateTime> fechaCreacion =
      GeneratedColumn<DateTime>(
        'fecha_creacion',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  @override
  List<GeneratedColumn> get $columns => [
    idActividad,
    idUsuario,
    idTipo,
    fechaHoraInicio,
    fechaHoraFin,
    distanciaMetros,
    duracionSegundos,
    velocidadPromedioMs,
    ritmoPromedioSegKm,
    desnivelPositivoMetros,
    desnivelNegativoMetros,
    caloriasEstimadas,
    estado,
    nota,
    fechaCreacion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'actividades';
  @override
  VerificationContext validateIntegrity(
    Insertable<Actividad> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_actividad')) {
      context.handle(
        _idActividadMeta,
        idActividad.isAcceptableOrUnknown(
          data['id_actividad']!,
          _idActividadMeta,
        ),
      );
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('id_tipo')) {
      context.handle(
        _idTipoMeta,
        idTipo.isAcceptableOrUnknown(data['id_tipo']!, _idTipoMeta),
      );
    } else if (isInserting) {
      context.missing(_idTipoMeta);
    }
    if (data.containsKey('fecha_hora_inicio')) {
      context.handle(
        _fechaHoraInicioMeta,
        fechaHoraInicio.isAcceptableOrUnknown(
          data['fecha_hora_inicio']!,
          _fechaHoraInicioMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaHoraInicioMeta);
    }
    if (data.containsKey('fecha_hora_fin')) {
      context.handle(
        _fechaHoraFinMeta,
        fechaHoraFin.isAcceptableOrUnknown(
          data['fecha_hora_fin']!,
          _fechaHoraFinMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fechaHoraFinMeta);
    }
    if (data.containsKey('distancia_metros')) {
      context.handle(
        _distanciaMetrosMeta,
        distanciaMetros.isAcceptableOrUnknown(
          data['distancia_metros']!,
          _distanciaMetrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distanciaMetrosMeta);
    }
    if (data.containsKey('duracion_segundos')) {
      context.handle(
        _duracionSegundosMeta,
        duracionSegundos.isAcceptableOrUnknown(
          data['duracion_segundos']!,
          _duracionSegundosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_duracionSegundosMeta);
    }
    if (data.containsKey('velocidad_promedio_ms')) {
      context.handle(
        _velocidadPromedioMsMeta,
        velocidadPromedioMs.isAcceptableOrUnknown(
          data['velocidad_promedio_ms']!,
          _velocidadPromedioMsMeta,
        ),
      );
    }
    if (data.containsKey('ritmo_promedio_seg_km')) {
      context.handle(
        _ritmoPromedioSegKmMeta,
        ritmoPromedioSegKm.isAcceptableOrUnknown(
          data['ritmo_promedio_seg_km']!,
          _ritmoPromedioSegKmMeta,
        ),
      );
    }
    if (data.containsKey('desnivel_positivo_metros')) {
      context.handle(
        _desnivelPositivoMetrosMeta,
        desnivelPositivoMetros.isAcceptableOrUnknown(
          data['desnivel_positivo_metros']!,
          _desnivelPositivoMetrosMeta,
        ),
      );
    }
    if (data.containsKey('desnivel_negativo_metros')) {
      context.handle(
        _desnivelNegativoMetrosMeta,
        desnivelNegativoMetros.isAcceptableOrUnknown(
          data['desnivel_negativo_metros']!,
          _desnivelNegativoMetrosMeta,
        ),
      );
    }
    if (data.containsKey('calorias_estimadas')) {
      context.handle(
        _caloriasEstimadasMeta,
        caloriasEstimadas.isAcceptableOrUnknown(
          data['calorias_estimadas']!,
          _caloriasEstimadasMeta,
        ),
      );
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('nota')) {
      context.handle(
        _notaMeta,
        nota.isAcceptableOrUnknown(data['nota']!, _notaMeta),
      );
    }
    if (data.containsKey('fecha_creacion')) {
      context.handle(
        _fechaCreacionMeta,
        fechaCreacion.isAcceptableOrUnknown(
          data['fecha_creacion']!,
          _fechaCreacionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idActividad};
  @override
  Actividad map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Actividad(
      idActividad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_actividad'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_usuario'],
      )!,
      idTipo: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_tipo'],
      )!,
      fechaHoraInicio: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_hora_inicio'],
      )!,
      fechaHoraFin: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_hora_fin'],
      )!,
      distanciaMetros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distancia_metros'],
      )!,
      duracionSegundos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duracion_segundos'],
      )!,
      velocidadPromedioMs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}velocidad_promedio_ms'],
      ),
      ritmoPromedioSegKm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ritmo_promedio_seg_km'],
      ),
      desnivelPositivoMetros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}desnivel_positivo_metros'],
      )!,
      desnivelNegativoMetros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}desnivel_negativo_metros'],
      )!,
      caloriasEstimadas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calorias_estimadas'],
      ),
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      nota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nota'],
      ),
      fechaCreacion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_creacion'],
      )!,
    );
  }

  @override
  $ActividadesTable createAlias(String alias) {
    return $ActividadesTable(attachedDatabase, alias);
  }
}

class Actividad extends DataClass implements Insertable<Actividad> {
  final int idActividad;
  final int idUsuario;
  final int idTipo;
  final DateTime fechaHoraInicio;
  final DateTime fechaHoraFin;
  final int distanciaMetros;
  final int duracionSegundos;
  final double? velocidadPromedioMs;
  final int? ritmoPromedioSegKm;
  final int desnivelPositivoMetros;
  final int desnivelNegativoMetros;
  final int? caloriasEstimadas;
  final String estado;
  final String? nota;
  final DateTime fechaCreacion;
  const Actividad({
    required this.idActividad,
    required this.idUsuario,
    required this.idTipo,
    required this.fechaHoraInicio,
    required this.fechaHoraFin,
    required this.distanciaMetros,
    required this.duracionSegundos,
    this.velocidadPromedioMs,
    this.ritmoPromedioSegKm,
    required this.desnivelPositivoMetros,
    required this.desnivelNegativoMetros,
    this.caloriasEstimadas,
    required this.estado,
    this.nota,
    required this.fechaCreacion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_actividad'] = Variable<int>(idActividad);
    map['id_usuario'] = Variable<int>(idUsuario);
    map['id_tipo'] = Variable<int>(idTipo);
    map['fecha_hora_inicio'] = Variable<DateTime>(fechaHoraInicio);
    map['fecha_hora_fin'] = Variable<DateTime>(fechaHoraFin);
    map['distancia_metros'] = Variable<int>(distanciaMetros);
    map['duracion_segundos'] = Variable<int>(duracionSegundos);
    if (!nullToAbsent || velocidadPromedioMs != null) {
      map['velocidad_promedio_ms'] = Variable<double>(velocidadPromedioMs);
    }
    if (!nullToAbsent || ritmoPromedioSegKm != null) {
      map['ritmo_promedio_seg_km'] = Variable<int>(ritmoPromedioSegKm);
    }
    map['desnivel_positivo_metros'] = Variable<int>(desnivelPositivoMetros);
    map['desnivel_negativo_metros'] = Variable<int>(desnivelNegativoMetros);
    if (!nullToAbsent || caloriasEstimadas != null) {
      map['calorias_estimadas'] = Variable<int>(caloriasEstimadas);
    }
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || nota != null) {
      map['nota'] = Variable<String>(nota);
    }
    map['fecha_creacion'] = Variable<DateTime>(fechaCreacion);
    return map;
  }

  ActividadesCompanion toCompanion(bool nullToAbsent) {
    return ActividadesCompanion(
      idActividad: Value(idActividad),
      idUsuario: Value(idUsuario),
      idTipo: Value(idTipo),
      fechaHoraInicio: Value(fechaHoraInicio),
      fechaHoraFin: Value(fechaHoraFin),
      distanciaMetros: Value(distanciaMetros),
      duracionSegundos: Value(duracionSegundos),
      velocidadPromedioMs: velocidadPromedioMs == null && nullToAbsent
          ? const Value.absent()
          : Value(velocidadPromedioMs),
      ritmoPromedioSegKm: ritmoPromedioSegKm == null && nullToAbsent
          ? const Value.absent()
          : Value(ritmoPromedioSegKm),
      desnivelPositivoMetros: Value(desnivelPositivoMetros),
      desnivelNegativoMetros: Value(desnivelNegativoMetros),
      caloriasEstimadas: caloriasEstimadas == null && nullToAbsent
          ? const Value.absent()
          : Value(caloriasEstimadas),
      estado: Value(estado),
      nota: nota == null && nullToAbsent ? const Value.absent() : Value(nota),
      fechaCreacion: Value(fechaCreacion),
    );
  }

  factory Actividad.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Actividad(
      idActividad: serializer.fromJson<int>(json['idActividad']),
      idUsuario: serializer.fromJson<int>(json['idUsuario']),
      idTipo: serializer.fromJson<int>(json['idTipo']),
      fechaHoraInicio: serializer.fromJson<DateTime>(json['fechaHoraInicio']),
      fechaHoraFin: serializer.fromJson<DateTime>(json['fechaHoraFin']),
      distanciaMetros: serializer.fromJson<int>(json['distanciaMetros']),
      duracionSegundos: serializer.fromJson<int>(json['duracionSegundos']),
      velocidadPromedioMs: serializer.fromJson<double?>(
        json['velocidadPromedioMs'],
      ),
      ritmoPromedioSegKm: serializer.fromJson<int?>(json['ritmoPromedioSegKm']),
      desnivelPositivoMetros: serializer.fromJson<int>(
        json['desnivelPositivoMetros'],
      ),
      desnivelNegativoMetros: serializer.fromJson<int>(
        json['desnivelNegativoMetros'],
      ),
      caloriasEstimadas: serializer.fromJson<int?>(json['caloriasEstimadas']),
      estado: serializer.fromJson<String>(json['estado']),
      nota: serializer.fromJson<String?>(json['nota']),
      fechaCreacion: serializer.fromJson<DateTime>(json['fechaCreacion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idActividad': serializer.toJson<int>(idActividad),
      'idUsuario': serializer.toJson<int>(idUsuario),
      'idTipo': serializer.toJson<int>(idTipo),
      'fechaHoraInicio': serializer.toJson<DateTime>(fechaHoraInicio),
      'fechaHoraFin': serializer.toJson<DateTime>(fechaHoraFin),
      'distanciaMetros': serializer.toJson<int>(distanciaMetros),
      'duracionSegundos': serializer.toJson<int>(duracionSegundos),
      'velocidadPromedioMs': serializer.toJson<double?>(velocidadPromedioMs),
      'ritmoPromedioSegKm': serializer.toJson<int?>(ritmoPromedioSegKm),
      'desnivelPositivoMetros': serializer.toJson<int>(desnivelPositivoMetros),
      'desnivelNegativoMetros': serializer.toJson<int>(desnivelNegativoMetros),
      'caloriasEstimadas': serializer.toJson<int?>(caloriasEstimadas),
      'estado': serializer.toJson<String>(estado),
      'nota': serializer.toJson<String?>(nota),
      'fechaCreacion': serializer.toJson<DateTime>(fechaCreacion),
    };
  }

  Actividad copyWith({
    int? idActividad,
    int? idUsuario,
    int? idTipo,
    DateTime? fechaHoraInicio,
    DateTime? fechaHoraFin,
    int? distanciaMetros,
    int? duracionSegundos,
    Value<double?> velocidadPromedioMs = const Value.absent(),
    Value<int?> ritmoPromedioSegKm = const Value.absent(),
    int? desnivelPositivoMetros,
    int? desnivelNegativoMetros,
    Value<int?> caloriasEstimadas = const Value.absent(),
    String? estado,
    Value<String?> nota = const Value.absent(),
    DateTime? fechaCreacion,
  }) => Actividad(
    idActividad: idActividad ?? this.idActividad,
    idUsuario: idUsuario ?? this.idUsuario,
    idTipo: idTipo ?? this.idTipo,
    fechaHoraInicio: fechaHoraInicio ?? this.fechaHoraInicio,
    fechaHoraFin: fechaHoraFin ?? this.fechaHoraFin,
    distanciaMetros: distanciaMetros ?? this.distanciaMetros,
    duracionSegundos: duracionSegundos ?? this.duracionSegundos,
    velocidadPromedioMs: velocidadPromedioMs.present
        ? velocidadPromedioMs.value
        : this.velocidadPromedioMs,
    ritmoPromedioSegKm: ritmoPromedioSegKm.present
        ? ritmoPromedioSegKm.value
        : this.ritmoPromedioSegKm,
    desnivelPositivoMetros:
        desnivelPositivoMetros ?? this.desnivelPositivoMetros,
    desnivelNegativoMetros:
        desnivelNegativoMetros ?? this.desnivelNegativoMetros,
    caloriasEstimadas: caloriasEstimadas.present
        ? caloriasEstimadas.value
        : this.caloriasEstimadas,
    estado: estado ?? this.estado,
    nota: nota.present ? nota.value : this.nota,
    fechaCreacion: fechaCreacion ?? this.fechaCreacion,
  );
  Actividad copyWithCompanion(ActividadesCompanion data) {
    return Actividad(
      idActividad: data.idActividad.present
          ? data.idActividad.value
          : this.idActividad,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      idTipo: data.idTipo.present ? data.idTipo.value : this.idTipo,
      fechaHoraInicio: data.fechaHoraInicio.present
          ? data.fechaHoraInicio.value
          : this.fechaHoraInicio,
      fechaHoraFin: data.fechaHoraFin.present
          ? data.fechaHoraFin.value
          : this.fechaHoraFin,
      distanciaMetros: data.distanciaMetros.present
          ? data.distanciaMetros.value
          : this.distanciaMetros,
      duracionSegundos: data.duracionSegundos.present
          ? data.duracionSegundos.value
          : this.duracionSegundos,
      velocidadPromedioMs: data.velocidadPromedioMs.present
          ? data.velocidadPromedioMs.value
          : this.velocidadPromedioMs,
      ritmoPromedioSegKm: data.ritmoPromedioSegKm.present
          ? data.ritmoPromedioSegKm.value
          : this.ritmoPromedioSegKm,
      desnivelPositivoMetros: data.desnivelPositivoMetros.present
          ? data.desnivelPositivoMetros.value
          : this.desnivelPositivoMetros,
      desnivelNegativoMetros: data.desnivelNegativoMetros.present
          ? data.desnivelNegativoMetros.value
          : this.desnivelNegativoMetros,
      caloriasEstimadas: data.caloriasEstimadas.present
          ? data.caloriasEstimadas.value
          : this.caloriasEstimadas,
      estado: data.estado.present ? data.estado.value : this.estado,
      nota: data.nota.present ? data.nota.value : this.nota,
      fechaCreacion: data.fechaCreacion.present
          ? data.fechaCreacion.value
          : this.fechaCreacion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Actividad(')
          ..write('idActividad: $idActividad, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idTipo: $idTipo, ')
          ..write('fechaHoraInicio: $fechaHoraInicio, ')
          ..write('fechaHoraFin: $fechaHoraFin, ')
          ..write('distanciaMetros: $distanciaMetros, ')
          ..write('duracionSegundos: $duracionSegundos, ')
          ..write('velocidadPromedioMs: $velocidadPromedioMs, ')
          ..write('ritmoPromedioSegKm: $ritmoPromedioSegKm, ')
          ..write('desnivelPositivoMetros: $desnivelPositivoMetros, ')
          ..write('desnivelNegativoMetros: $desnivelNegativoMetros, ')
          ..write('caloriasEstimadas: $caloriasEstimadas, ')
          ..write('estado: $estado, ')
          ..write('nota: $nota, ')
          ..write('fechaCreacion: $fechaCreacion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idActividad,
    idUsuario,
    idTipo,
    fechaHoraInicio,
    fechaHoraFin,
    distanciaMetros,
    duracionSegundos,
    velocidadPromedioMs,
    ritmoPromedioSegKm,
    desnivelPositivoMetros,
    desnivelNegativoMetros,
    caloriasEstimadas,
    estado,
    nota,
    fechaCreacion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Actividad &&
          other.idActividad == this.idActividad &&
          other.idUsuario == this.idUsuario &&
          other.idTipo == this.idTipo &&
          other.fechaHoraInicio == this.fechaHoraInicio &&
          other.fechaHoraFin == this.fechaHoraFin &&
          other.distanciaMetros == this.distanciaMetros &&
          other.duracionSegundos == this.duracionSegundos &&
          other.velocidadPromedioMs == this.velocidadPromedioMs &&
          other.ritmoPromedioSegKm == this.ritmoPromedioSegKm &&
          other.desnivelPositivoMetros == this.desnivelPositivoMetros &&
          other.desnivelNegativoMetros == this.desnivelNegativoMetros &&
          other.caloriasEstimadas == this.caloriasEstimadas &&
          other.estado == this.estado &&
          other.nota == this.nota &&
          other.fechaCreacion == this.fechaCreacion);
}

class ActividadesCompanion extends UpdateCompanion<Actividad> {
  final Value<int> idActividad;
  final Value<int> idUsuario;
  final Value<int> idTipo;
  final Value<DateTime> fechaHoraInicio;
  final Value<DateTime> fechaHoraFin;
  final Value<int> distanciaMetros;
  final Value<int> duracionSegundos;
  final Value<double?> velocidadPromedioMs;
  final Value<int?> ritmoPromedioSegKm;
  final Value<int> desnivelPositivoMetros;
  final Value<int> desnivelNegativoMetros;
  final Value<int?> caloriasEstimadas;
  final Value<String> estado;
  final Value<String?> nota;
  final Value<DateTime> fechaCreacion;
  const ActividadesCompanion({
    this.idActividad = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.idTipo = const Value.absent(),
    this.fechaHoraInicio = const Value.absent(),
    this.fechaHoraFin = const Value.absent(),
    this.distanciaMetros = const Value.absent(),
    this.duracionSegundos = const Value.absent(),
    this.velocidadPromedioMs = const Value.absent(),
    this.ritmoPromedioSegKm = const Value.absent(),
    this.desnivelPositivoMetros = const Value.absent(),
    this.desnivelNegativoMetros = const Value.absent(),
    this.caloriasEstimadas = const Value.absent(),
    this.estado = const Value.absent(),
    this.nota = const Value.absent(),
    this.fechaCreacion = const Value.absent(),
  });
  ActividadesCompanion.insert({
    this.idActividad = const Value.absent(),
    required int idUsuario,
    required int idTipo,
    required DateTime fechaHoraInicio,
    required DateTime fechaHoraFin,
    required int distanciaMetros,
    required int duracionSegundos,
    this.velocidadPromedioMs = const Value.absent(),
    this.ritmoPromedioSegKm = const Value.absent(),
    this.desnivelPositivoMetros = const Value.absent(),
    this.desnivelNegativoMetros = const Value.absent(),
    this.caloriasEstimadas = const Value.absent(),
    this.estado = const Value.absent(),
    this.nota = const Value.absent(),
    this.fechaCreacion = const Value.absent(),
  }) : idUsuario = Value(idUsuario),
       idTipo = Value(idTipo),
       fechaHoraInicio = Value(fechaHoraInicio),
       fechaHoraFin = Value(fechaHoraFin),
       distanciaMetros = Value(distanciaMetros),
       duracionSegundos = Value(duracionSegundos);
  static Insertable<Actividad> custom({
    Expression<int>? idActividad,
    Expression<int>? idUsuario,
    Expression<int>? idTipo,
    Expression<DateTime>? fechaHoraInicio,
    Expression<DateTime>? fechaHoraFin,
    Expression<int>? distanciaMetros,
    Expression<int>? duracionSegundos,
    Expression<double>? velocidadPromedioMs,
    Expression<int>? ritmoPromedioSegKm,
    Expression<int>? desnivelPositivoMetros,
    Expression<int>? desnivelNegativoMetros,
    Expression<int>? caloriasEstimadas,
    Expression<String>? estado,
    Expression<String>? nota,
    Expression<DateTime>? fechaCreacion,
  }) {
    return RawValuesInsertable({
      if (idActividad != null) 'id_actividad': idActividad,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (idTipo != null) 'id_tipo': idTipo,
      if (fechaHoraInicio != null) 'fecha_hora_inicio': fechaHoraInicio,
      if (fechaHoraFin != null) 'fecha_hora_fin': fechaHoraFin,
      if (distanciaMetros != null) 'distancia_metros': distanciaMetros,
      if (duracionSegundos != null) 'duracion_segundos': duracionSegundos,
      if (velocidadPromedioMs != null)
        'velocidad_promedio_ms': velocidadPromedioMs,
      if (ritmoPromedioSegKm != null)
        'ritmo_promedio_seg_km': ritmoPromedioSegKm,
      if (desnivelPositivoMetros != null)
        'desnivel_positivo_metros': desnivelPositivoMetros,
      if (desnivelNegativoMetros != null)
        'desnivel_negativo_metros': desnivelNegativoMetros,
      if (caloriasEstimadas != null) 'calorias_estimadas': caloriasEstimadas,
      if (estado != null) 'estado': estado,
      if (nota != null) 'nota': nota,
      if (fechaCreacion != null) 'fecha_creacion': fechaCreacion,
    });
  }

  ActividadesCompanion copyWith({
    Value<int>? idActividad,
    Value<int>? idUsuario,
    Value<int>? idTipo,
    Value<DateTime>? fechaHoraInicio,
    Value<DateTime>? fechaHoraFin,
    Value<int>? distanciaMetros,
    Value<int>? duracionSegundos,
    Value<double?>? velocidadPromedioMs,
    Value<int?>? ritmoPromedioSegKm,
    Value<int>? desnivelPositivoMetros,
    Value<int>? desnivelNegativoMetros,
    Value<int?>? caloriasEstimadas,
    Value<String>? estado,
    Value<String?>? nota,
    Value<DateTime>? fechaCreacion,
  }) {
    return ActividadesCompanion(
      idActividad: idActividad ?? this.idActividad,
      idUsuario: idUsuario ?? this.idUsuario,
      idTipo: idTipo ?? this.idTipo,
      fechaHoraInicio: fechaHoraInicio ?? this.fechaHoraInicio,
      fechaHoraFin: fechaHoraFin ?? this.fechaHoraFin,
      distanciaMetros: distanciaMetros ?? this.distanciaMetros,
      duracionSegundos: duracionSegundos ?? this.duracionSegundos,
      velocidadPromedioMs: velocidadPromedioMs ?? this.velocidadPromedioMs,
      ritmoPromedioSegKm: ritmoPromedioSegKm ?? this.ritmoPromedioSegKm,
      desnivelPositivoMetros:
          desnivelPositivoMetros ?? this.desnivelPositivoMetros,
      desnivelNegativoMetros:
          desnivelNegativoMetros ?? this.desnivelNegativoMetros,
      caloriasEstimadas: caloriasEstimadas ?? this.caloriasEstimadas,
      estado: estado ?? this.estado,
      nota: nota ?? this.nota,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idActividad.present) {
      map['id_actividad'] = Variable<int>(idActividad.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<int>(idUsuario.value);
    }
    if (idTipo.present) {
      map['id_tipo'] = Variable<int>(idTipo.value);
    }
    if (fechaHoraInicio.present) {
      map['fecha_hora_inicio'] = Variable<DateTime>(fechaHoraInicio.value);
    }
    if (fechaHoraFin.present) {
      map['fecha_hora_fin'] = Variable<DateTime>(fechaHoraFin.value);
    }
    if (distanciaMetros.present) {
      map['distancia_metros'] = Variable<int>(distanciaMetros.value);
    }
    if (duracionSegundos.present) {
      map['duracion_segundos'] = Variable<int>(duracionSegundos.value);
    }
    if (velocidadPromedioMs.present) {
      map['velocidad_promedio_ms'] = Variable<double>(
        velocidadPromedioMs.value,
      );
    }
    if (ritmoPromedioSegKm.present) {
      map['ritmo_promedio_seg_km'] = Variable<int>(ritmoPromedioSegKm.value);
    }
    if (desnivelPositivoMetros.present) {
      map['desnivel_positivo_metros'] = Variable<int>(
        desnivelPositivoMetros.value,
      );
    }
    if (desnivelNegativoMetros.present) {
      map['desnivel_negativo_metros'] = Variable<int>(
        desnivelNegativoMetros.value,
      );
    }
    if (caloriasEstimadas.present) {
      map['calorias_estimadas'] = Variable<int>(caloriasEstimadas.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (nota.present) {
      map['nota'] = Variable<String>(nota.value);
    }
    if (fechaCreacion.present) {
      map['fecha_creacion'] = Variable<DateTime>(fechaCreacion.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActividadesCompanion(')
          ..write('idActividad: $idActividad, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('idTipo: $idTipo, ')
          ..write('fechaHoraInicio: $fechaHoraInicio, ')
          ..write('fechaHoraFin: $fechaHoraFin, ')
          ..write('distanciaMetros: $distanciaMetros, ')
          ..write('duracionSegundos: $duracionSegundos, ')
          ..write('velocidadPromedioMs: $velocidadPromedioMs, ')
          ..write('ritmoPromedioSegKm: $ritmoPromedioSegKm, ')
          ..write('desnivelPositivoMetros: $desnivelPositivoMetros, ')
          ..write('desnivelNegativoMetros: $desnivelNegativoMetros, ')
          ..write('caloriasEstimadas: $caloriasEstimadas, ')
          ..write('estado: $estado, ')
          ..write('nota: $nota, ')
          ..write('fechaCreacion: $fechaCreacion')
          ..write(')'))
        .toString();
  }
}

class $PuntoRutasTable extends PuntoRutas
    with TableInfo<$PuntoRutasTable, PuntoRuta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PuntoRutasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idPuntoMeta = const VerificationMeta(
    'idPunto',
  );
  @override
  late final GeneratedColumn<int> idPunto = GeneratedColumn<int>(
    'id_punto',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idActividadMeta = const VerificationMeta(
    'idActividad',
  );
  @override
  late final GeneratedColumn<int> idActividad = GeneratedColumn<int>(
    'id_actividad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES actividades (id_actividad) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _latitudMeta = const VerificationMeta(
    'latitud',
  );
  @override
  late final GeneratedColumn<double> latitud = GeneratedColumn<double>(
    'latitud',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudMeta = const VerificationMeta(
    'longitud',
  );
  @override
  late final GeneratedColumn<double> longitud = GeneratedColumn<double>(
    'longitud',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _altitudMetrosMeta = const VerificationMeta(
    'altitudMetros',
  );
  @override
  late final GeneratedColumn<double> altitudMetros = GeneratedColumn<double>(
    'altitud_metros',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timestampRelativoSegMeta =
      const VerificationMeta('timestampRelativoSeg');
  @override
  late final GeneratedColumn<int> timestampRelativoSeg = GeneratedColumn<int>(
    'timestamp_relativo_seg',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _velocidadInstantaneaMsMeta =
      const VerificationMeta('velocidadInstantaneaMs');
  @override
  late final GeneratedColumn<double> velocidadInstantaneaMs =
      GeneratedColumn<double>(
        'velocidad_instantanea_ms',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _distanciaDesdeInicioMetrosMeta =
      const VerificationMeta('distanciaDesdeInicioMetros');
  @override
  late final GeneratedColumn<int> distanciaDesdeInicioMetros =
      GeneratedColumn<int>(
        'distancia_desde_inicio_metros',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _frecuenciaCardiacaMeta =
      const VerificationMeta('frecuenciaCardiaca');
  @override
  late final GeneratedColumn<int> frecuenciaCardiaca = GeneratedColumn<int>(
    'frecuencia_cardiaca',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    idPunto,
    idActividad,
    latitud,
    longitud,
    altitudMetros,
    timestampRelativoSeg,
    velocidadInstantaneaMs,
    distanciaDesdeInicioMetros,
    frecuenciaCardiaca,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'punto_rutas';
  @override
  VerificationContext validateIntegrity(
    Insertable<PuntoRuta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_punto')) {
      context.handle(
        _idPuntoMeta,
        idPunto.isAcceptableOrUnknown(data['id_punto']!, _idPuntoMeta),
      );
    }
    if (data.containsKey('id_actividad')) {
      context.handle(
        _idActividadMeta,
        idActividad.isAcceptableOrUnknown(
          data['id_actividad']!,
          _idActividadMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idActividadMeta);
    }
    if (data.containsKey('latitud')) {
      context.handle(
        _latitudMeta,
        latitud.isAcceptableOrUnknown(data['latitud']!, _latitudMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudMeta);
    }
    if (data.containsKey('longitud')) {
      context.handle(
        _longitudMeta,
        longitud.isAcceptableOrUnknown(data['longitud']!, _longitudMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudMeta);
    }
    if (data.containsKey('altitud_metros')) {
      context.handle(
        _altitudMetrosMeta,
        altitudMetros.isAcceptableOrUnknown(
          data['altitud_metros']!,
          _altitudMetrosMeta,
        ),
      );
    }
    if (data.containsKey('timestamp_relativo_seg')) {
      context.handle(
        _timestampRelativoSegMeta,
        timestampRelativoSeg.isAcceptableOrUnknown(
          data['timestamp_relativo_seg']!,
          _timestampRelativoSegMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampRelativoSegMeta);
    }
    if (data.containsKey('velocidad_instantanea_ms')) {
      context.handle(
        _velocidadInstantaneaMsMeta,
        velocidadInstantaneaMs.isAcceptableOrUnknown(
          data['velocidad_instantanea_ms']!,
          _velocidadInstantaneaMsMeta,
        ),
      );
    }
    if (data.containsKey('distancia_desde_inicio_metros')) {
      context.handle(
        _distanciaDesdeInicioMetrosMeta,
        distanciaDesdeInicioMetros.isAcceptableOrUnknown(
          data['distancia_desde_inicio_metros']!,
          _distanciaDesdeInicioMetrosMeta,
        ),
      );
    }
    if (data.containsKey('frecuencia_cardiaca')) {
      context.handle(
        _frecuenciaCardiacaMeta,
        frecuenciaCardiaca.isAcceptableOrUnknown(
          data['frecuencia_cardiaca']!,
          _frecuenciaCardiacaMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idPunto};
  @override
  PuntoRuta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PuntoRuta(
      idPunto: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_punto'],
      )!,
      idActividad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_actividad'],
      )!,
      latitud: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitud'],
      )!,
      longitud: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitud'],
      )!,
      altitudMetros: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}altitud_metros'],
      ),
      timestampRelativoSeg: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_relativo_seg'],
      )!,
      velocidadInstantaneaMs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}velocidad_instantanea_ms'],
      ),
      distanciaDesdeInicioMetros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distancia_desde_inicio_metros'],
      ),
      frecuenciaCardiaca: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}frecuencia_cardiaca'],
      ),
    );
  }

  @override
  $PuntoRutasTable createAlias(String alias) {
    return $PuntoRutasTable(attachedDatabase, alias);
  }
}

class PuntoRuta extends DataClass implements Insertable<PuntoRuta> {
  final int idPunto;
  final int idActividad;
  final double latitud;
  final double longitud;
  final double? altitudMetros;
  final int timestampRelativoSeg;
  final double? velocidadInstantaneaMs;
  final int? distanciaDesdeInicioMetros;
  final int? frecuenciaCardiaca;
  const PuntoRuta({
    required this.idPunto,
    required this.idActividad,
    required this.latitud,
    required this.longitud,
    this.altitudMetros,
    required this.timestampRelativoSeg,
    this.velocidadInstantaneaMs,
    this.distanciaDesdeInicioMetros,
    this.frecuenciaCardiaca,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_punto'] = Variable<int>(idPunto);
    map['id_actividad'] = Variable<int>(idActividad);
    map['latitud'] = Variable<double>(latitud);
    map['longitud'] = Variable<double>(longitud);
    if (!nullToAbsent || altitudMetros != null) {
      map['altitud_metros'] = Variable<double>(altitudMetros);
    }
    map['timestamp_relativo_seg'] = Variable<int>(timestampRelativoSeg);
    if (!nullToAbsent || velocidadInstantaneaMs != null) {
      map['velocidad_instantanea_ms'] = Variable<double>(
        velocidadInstantaneaMs,
      );
    }
    if (!nullToAbsent || distanciaDesdeInicioMetros != null) {
      map['distancia_desde_inicio_metros'] = Variable<int>(
        distanciaDesdeInicioMetros,
      );
    }
    if (!nullToAbsent || frecuenciaCardiaca != null) {
      map['frecuencia_cardiaca'] = Variable<int>(frecuenciaCardiaca);
    }
    return map;
  }

  PuntoRutasCompanion toCompanion(bool nullToAbsent) {
    return PuntoRutasCompanion(
      idPunto: Value(idPunto),
      idActividad: Value(idActividad),
      latitud: Value(latitud),
      longitud: Value(longitud),
      altitudMetros: altitudMetros == null && nullToAbsent
          ? const Value.absent()
          : Value(altitudMetros),
      timestampRelativoSeg: Value(timestampRelativoSeg),
      velocidadInstantaneaMs: velocidadInstantaneaMs == null && nullToAbsent
          ? const Value.absent()
          : Value(velocidadInstantaneaMs),
      distanciaDesdeInicioMetros:
          distanciaDesdeInicioMetros == null && nullToAbsent
          ? const Value.absent()
          : Value(distanciaDesdeInicioMetros),
      frecuenciaCardiaca: frecuenciaCardiaca == null && nullToAbsent
          ? const Value.absent()
          : Value(frecuenciaCardiaca),
    );
  }

  factory PuntoRuta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PuntoRuta(
      idPunto: serializer.fromJson<int>(json['idPunto']),
      idActividad: serializer.fromJson<int>(json['idActividad']),
      latitud: serializer.fromJson<double>(json['latitud']),
      longitud: serializer.fromJson<double>(json['longitud']),
      altitudMetros: serializer.fromJson<double?>(json['altitudMetros']),
      timestampRelativoSeg: serializer.fromJson<int>(
        json['timestampRelativoSeg'],
      ),
      velocidadInstantaneaMs: serializer.fromJson<double?>(
        json['velocidadInstantaneaMs'],
      ),
      distanciaDesdeInicioMetros: serializer.fromJson<int?>(
        json['distanciaDesdeInicioMetros'],
      ),
      frecuenciaCardiaca: serializer.fromJson<int?>(json['frecuenciaCardiaca']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idPunto': serializer.toJson<int>(idPunto),
      'idActividad': serializer.toJson<int>(idActividad),
      'latitud': serializer.toJson<double>(latitud),
      'longitud': serializer.toJson<double>(longitud),
      'altitudMetros': serializer.toJson<double?>(altitudMetros),
      'timestampRelativoSeg': serializer.toJson<int>(timestampRelativoSeg),
      'velocidadInstantaneaMs': serializer.toJson<double?>(
        velocidadInstantaneaMs,
      ),
      'distanciaDesdeInicioMetros': serializer.toJson<int?>(
        distanciaDesdeInicioMetros,
      ),
      'frecuenciaCardiaca': serializer.toJson<int?>(frecuenciaCardiaca),
    };
  }

  PuntoRuta copyWith({
    int? idPunto,
    int? idActividad,
    double? latitud,
    double? longitud,
    Value<double?> altitudMetros = const Value.absent(),
    int? timestampRelativoSeg,
    Value<double?> velocidadInstantaneaMs = const Value.absent(),
    Value<int?> distanciaDesdeInicioMetros = const Value.absent(),
    Value<int?> frecuenciaCardiaca = const Value.absent(),
  }) => PuntoRuta(
    idPunto: idPunto ?? this.idPunto,
    idActividad: idActividad ?? this.idActividad,
    latitud: latitud ?? this.latitud,
    longitud: longitud ?? this.longitud,
    altitudMetros: altitudMetros.present
        ? altitudMetros.value
        : this.altitudMetros,
    timestampRelativoSeg: timestampRelativoSeg ?? this.timestampRelativoSeg,
    velocidadInstantaneaMs: velocidadInstantaneaMs.present
        ? velocidadInstantaneaMs.value
        : this.velocidadInstantaneaMs,
    distanciaDesdeInicioMetros: distanciaDesdeInicioMetros.present
        ? distanciaDesdeInicioMetros.value
        : this.distanciaDesdeInicioMetros,
    frecuenciaCardiaca: frecuenciaCardiaca.present
        ? frecuenciaCardiaca.value
        : this.frecuenciaCardiaca,
  );
  PuntoRuta copyWithCompanion(PuntoRutasCompanion data) {
    return PuntoRuta(
      idPunto: data.idPunto.present ? data.idPunto.value : this.idPunto,
      idActividad: data.idActividad.present
          ? data.idActividad.value
          : this.idActividad,
      latitud: data.latitud.present ? data.latitud.value : this.latitud,
      longitud: data.longitud.present ? data.longitud.value : this.longitud,
      altitudMetros: data.altitudMetros.present
          ? data.altitudMetros.value
          : this.altitudMetros,
      timestampRelativoSeg: data.timestampRelativoSeg.present
          ? data.timestampRelativoSeg.value
          : this.timestampRelativoSeg,
      velocidadInstantaneaMs: data.velocidadInstantaneaMs.present
          ? data.velocidadInstantaneaMs.value
          : this.velocidadInstantaneaMs,
      distanciaDesdeInicioMetros: data.distanciaDesdeInicioMetros.present
          ? data.distanciaDesdeInicioMetros.value
          : this.distanciaDesdeInicioMetros,
      frecuenciaCardiaca: data.frecuenciaCardiaca.present
          ? data.frecuenciaCardiaca.value
          : this.frecuenciaCardiaca,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PuntoRuta(')
          ..write('idPunto: $idPunto, ')
          ..write('idActividad: $idActividad, ')
          ..write('latitud: $latitud, ')
          ..write('longitud: $longitud, ')
          ..write('altitudMetros: $altitudMetros, ')
          ..write('timestampRelativoSeg: $timestampRelativoSeg, ')
          ..write('velocidadInstantaneaMs: $velocidadInstantaneaMs, ')
          ..write('distanciaDesdeInicioMetros: $distanciaDesdeInicioMetros, ')
          ..write('frecuenciaCardiaca: $frecuenciaCardiaca')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idPunto,
    idActividad,
    latitud,
    longitud,
    altitudMetros,
    timestampRelativoSeg,
    velocidadInstantaneaMs,
    distanciaDesdeInicioMetros,
    frecuenciaCardiaca,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PuntoRuta &&
          other.idPunto == this.idPunto &&
          other.idActividad == this.idActividad &&
          other.latitud == this.latitud &&
          other.longitud == this.longitud &&
          other.altitudMetros == this.altitudMetros &&
          other.timestampRelativoSeg == this.timestampRelativoSeg &&
          other.velocidadInstantaneaMs == this.velocidadInstantaneaMs &&
          other.distanciaDesdeInicioMetros == this.distanciaDesdeInicioMetros &&
          other.frecuenciaCardiaca == this.frecuenciaCardiaca);
}

class PuntoRutasCompanion extends UpdateCompanion<PuntoRuta> {
  final Value<int> idPunto;
  final Value<int> idActividad;
  final Value<double> latitud;
  final Value<double> longitud;
  final Value<double?> altitudMetros;
  final Value<int> timestampRelativoSeg;
  final Value<double?> velocidadInstantaneaMs;
  final Value<int?> distanciaDesdeInicioMetros;
  final Value<int?> frecuenciaCardiaca;
  const PuntoRutasCompanion({
    this.idPunto = const Value.absent(),
    this.idActividad = const Value.absent(),
    this.latitud = const Value.absent(),
    this.longitud = const Value.absent(),
    this.altitudMetros = const Value.absent(),
    this.timestampRelativoSeg = const Value.absent(),
    this.velocidadInstantaneaMs = const Value.absent(),
    this.distanciaDesdeInicioMetros = const Value.absent(),
    this.frecuenciaCardiaca = const Value.absent(),
  });
  PuntoRutasCompanion.insert({
    this.idPunto = const Value.absent(),
    required int idActividad,
    required double latitud,
    required double longitud,
    this.altitudMetros = const Value.absent(),
    required int timestampRelativoSeg,
    this.velocidadInstantaneaMs = const Value.absent(),
    this.distanciaDesdeInicioMetros = const Value.absent(),
    this.frecuenciaCardiaca = const Value.absent(),
  }) : idActividad = Value(idActividad),
       latitud = Value(latitud),
       longitud = Value(longitud),
       timestampRelativoSeg = Value(timestampRelativoSeg);
  static Insertable<PuntoRuta> custom({
    Expression<int>? idPunto,
    Expression<int>? idActividad,
    Expression<double>? latitud,
    Expression<double>? longitud,
    Expression<double>? altitudMetros,
    Expression<int>? timestampRelativoSeg,
    Expression<double>? velocidadInstantaneaMs,
    Expression<int>? distanciaDesdeInicioMetros,
    Expression<int>? frecuenciaCardiaca,
  }) {
    return RawValuesInsertable({
      if (idPunto != null) 'id_punto': idPunto,
      if (idActividad != null) 'id_actividad': idActividad,
      if (latitud != null) 'latitud': latitud,
      if (longitud != null) 'longitud': longitud,
      if (altitudMetros != null) 'altitud_metros': altitudMetros,
      if (timestampRelativoSeg != null)
        'timestamp_relativo_seg': timestampRelativoSeg,
      if (velocidadInstantaneaMs != null)
        'velocidad_instantanea_ms': velocidadInstantaneaMs,
      if (distanciaDesdeInicioMetros != null)
        'distancia_desde_inicio_metros': distanciaDesdeInicioMetros,
      if (frecuenciaCardiaca != null) 'frecuencia_cardiaca': frecuenciaCardiaca,
    });
  }

  PuntoRutasCompanion copyWith({
    Value<int>? idPunto,
    Value<int>? idActividad,
    Value<double>? latitud,
    Value<double>? longitud,
    Value<double?>? altitudMetros,
    Value<int>? timestampRelativoSeg,
    Value<double?>? velocidadInstantaneaMs,
    Value<int?>? distanciaDesdeInicioMetros,
    Value<int?>? frecuenciaCardiaca,
  }) {
    return PuntoRutasCompanion(
      idPunto: idPunto ?? this.idPunto,
      idActividad: idActividad ?? this.idActividad,
      latitud: latitud ?? this.latitud,
      longitud: longitud ?? this.longitud,
      altitudMetros: altitudMetros ?? this.altitudMetros,
      timestampRelativoSeg: timestampRelativoSeg ?? this.timestampRelativoSeg,
      velocidadInstantaneaMs:
          velocidadInstantaneaMs ?? this.velocidadInstantaneaMs,
      distanciaDesdeInicioMetros:
          distanciaDesdeInicioMetros ?? this.distanciaDesdeInicioMetros,
      frecuenciaCardiaca: frecuenciaCardiaca ?? this.frecuenciaCardiaca,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idPunto.present) {
      map['id_punto'] = Variable<int>(idPunto.value);
    }
    if (idActividad.present) {
      map['id_actividad'] = Variable<int>(idActividad.value);
    }
    if (latitud.present) {
      map['latitud'] = Variable<double>(latitud.value);
    }
    if (longitud.present) {
      map['longitud'] = Variable<double>(longitud.value);
    }
    if (altitudMetros.present) {
      map['altitud_metros'] = Variable<double>(altitudMetros.value);
    }
    if (timestampRelativoSeg.present) {
      map['timestamp_relativo_seg'] = Variable<int>(timestampRelativoSeg.value);
    }
    if (velocidadInstantaneaMs.present) {
      map['velocidad_instantanea_ms'] = Variable<double>(
        velocidadInstantaneaMs.value,
      );
    }
    if (distanciaDesdeInicioMetros.present) {
      map['distancia_desde_inicio_metros'] = Variable<int>(
        distanciaDesdeInicioMetros.value,
      );
    }
    if (frecuenciaCardiaca.present) {
      map['frecuencia_cardiaca'] = Variable<int>(frecuenciaCardiaca.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PuntoRutasCompanion(')
          ..write('idPunto: $idPunto, ')
          ..write('idActividad: $idActividad, ')
          ..write('latitud: $latitud, ')
          ..write('longitud: $longitud, ')
          ..write('altitudMetros: $altitudMetros, ')
          ..write('timestampRelativoSeg: $timestampRelativoSeg, ')
          ..write('velocidadInstantaneaMs: $velocidadInstantaneaMs, ')
          ..write('distanciaDesdeInicioMetros: $distanciaDesdeInicioMetros, ')
          ..write('frecuenciaCardiaca: $frecuenciaCardiaca')
          ..write(')'))
        .toString();
  }
}

class $AnalisisRendimientosTable extends AnalisisRendimientos
    with TableInfo<$AnalisisRendimientosTable, AnalisisRendimiento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnalisisRendimientosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idAnalisisMeta = const VerificationMeta(
    'idAnalisis',
  );
  @override
  late final GeneratedColumn<int> idAnalisis = GeneratedColumn<int>(
    'id_analisis',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<int> idUsuario = GeneratedColumn<int>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id_usuario) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _periodoMeta = const VerificationMeta(
    'periodo',
  );
  @override
  late final GeneratedColumn<DateTime> periodo = GeneratedColumn<DateTime>(
    'periodo',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalKmMeta = const VerificationMeta(
    'totalKm',
  );
  @override
  late final GeneratedColumn<double> totalKm = GeneratedColumn<double>(
    'total_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _totalActividadesMeta = const VerificationMeta(
    'totalActividades',
  );
  @override
  late final GeneratedColumn<int> totalActividades = GeneratedColumn<int>(
    'total_actividades',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalTiempoSegundosMeta =
      const VerificationMeta('totalTiempoSegundos');
  @override
  late final GeneratedColumn<int> totalTiempoSegundos = GeneratedColumn<int>(
    'total_tiempo_segundos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _promedioVelocidadMsMeta =
      const VerificationMeta('promedioVelocidadMs');
  @override
  late final GeneratedColumn<double> promedioVelocidadMs =
      GeneratedColumn<double>(
        'promedio_velocidad_ms',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _totalCaloriasMeta = const VerificationMeta(
    'totalCalorias',
  );
  @override
  late final GeneratedColumn<int> totalCalorias = GeneratedColumn<int>(
    'total_calorias',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _tipoActividadMasRealizadaMeta =
      const VerificationMeta('tipoActividadMasRealizada');
  @override
  late final GeneratedColumn<int> tipoActividadMasRealizada =
      GeneratedColumn<int>(
        'tipo_actividad_mas_realizada',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES tipo_actividades (id_tipo)',
        ),
      );
  static const VerificationMeta _mejorDistanciaKmMeta = const VerificationMeta(
    'mejorDistanciaKm',
  );
  @override
  late final GeneratedColumn<double> mejorDistanciaKm = GeneratedColumn<double>(
    'mejor_distancia_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _fechaActualizacionMeta =
      const VerificationMeta('fechaActualizacion');
  @override
  late final GeneratedColumn<DateTime> fechaActualizacion =
      GeneratedColumn<DateTime>(
        'fecha_actualizacion',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  @override
  List<GeneratedColumn> get $columns => [
    idAnalisis,
    idUsuario,
    periodo,
    totalKm,
    totalActividades,
    totalTiempoSegundos,
    promedioVelocidadMs,
    totalCalorias,
    tipoActividadMasRealizada,
    mejorDistanciaKm,
    fechaActualizacion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'analisis_rendimientos';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnalisisRendimiento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_analisis')) {
      context.handle(
        _idAnalisisMeta,
        idAnalisis.isAcceptableOrUnknown(data['id_analisis']!, _idAnalisisMeta),
      );
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('periodo')) {
      context.handle(
        _periodoMeta,
        periodo.isAcceptableOrUnknown(data['periodo']!, _periodoMeta),
      );
    } else if (isInserting) {
      context.missing(_periodoMeta);
    }
    if (data.containsKey('total_km')) {
      context.handle(
        _totalKmMeta,
        totalKm.isAcceptableOrUnknown(data['total_km']!, _totalKmMeta),
      );
    }
    if (data.containsKey('total_actividades')) {
      context.handle(
        _totalActividadesMeta,
        totalActividades.isAcceptableOrUnknown(
          data['total_actividades']!,
          _totalActividadesMeta,
        ),
      );
    }
    if (data.containsKey('total_tiempo_segundos')) {
      context.handle(
        _totalTiempoSegundosMeta,
        totalTiempoSegundos.isAcceptableOrUnknown(
          data['total_tiempo_segundos']!,
          _totalTiempoSegundosMeta,
        ),
      );
    }
    if (data.containsKey('promedio_velocidad_ms')) {
      context.handle(
        _promedioVelocidadMsMeta,
        promedioVelocidadMs.isAcceptableOrUnknown(
          data['promedio_velocidad_ms']!,
          _promedioVelocidadMsMeta,
        ),
      );
    }
    if (data.containsKey('total_calorias')) {
      context.handle(
        _totalCaloriasMeta,
        totalCalorias.isAcceptableOrUnknown(
          data['total_calorias']!,
          _totalCaloriasMeta,
        ),
      );
    }
    if (data.containsKey('tipo_actividad_mas_realizada')) {
      context.handle(
        _tipoActividadMasRealizadaMeta,
        tipoActividadMasRealizada.isAcceptableOrUnknown(
          data['tipo_actividad_mas_realizada']!,
          _tipoActividadMasRealizadaMeta,
        ),
      );
    }
    if (data.containsKey('mejor_distancia_km')) {
      context.handle(
        _mejorDistanciaKmMeta,
        mejorDistanciaKm.isAcceptableOrUnknown(
          data['mejor_distancia_km']!,
          _mejorDistanciaKmMeta,
        ),
      );
    }
    if (data.containsKey('fecha_actualizacion')) {
      context.handle(
        _fechaActualizacionMeta,
        fechaActualizacion.isAcceptableOrUnknown(
          data['fecha_actualizacion']!,
          _fechaActualizacionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idAnalisis};
  @override
  AnalisisRendimiento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnalisisRendimiento(
      idAnalisis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_analisis'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_usuario'],
      )!,
      periodo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}periodo'],
      )!,
      totalKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_km'],
      )!,
      totalActividades: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_actividades'],
      )!,
      totalTiempoSegundos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_tiempo_segundos'],
      )!,
      promedioVelocidadMs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}promedio_velocidad_ms'],
      ),
      totalCalorias: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_calorias'],
      )!,
      tipoActividadMasRealizada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tipo_actividad_mas_realizada'],
      ),
      mejorDistanciaKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}mejor_distancia_km'],
      )!,
      fechaActualizacion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_actualizacion'],
      )!,
    );
  }

  @override
  $AnalisisRendimientosTable createAlias(String alias) {
    return $AnalisisRendimientosTable(attachedDatabase, alias);
  }
}

class AnalisisRendimiento extends DataClass
    implements Insertable<AnalisisRendimiento> {
  final int idAnalisis;
  final int idUsuario;
  final DateTime periodo;
  final double totalKm;
  final int totalActividades;
  final int totalTiempoSegundos;
  final double? promedioVelocidadMs;
  final int totalCalorias;
  final int? tipoActividadMasRealizada;
  final double mejorDistanciaKm;
  final DateTime fechaActualizacion;
  const AnalisisRendimiento({
    required this.idAnalisis,
    required this.idUsuario,
    required this.periodo,
    required this.totalKm,
    required this.totalActividades,
    required this.totalTiempoSegundos,
    this.promedioVelocidadMs,
    required this.totalCalorias,
    this.tipoActividadMasRealizada,
    required this.mejorDistanciaKm,
    required this.fechaActualizacion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_analisis'] = Variable<int>(idAnalisis);
    map['id_usuario'] = Variable<int>(idUsuario);
    map['periodo'] = Variable<DateTime>(periodo);
    map['total_km'] = Variable<double>(totalKm);
    map['total_actividades'] = Variable<int>(totalActividades);
    map['total_tiempo_segundos'] = Variable<int>(totalTiempoSegundos);
    if (!nullToAbsent || promedioVelocidadMs != null) {
      map['promedio_velocidad_ms'] = Variable<double>(promedioVelocidadMs);
    }
    map['total_calorias'] = Variable<int>(totalCalorias);
    if (!nullToAbsent || tipoActividadMasRealizada != null) {
      map['tipo_actividad_mas_realizada'] = Variable<int>(
        tipoActividadMasRealizada,
      );
    }
    map['mejor_distancia_km'] = Variable<double>(mejorDistanciaKm);
    map['fecha_actualizacion'] = Variable<DateTime>(fechaActualizacion);
    return map;
  }

  AnalisisRendimientosCompanion toCompanion(bool nullToAbsent) {
    return AnalisisRendimientosCompanion(
      idAnalisis: Value(idAnalisis),
      idUsuario: Value(idUsuario),
      periodo: Value(periodo),
      totalKm: Value(totalKm),
      totalActividades: Value(totalActividades),
      totalTiempoSegundos: Value(totalTiempoSegundos),
      promedioVelocidadMs: promedioVelocidadMs == null && nullToAbsent
          ? const Value.absent()
          : Value(promedioVelocidadMs),
      totalCalorias: Value(totalCalorias),
      tipoActividadMasRealizada:
          tipoActividadMasRealizada == null && nullToAbsent
          ? const Value.absent()
          : Value(tipoActividadMasRealizada),
      mejorDistanciaKm: Value(mejorDistanciaKm),
      fechaActualizacion: Value(fechaActualizacion),
    );
  }

  factory AnalisisRendimiento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnalisisRendimiento(
      idAnalisis: serializer.fromJson<int>(json['idAnalisis']),
      idUsuario: serializer.fromJson<int>(json['idUsuario']),
      periodo: serializer.fromJson<DateTime>(json['periodo']),
      totalKm: serializer.fromJson<double>(json['totalKm']),
      totalActividades: serializer.fromJson<int>(json['totalActividades']),
      totalTiempoSegundos: serializer.fromJson<int>(
        json['totalTiempoSegundos'],
      ),
      promedioVelocidadMs: serializer.fromJson<double?>(
        json['promedioVelocidadMs'],
      ),
      totalCalorias: serializer.fromJson<int>(json['totalCalorias']),
      tipoActividadMasRealizada: serializer.fromJson<int?>(
        json['tipoActividadMasRealizada'],
      ),
      mejorDistanciaKm: serializer.fromJson<double>(json['mejorDistanciaKm']),
      fechaActualizacion: serializer.fromJson<DateTime>(
        json['fechaActualizacion'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idAnalisis': serializer.toJson<int>(idAnalisis),
      'idUsuario': serializer.toJson<int>(idUsuario),
      'periodo': serializer.toJson<DateTime>(periodo),
      'totalKm': serializer.toJson<double>(totalKm),
      'totalActividades': serializer.toJson<int>(totalActividades),
      'totalTiempoSegundos': serializer.toJson<int>(totalTiempoSegundos),
      'promedioVelocidadMs': serializer.toJson<double?>(promedioVelocidadMs),
      'totalCalorias': serializer.toJson<int>(totalCalorias),
      'tipoActividadMasRealizada': serializer.toJson<int?>(
        tipoActividadMasRealizada,
      ),
      'mejorDistanciaKm': serializer.toJson<double>(mejorDistanciaKm),
      'fechaActualizacion': serializer.toJson<DateTime>(fechaActualizacion),
    };
  }

  AnalisisRendimiento copyWith({
    int? idAnalisis,
    int? idUsuario,
    DateTime? periodo,
    double? totalKm,
    int? totalActividades,
    int? totalTiempoSegundos,
    Value<double?> promedioVelocidadMs = const Value.absent(),
    int? totalCalorias,
    Value<int?> tipoActividadMasRealizada = const Value.absent(),
    double? mejorDistanciaKm,
    DateTime? fechaActualizacion,
  }) => AnalisisRendimiento(
    idAnalisis: idAnalisis ?? this.idAnalisis,
    idUsuario: idUsuario ?? this.idUsuario,
    periodo: periodo ?? this.periodo,
    totalKm: totalKm ?? this.totalKm,
    totalActividades: totalActividades ?? this.totalActividades,
    totalTiempoSegundos: totalTiempoSegundos ?? this.totalTiempoSegundos,
    promedioVelocidadMs: promedioVelocidadMs.present
        ? promedioVelocidadMs.value
        : this.promedioVelocidadMs,
    totalCalorias: totalCalorias ?? this.totalCalorias,
    tipoActividadMasRealizada: tipoActividadMasRealizada.present
        ? tipoActividadMasRealizada.value
        : this.tipoActividadMasRealizada,
    mejorDistanciaKm: mejorDistanciaKm ?? this.mejorDistanciaKm,
    fechaActualizacion: fechaActualizacion ?? this.fechaActualizacion,
  );
  AnalisisRendimiento copyWithCompanion(AnalisisRendimientosCompanion data) {
    return AnalisisRendimiento(
      idAnalisis: data.idAnalisis.present
          ? data.idAnalisis.value
          : this.idAnalisis,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      periodo: data.periodo.present ? data.periodo.value : this.periodo,
      totalKm: data.totalKm.present ? data.totalKm.value : this.totalKm,
      totalActividades: data.totalActividades.present
          ? data.totalActividades.value
          : this.totalActividades,
      totalTiempoSegundos: data.totalTiempoSegundos.present
          ? data.totalTiempoSegundos.value
          : this.totalTiempoSegundos,
      promedioVelocidadMs: data.promedioVelocidadMs.present
          ? data.promedioVelocidadMs.value
          : this.promedioVelocidadMs,
      totalCalorias: data.totalCalorias.present
          ? data.totalCalorias.value
          : this.totalCalorias,
      tipoActividadMasRealizada: data.tipoActividadMasRealizada.present
          ? data.tipoActividadMasRealizada.value
          : this.tipoActividadMasRealizada,
      mejorDistanciaKm: data.mejorDistanciaKm.present
          ? data.mejorDistanciaKm.value
          : this.mejorDistanciaKm,
      fechaActualizacion: data.fechaActualizacion.present
          ? data.fechaActualizacion.value
          : this.fechaActualizacion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnalisisRendimiento(')
          ..write('idAnalisis: $idAnalisis, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('periodo: $periodo, ')
          ..write('totalKm: $totalKm, ')
          ..write('totalActividades: $totalActividades, ')
          ..write('totalTiempoSegundos: $totalTiempoSegundos, ')
          ..write('promedioVelocidadMs: $promedioVelocidadMs, ')
          ..write('totalCalorias: $totalCalorias, ')
          ..write('tipoActividadMasRealizada: $tipoActividadMasRealizada, ')
          ..write('mejorDistanciaKm: $mejorDistanciaKm, ')
          ..write('fechaActualizacion: $fechaActualizacion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idAnalisis,
    idUsuario,
    periodo,
    totalKm,
    totalActividades,
    totalTiempoSegundos,
    promedioVelocidadMs,
    totalCalorias,
    tipoActividadMasRealizada,
    mejorDistanciaKm,
    fechaActualizacion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnalisisRendimiento &&
          other.idAnalisis == this.idAnalisis &&
          other.idUsuario == this.idUsuario &&
          other.periodo == this.periodo &&
          other.totalKm == this.totalKm &&
          other.totalActividades == this.totalActividades &&
          other.totalTiempoSegundos == this.totalTiempoSegundos &&
          other.promedioVelocidadMs == this.promedioVelocidadMs &&
          other.totalCalorias == this.totalCalorias &&
          other.tipoActividadMasRealizada == this.tipoActividadMasRealizada &&
          other.mejorDistanciaKm == this.mejorDistanciaKm &&
          other.fechaActualizacion == this.fechaActualizacion);
}

class AnalisisRendimientosCompanion
    extends UpdateCompanion<AnalisisRendimiento> {
  final Value<int> idAnalisis;
  final Value<int> idUsuario;
  final Value<DateTime> periodo;
  final Value<double> totalKm;
  final Value<int> totalActividades;
  final Value<int> totalTiempoSegundos;
  final Value<double?> promedioVelocidadMs;
  final Value<int> totalCalorias;
  final Value<int?> tipoActividadMasRealizada;
  final Value<double> mejorDistanciaKm;
  final Value<DateTime> fechaActualizacion;
  const AnalisisRendimientosCompanion({
    this.idAnalisis = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.periodo = const Value.absent(),
    this.totalKm = const Value.absent(),
    this.totalActividades = const Value.absent(),
    this.totalTiempoSegundos = const Value.absent(),
    this.promedioVelocidadMs = const Value.absent(),
    this.totalCalorias = const Value.absent(),
    this.tipoActividadMasRealizada = const Value.absent(),
    this.mejorDistanciaKm = const Value.absent(),
    this.fechaActualizacion = const Value.absent(),
  });
  AnalisisRendimientosCompanion.insert({
    this.idAnalisis = const Value.absent(),
    required int idUsuario,
    required DateTime periodo,
    this.totalKm = const Value.absent(),
    this.totalActividades = const Value.absent(),
    this.totalTiempoSegundos = const Value.absent(),
    this.promedioVelocidadMs = const Value.absent(),
    this.totalCalorias = const Value.absent(),
    this.tipoActividadMasRealizada = const Value.absent(),
    this.mejorDistanciaKm = const Value.absent(),
    this.fechaActualizacion = const Value.absent(),
  }) : idUsuario = Value(idUsuario),
       periodo = Value(periodo);
  static Insertable<AnalisisRendimiento> custom({
    Expression<int>? idAnalisis,
    Expression<int>? idUsuario,
    Expression<DateTime>? periodo,
    Expression<double>? totalKm,
    Expression<int>? totalActividades,
    Expression<int>? totalTiempoSegundos,
    Expression<double>? promedioVelocidadMs,
    Expression<int>? totalCalorias,
    Expression<int>? tipoActividadMasRealizada,
    Expression<double>? mejorDistanciaKm,
    Expression<DateTime>? fechaActualizacion,
  }) {
    return RawValuesInsertable({
      if (idAnalisis != null) 'id_analisis': idAnalisis,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (periodo != null) 'periodo': periodo,
      if (totalKm != null) 'total_km': totalKm,
      if (totalActividades != null) 'total_actividades': totalActividades,
      if (totalTiempoSegundos != null)
        'total_tiempo_segundos': totalTiempoSegundos,
      if (promedioVelocidadMs != null)
        'promedio_velocidad_ms': promedioVelocidadMs,
      if (totalCalorias != null) 'total_calorias': totalCalorias,
      if (tipoActividadMasRealizada != null)
        'tipo_actividad_mas_realizada': tipoActividadMasRealizada,
      if (mejorDistanciaKm != null) 'mejor_distancia_km': mejorDistanciaKm,
      if (fechaActualizacion != null) 'fecha_actualizacion': fechaActualizacion,
    });
  }

  AnalisisRendimientosCompanion copyWith({
    Value<int>? idAnalisis,
    Value<int>? idUsuario,
    Value<DateTime>? periodo,
    Value<double>? totalKm,
    Value<int>? totalActividades,
    Value<int>? totalTiempoSegundos,
    Value<double?>? promedioVelocidadMs,
    Value<int>? totalCalorias,
    Value<int?>? tipoActividadMasRealizada,
    Value<double>? mejorDistanciaKm,
    Value<DateTime>? fechaActualizacion,
  }) {
    return AnalisisRendimientosCompanion(
      idAnalisis: idAnalisis ?? this.idAnalisis,
      idUsuario: idUsuario ?? this.idUsuario,
      periodo: periodo ?? this.periodo,
      totalKm: totalKm ?? this.totalKm,
      totalActividades: totalActividades ?? this.totalActividades,
      totalTiempoSegundos: totalTiempoSegundos ?? this.totalTiempoSegundos,
      promedioVelocidadMs: promedioVelocidadMs ?? this.promedioVelocidadMs,
      totalCalorias: totalCalorias ?? this.totalCalorias,
      tipoActividadMasRealizada:
          tipoActividadMasRealizada ?? this.tipoActividadMasRealizada,
      mejorDistanciaKm: mejorDistanciaKm ?? this.mejorDistanciaKm,
      fechaActualizacion: fechaActualizacion ?? this.fechaActualizacion,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idAnalisis.present) {
      map['id_analisis'] = Variable<int>(idAnalisis.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<int>(idUsuario.value);
    }
    if (periodo.present) {
      map['periodo'] = Variable<DateTime>(periodo.value);
    }
    if (totalKm.present) {
      map['total_km'] = Variable<double>(totalKm.value);
    }
    if (totalActividades.present) {
      map['total_actividades'] = Variable<int>(totalActividades.value);
    }
    if (totalTiempoSegundos.present) {
      map['total_tiempo_segundos'] = Variable<int>(totalTiempoSegundos.value);
    }
    if (promedioVelocidadMs.present) {
      map['promedio_velocidad_ms'] = Variable<double>(
        promedioVelocidadMs.value,
      );
    }
    if (totalCalorias.present) {
      map['total_calorias'] = Variable<int>(totalCalorias.value);
    }
    if (tipoActividadMasRealizada.present) {
      map['tipo_actividad_mas_realizada'] = Variable<int>(
        tipoActividadMasRealizada.value,
      );
    }
    if (mejorDistanciaKm.present) {
      map['mejor_distancia_km'] = Variable<double>(mejorDistanciaKm.value);
    }
    if (fechaActualizacion.present) {
      map['fecha_actualizacion'] = Variable<DateTime>(fechaActualizacion.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnalisisRendimientosCompanion(')
          ..write('idAnalisis: $idAnalisis, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('periodo: $periodo, ')
          ..write('totalKm: $totalKm, ')
          ..write('totalActividades: $totalActividades, ')
          ..write('totalTiempoSegundos: $totalTiempoSegundos, ')
          ..write('promedioVelocidadMs: $promedioVelocidadMs, ')
          ..write('totalCalorias: $totalCalorias, ')
          ..write('tipoActividadMasRealizada: $tipoActividadMasRealizada, ')
          ..write('mejorDistanciaKm: $mejorDistanciaKm, ')
          ..write('fechaActualizacion: $fechaActualizacion')
          ..write(')'))
        .toString();
  }
}

class $SesionEntrenamientosTable extends SesionEntrenamientos
    with TableInfo<$SesionEntrenamientosTable, SesionEntrenamiento> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SesionEntrenamientosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idSesionMeta = const VerificationMeta(
    'idSesion',
  );
  @override
  late final GeneratedColumn<int> idSesion = GeneratedColumn<int>(
    'id_sesion',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<int> idUsuario = GeneratedColumn<int>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id_usuario) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tituloMeta = const VerificationMeta('titulo');
  @override
  late final GeneratedColumn<String> titulo = GeneratedColumn<String>(
    'titulo',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 100,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoEntrenamientoMeta = const VerificationMeta(
    'tipoEntrenamiento',
  );
  @override
  late final GeneratedColumn<String> tipoEntrenamiento =
      GeneratedColumn<String>(
        'tipo_entrenamiento',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('libre'),
      );
  static const VerificationMeta _objetivoDistanciaKmMeta =
      const VerificationMeta('objetivoDistanciaKm');
  @override
  late final GeneratedColumn<double> objetivoDistanciaKm =
      GeneratedColumn<double>(
        'objetivo_distancia_km',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _objetivoTiempoSegundosMeta =
      const VerificationMeta('objetivoTiempoSegundos');
  @override
  late final GeneratedColumn<int> objetivoTiempoSegundos = GeneratedColumn<int>(
    'objetivo_tiempo_segundos',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaProgramadaMeta = const VerificationMeta(
    'fechaProgramada',
  );
  @override
  late final GeneratedColumn<DateTime> fechaProgramada =
      GeneratedColumn<DateTime>(
        'fecha_programada',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _completadaMeta = const VerificationMeta(
    'completada',
  );
  @override
  late final GeneratedColumn<bool> completada = GeneratedColumn<bool>(
    'completada',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completada" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idActividadRelacionadaMeta =
      const VerificationMeta('idActividadRelacionada');
  @override
  late final GeneratedColumn<int> idActividadRelacionada = GeneratedColumn<int>(
    'id_actividad_relacionada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES actividades (id_actividad) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _fechaCreacionMeta = const VerificationMeta(
    'fechaCreacion',
  );
  @override
  late final GeneratedColumn<DateTime> fechaCreacion =
      GeneratedColumn<DateTime>(
        'fecha_creacion',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  @override
  List<GeneratedColumn> get $columns => [
    idSesion,
    idUsuario,
    titulo,
    descripcion,
    tipoEntrenamiento,
    objetivoDistanciaKm,
    objetivoTiempoSegundos,
    fechaProgramada,
    completada,
    idActividadRelacionada,
    fechaCreacion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sesion_entrenamientos';
  @override
  VerificationContext validateIntegrity(
    Insertable<SesionEntrenamiento> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_sesion')) {
      context.handle(
        _idSesionMeta,
        idSesion.isAcceptableOrUnknown(data['id_sesion']!, _idSesionMeta),
      );
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('titulo')) {
      context.handle(
        _tituloMeta,
        titulo.isAcceptableOrUnknown(data['titulo']!, _tituloMeta),
      );
    } else if (isInserting) {
      context.missing(_tituloMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    }
    if (data.containsKey('tipo_entrenamiento')) {
      context.handle(
        _tipoEntrenamientoMeta,
        tipoEntrenamiento.isAcceptableOrUnknown(
          data['tipo_entrenamiento']!,
          _tipoEntrenamientoMeta,
        ),
      );
    }
    if (data.containsKey('objetivo_distancia_km')) {
      context.handle(
        _objetivoDistanciaKmMeta,
        objetivoDistanciaKm.isAcceptableOrUnknown(
          data['objetivo_distancia_km']!,
          _objetivoDistanciaKmMeta,
        ),
      );
    }
    if (data.containsKey('objetivo_tiempo_segundos')) {
      context.handle(
        _objetivoTiempoSegundosMeta,
        objetivoTiempoSegundos.isAcceptableOrUnknown(
          data['objetivo_tiempo_segundos']!,
          _objetivoTiempoSegundosMeta,
        ),
      );
    }
    if (data.containsKey('fecha_programada')) {
      context.handle(
        _fechaProgramadaMeta,
        fechaProgramada.isAcceptableOrUnknown(
          data['fecha_programada']!,
          _fechaProgramadaMeta,
        ),
      );
    }
    if (data.containsKey('completada')) {
      context.handle(
        _completadaMeta,
        completada.isAcceptableOrUnknown(data['completada']!, _completadaMeta),
      );
    }
    if (data.containsKey('id_actividad_relacionada')) {
      context.handle(
        _idActividadRelacionadaMeta,
        idActividadRelacionada.isAcceptableOrUnknown(
          data['id_actividad_relacionada']!,
          _idActividadRelacionadaMeta,
        ),
      );
    }
    if (data.containsKey('fecha_creacion')) {
      context.handle(
        _fechaCreacionMeta,
        fechaCreacion.isAcceptableOrUnknown(
          data['fecha_creacion']!,
          _fechaCreacionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idSesion};
  @override
  SesionEntrenamiento map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SesionEntrenamiento(
      idSesion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_sesion'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_usuario'],
      )!,
      titulo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}titulo'],
      )!,
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      ),
      tipoEntrenamiento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_entrenamiento'],
      )!,
      objetivoDistanciaKm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}objetivo_distancia_km'],
      ),
      objetivoTiempoSegundos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}objetivo_tiempo_segundos'],
      ),
      fechaProgramada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_programada'],
      ),
      completada: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completada'],
      )!,
      idActividadRelacionada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_actividad_relacionada'],
      ),
      fechaCreacion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_creacion'],
      )!,
    );
  }

  @override
  $SesionEntrenamientosTable createAlias(String alias) {
    return $SesionEntrenamientosTable(attachedDatabase, alias);
  }
}

class SesionEntrenamiento extends DataClass
    implements Insertable<SesionEntrenamiento> {
  final int idSesion;
  final int idUsuario;
  final String titulo;
  final String? descripcion;
  final String tipoEntrenamiento;
  final double? objetivoDistanciaKm;
  final int? objetivoTiempoSegundos;
  final DateTime? fechaProgramada;
  final bool completada;
  final int? idActividadRelacionada;
  final DateTime fechaCreacion;
  const SesionEntrenamiento({
    required this.idSesion,
    required this.idUsuario,
    required this.titulo,
    this.descripcion,
    required this.tipoEntrenamiento,
    this.objetivoDistanciaKm,
    this.objetivoTiempoSegundos,
    this.fechaProgramada,
    required this.completada,
    this.idActividadRelacionada,
    required this.fechaCreacion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_sesion'] = Variable<int>(idSesion);
    map['id_usuario'] = Variable<int>(idUsuario);
    map['titulo'] = Variable<String>(titulo);
    if (!nullToAbsent || descripcion != null) {
      map['descripcion'] = Variable<String>(descripcion);
    }
    map['tipo_entrenamiento'] = Variable<String>(tipoEntrenamiento);
    if (!nullToAbsent || objetivoDistanciaKm != null) {
      map['objetivo_distancia_km'] = Variable<double>(objetivoDistanciaKm);
    }
    if (!nullToAbsent || objetivoTiempoSegundos != null) {
      map['objetivo_tiempo_segundos'] = Variable<int>(objetivoTiempoSegundos);
    }
    if (!nullToAbsent || fechaProgramada != null) {
      map['fecha_programada'] = Variable<DateTime>(fechaProgramada);
    }
    map['completada'] = Variable<bool>(completada);
    if (!nullToAbsent || idActividadRelacionada != null) {
      map['id_actividad_relacionada'] = Variable<int>(idActividadRelacionada);
    }
    map['fecha_creacion'] = Variable<DateTime>(fechaCreacion);
    return map;
  }

  SesionEntrenamientosCompanion toCompanion(bool nullToAbsent) {
    return SesionEntrenamientosCompanion(
      idSesion: Value(idSesion),
      idUsuario: Value(idUsuario),
      titulo: Value(titulo),
      descripcion: descripcion == null && nullToAbsent
          ? const Value.absent()
          : Value(descripcion),
      tipoEntrenamiento: Value(tipoEntrenamiento),
      objetivoDistanciaKm: objetivoDistanciaKm == null && nullToAbsent
          ? const Value.absent()
          : Value(objetivoDistanciaKm),
      objetivoTiempoSegundos: objetivoTiempoSegundos == null && nullToAbsent
          ? const Value.absent()
          : Value(objetivoTiempoSegundos),
      fechaProgramada: fechaProgramada == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaProgramada),
      completada: Value(completada),
      idActividadRelacionada: idActividadRelacionada == null && nullToAbsent
          ? const Value.absent()
          : Value(idActividadRelacionada),
      fechaCreacion: Value(fechaCreacion),
    );
  }

  factory SesionEntrenamiento.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SesionEntrenamiento(
      idSesion: serializer.fromJson<int>(json['idSesion']),
      idUsuario: serializer.fromJson<int>(json['idUsuario']),
      titulo: serializer.fromJson<String>(json['titulo']),
      descripcion: serializer.fromJson<String?>(json['descripcion']),
      tipoEntrenamiento: serializer.fromJson<String>(json['tipoEntrenamiento']),
      objetivoDistanciaKm: serializer.fromJson<double?>(
        json['objetivoDistanciaKm'],
      ),
      objetivoTiempoSegundos: serializer.fromJson<int?>(
        json['objetivoTiempoSegundos'],
      ),
      fechaProgramada: serializer.fromJson<DateTime?>(json['fechaProgramada']),
      completada: serializer.fromJson<bool>(json['completada']),
      idActividadRelacionada: serializer.fromJson<int?>(
        json['idActividadRelacionada'],
      ),
      fechaCreacion: serializer.fromJson<DateTime>(json['fechaCreacion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idSesion': serializer.toJson<int>(idSesion),
      'idUsuario': serializer.toJson<int>(idUsuario),
      'titulo': serializer.toJson<String>(titulo),
      'descripcion': serializer.toJson<String?>(descripcion),
      'tipoEntrenamiento': serializer.toJson<String>(tipoEntrenamiento),
      'objetivoDistanciaKm': serializer.toJson<double?>(objetivoDistanciaKm),
      'objetivoTiempoSegundos': serializer.toJson<int?>(objetivoTiempoSegundos),
      'fechaProgramada': serializer.toJson<DateTime?>(fechaProgramada),
      'completada': serializer.toJson<bool>(completada),
      'idActividadRelacionada': serializer.toJson<int?>(idActividadRelacionada),
      'fechaCreacion': serializer.toJson<DateTime>(fechaCreacion),
    };
  }

  SesionEntrenamiento copyWith({
    int? idSesion,
    int? idUsuario,
    String? titulo,
    Value<String?> descripcion = const Value.absent(),
    String? tipoEntrenamiento,
    Value<double?> objetivoDistanciaKm = const Value.absent(),
    Value<int?> objetivoTiempoSegundos = const Value.absent(),
    Value<DateTime?> fechaProgramada = const Value.absent(),
    bool? completada,
    Value<int?> idActividadRelacionada = const Value.absent(),
    DateTime? fechaCreacion,
  }) => SesionEntrenamiento(
    idSesion: idSesion ?? this.idSesion,
    idUsuario: idUsuario ?? this.idUsuario,
    titulo: titulo ?? this.titulo,
    descripcion: descripcion.present ? descripcion.value : this.descripcion,
    tipoEntrenamiento: tipoEntrenamiento ?? this.tipoEntrenamiento,
    objetivoDistanciaKm: objetivoDistanciaKm.present
        ? objetivoDistanciaKm.value
        : this.objetivoDistanciaKm,
    objetivoTiempoSegundos: objetivoTiempoSegundos.present
        ? objetivoTiempoSegundos.value
        : this.objetivoTiempoSegundos,
    fechaProgramada: fechaProgramada.present
        ? fechaProgramada.value
        : this.fechaProgramada,
    completada: completada ?? this.completada,
    idActividadRelacionada: idActividadRelacionada.present
        ? idActividadRelacionada.value
        : this.idActividadRelacionada,
    fechaCreacion: fechaCreacion ?? this.fechaCreacion,
  );
  SesionEntrenamiento copyWithCompanion(SesionEntrenamientosCompanion data) {
    return SesionEntrenamiento(
      idSesion: data.idSesion.present ? data.idSesion.value : this.idSesion,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      titulo: data.titulo.present ? data.titulo.value : this.titulo,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      tipoEntrenamiento: data.tipoEntrenamiento.present
          ? data.tipoEntrenamiento.value
          : this.tipoEntrenamiento,
      objetivoDistanciaKm: data.objetivoDistanciaKm.present
          ? data.objetivoDistanciaKm.value
          : this.objetivoDistanciaKm,
      objetivoTiempoSegundos: data.objetivoTiempoSegundos.present
          ? data.objetivoTiempoSegundos.value
          : this.objetivoTiempoSegundos,
      fechaProgramada: data.fechaProgramada.present
          ? data.fechaProgramada.value
          : this.fechaProgramada,
      completada: data.completada.present
          ? data.completada.value
          : this.completada,
      idActividadRelacionada: data.idActividadRelacionada.present
          ? data.idActividadRelacionada.value
          : this.idActividadRelacionada,
      fechaCreacion: data.fechaCreacion.present
          ? data.fechaCreacion.value
          : this.fechaCreacion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SesionEntrenamiento(')
          ..write('idSesion: $idSesion, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('titulo: $titulo, ')
          ..write('descripcion: $descripcion, ')
          ..write('tipoEntrenamiento: $tipoEntrenamiento, ')
          ..write('objetivoDistanciaKm: $objetivoDistanciaKm, ')
          ..write('objetivoTiempoSegundos: $objetivoTiempoSegundos, ')
          ..write('fechaProgramada: $fechaProgramada, ')
          ..write('completada: $completada, ')
          ..write('idActividadRelacionada: $idActividadRelacionada, ')
          ..write('fechaCreacion: $fechaCreacion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idSesion,
    idUsuario,
    titulo,
    descripcion,
    tipoEntrenamiento,
    objetivoDistanciaKm,
    objetivoTiempoSegundos,
    fechaProgramada,
    completada,
    idActividadRelacionada,
    fechaCreacion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SesionEntrenamiento &&
          other.idSesion == this.idSesion &&
          other.idUsuario == this.idUsuario &&
          other.titulo == this.titulo &&
          other.descripcion == this.descripcion &&
          other.tipoEntrenamiento == this.tipoEntrenamiento &&
          other.objetivoDistanciaKm == this.objetivoDistanciaKm &&
          other.objetivoTiempoSegundos == this.objetivoTiempoSegundos &&
          other.fechaProgramada == this.fechaProgramada &&
          other.completada == this.completada &&
          other.idActividadRelacionada == this.idActividadRelacionada &&
          other.fechaCreacion == this.fechaCreacion);
}

class SesionEntrenamientosCompanion
    extends UpdateCompanion<SesionEntrenamiento> {
  final Value<int> idSesion;
  final Value<int> idUsuario;
  final Value<String> titulo;
  final Value<String?> descripcion;
  final Value<String> tipoEntrenamiento;
  final Value<double?> objetivoDistanciaKm;
  final Value<int?> objetivoTiempoSegundos;
  final Value<DateTime?> fechaProgramada;
  final Value<bool> completada;
  final Value<int?> idActividadRelacionada;
  final Value<DateTime> fechaCreacion;
  const SesionEntrenamientosCompanion({
    this.idSesion = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.titulo = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.tipoEntrenamiento = const Value.absent(),
    this.objetivoDistanciaKm = const Value.absent(),
    this.objetivoTiempoSegundos = const Value.absent(),
    this.fechaProgramada = const Value.absent(),
    this.completada = const Value.absent(),
    this.idActividadRelacionada = const Value.absent(),
    this.fechaCreacion = const Value.absent(),
  });
  SesionEntrenamientosCompanion.insert({
    this.idSesion = const Value.absent(),
    required int idUsuario,
    required String titulo,
    this.descripcion = const Value.absent(),
    this.tipoEntrenamiento = const Value.absent(),
    this.objetivoDistanciaKm = const Value.absent(),
    this.objetivoTiempoSegundos = const Value.absent(),
    this.fechaProgramada = const Value.absent(),
    this.completada = const Value.absent(),
    this.idActividadRelacionada = const Value.absent(),
    this.fechaCreacion = const Value.absent(),
  }) : idUsuario = Value(idUsuario),
       titulo = Value(titulo);
  static Insertable<SesionEntrenamiento> custom({
    Expression<int>? idSesion,
    Expression<int>? idUsuario,
    Expression<String>? titulo,
    Expression<String>? descripcion,
    Expression<String>? tipoEntrenamiento,
    Expression<double>? objetivoDistanciaKm,
    Expression<int>? objetivoTiempoSegundos,
    Expression<DateTime>? fechaProgramada,
    Expression<bool>? completada,
    Expression<int>? idActividadRelacionada,
    Expression<DateTime>? fechaCreacion,
  }) {
    return RawValuesInsertable({
      if (idSesion != null) 'id_sesion': idSesion,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (titulo != null) 'titulo': titulo,
      if (descripcion != null) 'descripcion': descripcion,
      if (tipoEntrenamiento != null) 'tipo_entrenamiento': tipoEntrenamiento,
      if (objetivoDistanciaKm != null)
        'objetivo_distancia_km': objetivoDistanciaKm,
      if (objetivoTiempoSegundos != null)
        'objetivo_tiempo_segundos': objetivoTiempoSegundos,
      if (fechaProgramada != null) 'fecha_programada': fechaProgramada,
      if (completada != null) 'completada': completada,
      if (idActividadRelacionada != null)
        'id_actividad_relacionada': idActividadRelacionada,
      if (fechaCreacion != null) 'fecha_creacion': fechaCreacion,
    });
  }

  SesionEntrenamientosCompanion copyWith({
    Value<int>? idSesion,
    Value<int>? idUsuario,
    Value<String>? titulo,
    Value<String?>? descripcion,
    Value<String>? tipoEntrenamiento,
    Value<double?>? objetivoDistanciaKm,
    Value<int?>? objetivoTiempoSegundos,
    Value<DateTime?>? fechaProgramada,
    Value<bool>? completada,
    Value<int?>? idActividadRelacionada,
    Value<DateTime>? fechaCreacion,
  }) {
    return SesionEntrenamientosCompanion(
      idSesion: idSesion ?? this.idSesion,
      idUsuario: idUsuario ?? this.idUsuario,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      tipoEntrenamiento: tipoEntrenamiento ?? this.tipoEntrenamiento,
      objetivoDistanciaKm: objetivoDistanciaKm ?? this.objetivoDistanciaKm,
      objetivoTiempoSegundos:
          objetivoTiempoSegundos ?? this.objetivoTiempoSegundos,
      fechaProgramada: fechaProgramada ?? this.fechaProgramada,
      completada: completada ?? this.completada,
      idActividadRelacionada:
          idActividadRelacionada ?? this.idActividadRelacionada,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idSesion.present) {
      map['id_sesion'] = Variable<int>(idSesion.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<int>(idUsuario.value);
    }
    if (titulo.present) {
      map['titulo'] = Variable<String>(titulo.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (tipoEntrenamiento.present) {
      map['tipo_entrenamiento'] = Variable<String>(tipoEntrenamiento.value);
    }
    if (objetivoDistanciaKm.present) {
      map['objetivo_distancia_km'] = Variable<double>(
        objetivoDistanciaKm.value,
      );
    }
    if (objetivoTiempoSegundos.present) {
      map['objetivo_tiempo_segundos'] = Variable<int>(
        objetivoTiempoSegundos.value,
      );
    }
    if (fechaProgramada.present) {
      map['fecha_programada'] = Variable<DateTime>(fechaProgramada.value);
    }
    if (completada.present) {
      map['completada'] = Variable<bool>(completada.value);
    }
    if (idActividadRelacionada.present) {
      map['id_actividad_relacionada'] = Variable<int>(
        idActividadRelacionada.value,
      );
    }
    if (fechaCreacion.present) {
      map['fecha_creacion'] = Variable<DateTime>(fechaCreacion.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SesionEntrenamientosCompanion(')
          ..write('idSesion: $idSesion, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('titulo: $titulo, ')
          ..write('descripcion: $descripcion, ')
          ..write('tipoEntrenamiento: $tipoEntrenamiento, ')
          ..write('objetivoDistanciaKm: $objetivoDistanciaKm, ')
          ..write('objetivoTiempoSegundos: $objetivoTiempoSegundos, ')
          ..write('fechaProgramada: $fechaProgramada, ')
          ..write('completada: $completada, ')
          ..write('idActividadRelacionada: $idActividadRelacionada, ')
          ..write('fechaCreacion: $fechaCreacion')
          ..write(')'))
        .toString();
  }
}

class $LogSincronizacionesTable extends LogSincronizaciones
    with TableInfo<$LogSincronizacionesTable, LogSincronizacion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LogSincronizacionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idLogMeta = const VerificationMeta('idLog');
  @override
  late final GeneratedColumn<int> idLog = GeneratedColumn<int>(
    'id_log',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idUsuarioMeta = const VerificationMeta(
    'idUsuario',
  );
  @override
  late final GeneratedColumn<int> idUsuario = GeneratedColumn<int>(
    'id_usuario',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES usuarios (id_usuario) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _entidadMeta = const VerificationMeta(
    'entidad',
  );
  @override
  late final GeneratedColumn<String> entidad = GeneratedColumn<String>(
    'entidad',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idEntidadLocalMeta = const VerificationMeta(
    'idEntidadLocal',
  );
  @override
  late final GeneratedColumn<int> idEntidadLocal = GeneratedColumn<int>(
    'id_entidad_local',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idEntidadRemotoMeta = const VerificationMeta(
    'idEntidadRemoto',
  );
  @override
  late final GeneratedColumn<int> idEntidadRemoto = GeneratedColumn<int>(
    'id_entidad_remoto',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _operacionMeta = const VerificationMeta(
    'operacion',
  );
  @override
  late final GeneratedColumn<String> operacion = GeneratedColumn<String>(
    'operacion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estadoMeta = const VerificationMeta('estado');
  @override
  late final GeneratedColumn<String> estado = GeneratedColumn<String>(
    'estado',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendiente'),
  );
  static const VerificationMeta _fechaIntentoMeta = const VerificationMeta(
    'fechaIntento',
  );
  @override
  late final GeneratedColumn<DateTime> fechaIntento = GeneratedColumn<DateTime>(
    'fecha_intento',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _errorMensajeMeta = const VerificationMeta(
    'errorMensaje',
  );
  @override
  late final GeneratedColumn<String> errorMensaje = GeneratedColumn<String>(
    'error_mensaje',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaCreacionMeta = const VerificationMeta(
    'fechaCreacion',
  );
  @override
  late final GeneratedColumn<DateTime> fechaCreacion =
      GeneratedColumn<DateTime>(
        'fecha_creacion',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        defaultValue: currentDateAndTime,
      );
  @override
  List<GeneratedColumn> get $columns => [
    idLog,
    idUsuario,
    entidad,
    idEntidadLocal,
    idEntidadRemoto,
    operacion,
    estado,
    fechaIntento,
    errorMensaje,
    fechaCreacion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'log_sincronizaciones';
  @override
  VerificationContext validateIntegrity(
    Insertable<LogSincronizacion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_log')) {
      context.handle(
        _idLogMeta,
        idLog.isAcceptableOrUnknown(data['id_log']!, _idLogMeta),
      );
    }
    if (data.containsKey('id_usuario')) {
      context.handle(
        _idUsuarioMeta,
        idUsuario.isAcceptableOrUnknown(data['id_usuario']!, _idUsuarioMeta),
      );
    } else if (isInserting) {
      context.missing(_idUsuarioMeta);
    }
    if (data.containsKey('entidad')) {
      context.handle(
        _entidadMeta,
        entidad.isAcceptableOrUnknown(data['entidad']!, _entidadMeta),
      );
    } else if (isInserting) {
      context.missing(_entidadMeta);
    }
    if (data.containsKey('id_entidad_local')) {
      context.handle(
        _idEntidadLocalMeta,
        idEntidadLocal.isAcceptableOrUnknown(
          data['id_entidad_local']!,
          _idEntidadLocalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idEntidadLocalMeta);
    }
    if (data.containsKey('id_entidad_remoto')) {
      context.handle(
        _idEntidadRemotoMeta,
        idEntidadRemoto.isAcceptableOrUnknown(
          data['id_entidad_remoto']!,
          _idEntidadRemotoMeta,
        ),
      );
    }
    if (data.containsKey('operacion')) {
      context.handle(
        _operacionMeta,
        operacion.isAcceptableOrUnknown(data['operacion']!, _operacionMeta),
      );
    } else if (isInserting) {
      context.missing(_operacionMeta);
    }
    if (data.containsKey('estado')) {
      context.handle(
        _estadoMeta,
        estado.isAcceptableOrUnknown(data['estado']!, _estadoMeta),
      );
    }
    if (data.containsKey('fecha_intento')) {
      context.handle(
        _fechaIntentoMeta,
        fechaIntento.isAcceptableOrUnknown(
          data['fecha_intento']!,
          _fechaIntentoMeta,
        ),
      );
    }
    if (data.containsKey('error_mensaje')) {
      context.handle(
        _errorMensajeMeta,
        errorMensaje.isAcceptableOrUnknown(
          data['error_mensaje']!,
          _errorMensajeMeta,
        ),
      );
    }
    if (data.containsKey('fecha_creacion')) {
      context.handle(
        _fechaCreacionMeta,
        fechaCreacion.isAcceptableOrUnknown(
          data['fecha_creacion']!,
          _fechaCreacionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idLog};
  @override
  LogSincronizacion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LogSincronizacion(
      idLog: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_log'],
      )!,
      idUsuario: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_usuario'],
      )!,
      entidad: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entidad'],
      )!,
      idEntidadLocal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_entidad_local'],
      )!,
      idEntidadRemoto: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_entidad_remoto'],
      ),
      operacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operacion'],
      )!,
      estado: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estado'],
      )!,
      fechaIntento: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_intento'],
      ),
      errorMensaje: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_mensaje'],
      ),
      fechaCreacion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_creacion'],
      )!,
    );
  }

  @override
  $LogSincronizacionesTable createAlias(String alias) {
    return $LogSincronizacionesTable(attachedDatabase, alias);
  }
}

class LogSincronizacion extends DataClass
    implements Insertable<LogSincronizacion> {
  final int idLog;
  final int idUsuario;
  final String entidad;
  final int idEntidadLocal;
  final int? idEntidadRemoto;
  final String operacion;
  final String estado;
  final DateTime? fechaIntento;
  final String? errorMensaje;
  final DateTime fechaCreacion;
  const LogSincronizacion({
    required this.idLog,
    required this.idUsuario,
    required this.entidad,
    required this.idEntidadLocal,
    this.idEntidadRemoto,
    required this.operacion,
    required this.estado,
    this.fechaIntento,
    this.errorMensaje,
    required this.fechaCreacion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_log'] = Variable<int>(idLog);
    map['id_usuario'] = Variable<int>(idUsuario);
    map['entidad'] = Variable<String>(entidad);
    map['id_entidad_local'] = Variable<int>(idEntidadLocal);
    if (!nullToAbsent || idEntidadRemoto != null) {
      map['id_entidad_remoto'] = Variable<int>(idEntidadRemoto);
    }
    map['operacion'] = Variable<String>(operacion);
    map['estado'] = Variable<String>(estado);
    if (!nullToAbsent || fechaIntento != null) {
      map['fecha_intento'] = Variable<DateTime>(fechaIntento);
    }
    if (!nullToAbsent || errorMensaje != null) {
      map['error_mensaje'] = Variable<String>(errorMensaje);
    }
    map['fecha_creacion'] = Variable<DateTime>(fechaCreacion);
    return map;
  }

  LogSincronizacionesCompanion toCompanion(bool nullToAbsent) {
    return LogSincronizacionesCompanion(
      idLog: Value(idLog),
      idUsuario: Value(idUsuario),
      entidad: Value(entidad),
      idEntidadLocal: Value(idEntidadLocal),
      idEntidadRemoto: idEntidadRemoto == null && nullToAbsent
          ? const Value.absent()
          : Value(idEntidadRemoto),
      operacion: Value(operacion),
      estado: Value(estado),
      fechaIntento: fechaIntento == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaIntento),
      errorMensaje: errorMensaje == null && nullToAbsent
          ? const Value.absent()
          : Value(errorMensaje),
      fechaCreacion: Value(fechaCreacion),
    );
  }

  factory LogSincronizacion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LogSincronizacion(
      idLog: serializer.fromJson<int>(json['idLog']),
      idUsuario: serializer.fromJson<int>(json['idUsuario']),
      entidad: serializer.fromJson<String>(json['entidad']),
      idEntidadLocal: serializer.fromJson<int>(json['idEntidadLocal']),
      idEntidadRemoto: serializer.fromJson<int?>(json['idEntidadRemoto']),
      operacion: serializer.fromJson<String>(json['operacion']),
      estado: serializer.fromJson<String>(json['estado']),
      fechaIntento: serializer.fromJson<DateTime?>(json['fechaIntento']),
      errorMensaje: serializer.fromJson<String?>(json['errorMensaje']),
      fechaCreacion: serializer.fromJson<DateTime>(json['fechaCreacion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idLog': serializer.toJson<int>(idLog),
      'idUsuario': serializer.toJson<int>(idUsuario),
      'entidad': serializer.toJson<String>(entidad),
      'idEntidadLocal': serializer.toJson<int>(idEntidadLocal),
      'idEntidadRemoto': serializer.toJson<int?>(idEntidadRemoto),
      'operacion': serializer.toJson<String>(operacion),
      'estado': serializer.toJson<String>(estado),
      'fechaIntento': serializer.toJson<DateTime?>(fechaIntento),
      'errorMensaje': serializer.toJson<String?>(errorMensaje),
      'fechaCreacion': serializer.toJson<DateTime>(fechaCreacion),
    };
  }

  LogSincronizacion copyWith({
    int? idLog,
    int? idUsuario,
    String? entidad,
    int? idEntidadLocal,
    Value<int?> idEntidadRemoto = const Value.absent(),
    String? operacion,
    String? estado,
    Value<DateTime?> fechaIntento = const Value.absent(),
    Value<String?> errorMensaje = const Value.absent(),
    DateTime? fechaCreacion,
  }) => LogSincronizacion(
    idLog: idLog ?? this.idLog,
    idUsuario: idUsuario ?? this.idUsuario,
    entidad: entidad ?? this.entidad,
    idEntidadLocal: idEntidadLocal ?? this.idEntidadLocal,
    idEntidadRemoto: idEntidadRemoto.present
        ? idEntidadRemoto.value
        : this.idEntidadRemoto,
    operacion: operacion ?? this.operacion,
    estado: estado ?? this.estado,
    fechaIntento: fechaIntento.present ? fechaIntento.value : this.fechaIntento,
    errorMensaje: errorMensaje.present ? errorMensaje.value : this.errorMensaje,
    fechaCreacion: fechaCreacion ?? this.fechaCreacion,
  );
  LogSincronizacion copyWithCompanion(LogSincronizacionesCompanion data) {
    return LogSincronizacion(
      idLog: data.idLog.present ? data.idLog.value : this.idLog,
      idUsuario: data.idUsuario.present ? data.idUsuario.value : this.idUsuario,
      entidad: data.entidad.present ? data.entidad.value : this.entidad,
      idEntidadLocal: data.idEntidadLocal.present
          ? data.idEntidadLocal.value
          : this.idEntidadLocal,
      idEntidadRemoto: data.idEntidadRemoto.present
          ? data.idEntidadRemoto.value
          : this.idEntidadRemoto,
      operacion: data.operacion.present ? data.operacion.value : this.operacion,
      estado: data.estado.present ? data.estado.value : this.estado,
      fechaIntento: data.fechaIntento.present
          ? data.fechaIntento.value
          : this.fechaIntento,
      errorMensaje: data.errorMensaje.present
          ? data.errorMensaje.value
          : this.errorMensaje,
      fechaCreacion: data.fechaCreacion.present
          ? data.fechaCreacion.value
          : this.fechaCreacion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LogSincronizacion(')
          ..write('idLog: $idLog, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('entidad: $entidad, ')
          ..write('idEntidadLocal: $idEntidadLocal, ')
          ..write('idEntidadRemoto: $idEntidadRemoto, ')
          ..write('operacion: $operacion, ')
          ..write('estado: $estado, ')
          ..write('fechaIntento: $fechaIntento, ')
          ..write('errorMensaje: $errorMensaje, ')
          ..write('fechaCreacion: $fechaCreacion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idLog,
    idUsuario,
    entidad,
    idEntidadLocal,
    idEntidadRemoto,
    operacion,
    estado,
    fechaIntento,
    errorMensaje,
    fechaCreacion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogSincronizacion &&
          other.idLog == this.idLog &&
          other.idUsuario == this.idUsuario &&
          other.entidad == this.entidad &&
          other.idEntidadLocal == this.idEntidadLocal &&
          other.idEntidadRemoto == this.idEntidadRemoto &&
          other.operacion == this.operacion &&
          other.estado == this.estado &&
          other.fechaIntento == this.fechaIntento &&
          other.errorMensaje == this.errorMensaje &&
          other.fechaCreacion == this.fechaCreacion);
}

class LogSincronizacionesCompanion extends UpdateCompanion<LogSincronizacion> {
  final Value<int> idLog;
  final Value<int> idUsuario;
  final Value<String> entidad;
  final Value<int> idEntidadLocal;
  final Value<int?> idEntidadRemoto;
  final Value<String> operacion;
  final Value<String> estado;
  final Value<DateTime?> fechaIntento;
  final Value<String?> errorMensaje;
  final Value<DateTime> fechaCreacion;
  const LogSincronizacionesCompanion({
    this.idLog = const Value.absent(),
    this.idUsuario = const Value.absent(),
    this.entidad = const Value.absent(),
    this.idEntidadLocal = const Value.absent(),
    this.idEntidadRemoto = const Value.absent(),
    this.operacion = const Value.absent(),
    this.estado = const Value.absent(),
    this.fechaIntento = const Value.absent(),
    this.errorMensaje = const Value.absent(),
    this.fechaCreacion = const Value.absent(),
  });
  LogSincronizacionesCompanion.insert({
    this.idLog = const Value.absent(),
    required int idUsuario,
    required String entidad,
    required int idEntidadLocal,
    this.idEntidadRemoto = const Value.absent(),
    required String operacion,
    this.estado = const Value.absent(),
    this.fechaIntento = const Value.absent(),
    this.errorMensaje = const Value.absent(),
    this.fechaCreacion = const Value.absent(),
  }) : idUsuario = Value(idUsuario),
       entidad = Value(entidad),
       idEntidadLocal = Value(idEntidadLocal),
       operacion = Value(operacion);
  static Insertable<LogSincronizacion> custom({
    Expression<int>? idLog,
    Expression<int>? idUsuario,
    Expression<String>? entidad,
    Expression<int>? idEntidadLocal,
    Expression<int>? idEntidadRemoto,
    Expression<String>? operacion,
    Expression<String>? estado,
    Expression<DateTime>? fechaIntento,
    Expression<String>? errorMensaje,
    Expression<DateTime>? fechaCreacion,
  }) {
    return RawValuesInsertable({
      if (idLog != null) 'id_log': idLog,
      if (idUsuario != null) 'id_usuario': idUsuario,
      if (entidad != null) 'entidad': entidad,
      if (idEntidadLocal != null) 'id_entidad_local': idEntidadLocal,
      if (idEntidadRemoto != null) 'id_entidad_remoto': idEntidadRemoto,
      if (operacion != null) 'operacion': operacion,
      if (estado != null) 'estado': estado,
      if (fechaIntento != null) 'fecha_intento': fechaIntento,
      if (errorMensaje != null) 'error_mensaje': errorMensaje,
      if (fechaCreacion != null) 'fecha_creacion': fechaCreacion,
    });
  }

  LogSincronizacionesCompanion copyWith({
    Value<int>? idLog,
    Value<int>? idUsuario,
    Value<String>? entidad,
    Value<int>? idEntidadLocal,
    Value<int?>? idEntidadRemoto,
    Value<String>? operacion,
    Value<String>? estado,
    Value<DateTime?>? fechaIntento,
    Value<String?>? errorMensaje,
    Value<DateTime>? fechaCreacion,
  }) {
    return LogSincronizacionesCompanion(
      idLog: idLog ?? this.idLog,
      idUsuario: idUsuario ?? this.idUsuario,
      entidad: entidad ?? this.entidad,
      idEntidadLocal: idEntidadLocal ?? this.idEntidadLocal,
      idEntidadRemoto: idEntidadRemoto ?? this.idEntidadRemoto,
      operacion: operacion ?? this.operacion,
      estado: estado ?? this.estado,
      fechaIntento: fechaIntento ?? this.fechaIntento,
      errorMensaje: errorMensaje ?? this.errorMensaje,
      fechaCreacion: fechaCreacion ?? this.fechaCreacion,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idLog.present) {
      map['id_log'] = Variable<int>(idLog.value);
    }
    if (idUsuario.present) {
      map['id_usuario'] = Variable<int>(idUsuario.value);
    }
    if (entidad.present) {
      map['entidad'] = Variable<String>(entidad.value);
    }
    if (idEntidadLocal.present) {
      map['id_entidad_local'] = Variable<int>(idEntidadLocal.value);
    }
    if (idEntidadRemoto.present) {
      map['id_entidad_remoto'] = Variable<int>(idEntidadRemoto.value);
    }
    if (operacion.present) {
      map['operacion'] = Variable<String>(operacion.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(estado.value);
    }
    if (fechaIntento.present) {
      map['fecha_intento'] = Variable<DateTime>(fechaIntento.value);
    }
    if (errorMensaje.present) {
      map['error_mensaje'] = Variable<String>(errorMensaje.value);
    }
    if (fechaCreacion.present) {
      map['fecha_creacion'] = Variable<DateTime>(fechaCreacion.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogSincronizacionesCompanion(')
          ..write('idLog: $idLog, ')
          ..write('idUsuario: $idUsuario, ')
          ..write('entidad: $entidad, ')
          ..write('idEntidadLocal: $idEntidadLocal, ')
          ..write('idEntidadRemoto: $idEntidadRemoto, ')
          ..write('operacion: $operacion, ')
          ..write('estado: $estado, ')
          ..write('fechaIntento: $fechaIntento, ')
          ..write('errorMensaje: $errorMensaje, ')
          ..write('fechaCreacion: $fechaCreacion')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsuariosTable usuarios = $UsuariosTable(this);
  late final $TipoActividadesTable tipoActividades = $TipoActividadesTable(
    this,
  );
  late final $ActividadesTable actividades = $ActividadesTable(this);
  late final $PuntoRutasTable puntoRutas = $PuntoRutasTable(this);
  late final $AnalisisRendimientosTable analisisRendimientos =
      $AnalisisRendimientosTable(this);
  late final $SesionEntrenamientosTable sesionEntrenamientos =
      $SesionEntrenamientosTable(this);
  late final $LogSincronizacionesTable logSincronizaciones =
      $LogSincronizacionesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    usuarios,
    tipoActividades,
    actividades,
    puntoRutas,
    analisisRendimientos,
    sesionEntrenamientos,
    logSincronizaciones,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'usuarios',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('actividades', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'actividades',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('punto_rutas', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'usuarios',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('analisis_rendimientos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'usuarios',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sesion_entrenamientos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'actividades',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sesion_entrenamientos', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'usuarios',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('log_sincronizaciones', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$UsuariosTableCreateCompanionBuilder =
    UsuariosCompanion Function({
      Value<int> idUsuario,
      required String nombre,
      required String apellido,
      required String email,
      required DateTime fechaNacimiento,
      required double pesoKg,
      required double alturaM,
      required String genero,
      Value<DateTime> fechaRegistro,
      Value<DateTime?> ultimoAcceso,
    });
typedef $$UsuariosTableUpdateCompanionBuilder =
    UsuariosCompanion Function({
      Value<int> idUsuario,
      Value<String> nombre,
      Value<String> apellido,
      Value<String> email,
      Value<DateTime> fechaNacimiento,
      Value<double> pesoKg,
      Value<double> alturaM,
      Value<String> genero,
      Value<DateTime> fechaRegistro,
      Value<DateTime?> ultimoAcceso,
    });

final class $$UsuariosTableReferences
    extends BaseReferences<_$AppDatabase, $UsuariosTable, Usuario> {
  $$UsuariosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ActividadesTable, List<Actividad>>
  _actividadesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.actividades,
    aliasName: $_aliasNameGenerator(
      db.usuarios.idUsuario,
      db.actividades.idUsuario,
    ),
  );

  $$ActividadesTableProcessedTableManager get actividadesRefs {
    final manager = $$ActividadesTableTableManager($_db, $_db.actividades)
        .filter(
          (f) =>
              f.idUsuario.idUsuario.sqlEquals($_itemColumn<int>('id_usuario')!),
        );

    final cache = $_typedResult.readTableOrNull(_actividadesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $AnalisisRendimientosTable,
    List<AnalisisRendimiento>
  >
  _analisisRendimientosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.analisisRendimientos,
        aliasName: $_aliasNameGenerator(
          db.usuarios.idUsuario,
          db.analisisRendimientos.idUsuario,
        ),
      );

  $$AnalisisRendimientosTableProcessedTableManager
  get analisisRendimientosRefs {
    final manager =
        $$AnalisisRendimientosTableTableManager(
          $_db,
          $_db.analisisRendimientos,
        ).filter(
          (f) =>
              f.idUsuario.idUsuario.sqlEquals($_itemColumn<int>('id_usuario')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _analisisRendimientosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $SesionEntrenamientosTable,
    List<SesionEntrenamiento>
  >
  _sesionEntrenamientosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.sesionEntrenamientos,
        aliasName: $_aliasNameGenerator(
          db.usuarios.idUsuario,
          db.sesionEntrenamientos.idUsuario,
        ),
      );

  $$SesionEntrenamientosTableProcessedTableManager
  get sesionEntrenamientosRefs {
    final manager =
        $$SesionEntrenamientosTableTableManager(
          $_db,
          $_db.sesionEntrenamientos,
        ).filter(
          (f) =>
              f.idUsuario.idUsuario.sqlEquals($_itemColumn<int>('id_usuario')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _sesionEntrenamientosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LogSincronizacionesTable, List<LogSincronizacion>>
  _logSincronizacionesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.logSincronizaciones,
        aliasName: $_aliasNameGenerator(
          db.usuarios.idUsuario,
          db.logSincronizaciones.idUsuario,
        ),
      );

  $$LogSincronizacionesTableProcessedTableManager get logSincronizacionesRefs {
    final manager =
        $$LogSincronizacionesTableTableManager(
          $_db,
          $_db.logSincronizaciones,
        ).filter(
          (f) =>
              f.idUsuario.idUsuario.sqlEquals($_itemColumn<int>('id_usuario')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _logSincronizacionesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$UsuariosTableFilterComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get apellido => $composableBuilder(
    column: $table.apellido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaNacimiento => $composableBuilder(
    column: $table.fechaNacimiento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pesoKg => $composableBuilder(
    column: $table.pesoKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get alturaM => $composableBuilder(
    column: $table.alturaM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genero => $composableBuilder(
    column: $table.genero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaRegistro => $composableBuilder(
    column: $table.fechaRegistro,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ultimoAcceso => $composableBuilder(
    column: $table.ultimoAcceso,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> actividadesRefs(
    Expression<bool> Function($$ActividadesTableFilterComposer f) f,
  ) {
    final $$ActividadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableFilterComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> analisisRendimientosRefs(
    Expression<bool> Function($$AnalisisRendimientosTableFilterComposer f) f,
  ) {
    final $$AnalisisRendimientosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.analisisRendimientos,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnalisisRendimientosTableFilterComposer(
            $db: $db,
            $table: $db.analisisRendimientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sesionEntrenamientosRefs(
    Expression<bool> Function($$SesionEntrenamientosTableFilterComposer f) f,
  ) {
    final $$SesionEntrenamientosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.sesionEntrenamientos,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SesionEntrenamientosTableFilterComposer(
            $db: $db,
            $table: $db.sesionEntrenamientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> logSincronizacionesRefs(
    Expression<bool> Function($$LogSincronizacionesTableFilterComposer f) f,
  ) {
    final $$LogSincronizacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.logSincronizaciones,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LogSincronizacionesTableFilterComposer(
            $db: $db,
            $table: $db.logSincronizaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$UsuariosTableOrderingComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get idUsuario => $composableBuilder(
    column: $table.idUsuario,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get apellido => $composableBuilder(
    column: $table.apellido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaNacimiento => $composableBuilder(
    column: $table.fechaNacimiento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pesoKg => $composableBuilder(
    column: $table.pesoKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get alturaM => $composableBuilder(
    column: $table.alturaM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genero => $composableBuilder(
    column: $table.genero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaRegistro => $composableBuilder(
    column: $table.fechaRegistro,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ultimoAcceso => $composableBuilder(
    column: $table.ultimoAcceso,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsuariosTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsuariosTable> {
  $$UsuariosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get idUsuario =>
      $composableBuilder(column: $table.idUsuario, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get apellido =>
      $composableBuilder(column: $table.apellido, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaNacimiento => $composableBuilder(
    column: $table.fechaNacimiento,
    builder: (column) => column,
  );

  GeneratedColumn<double> get pesoKg =>
      $composableBuilder(column: $table.pesoKg, builder: (column) => column);

  GeneratedColumn<double> get alturaM =>
      $composableBuilder(column: $table.alturaM, builder: (column) => column);

  GeneratedColumn<String> get genero =>
      $composableBuilder(column: $table.genero, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaRegistro => $composableBuilder(
    column: $table.fechaRegistro,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get ultimoAcceso => $composableBuilder(
    column: $table.ultimoAcceso,
    builder: (column) => column,
  );

  Expression<T> actividadesRefs<T extends Object>(
    Expression<T> Function($$ActividadesTableAnnotationComposer a) f,
  ) {
    final $$ActividadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableAnnotationComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> analisisRendimientosRefs<T extends Object>(
    Expression<T> Function($$AnalisisRendimientosTableAnnotationComposer a) f,
  ) {
    final $$AnalisisRendimientosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.idUsuario,
          referencedTable: $db.analisisRendimientos,
          getReferencedColumn: (t) => t.idUsuario,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AnalisisRendimientosTableAnnotationComposer(
                $db: $db,
                $table: $db.analisisRendimientos,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> sesionEntrenamientosRefs<T extends Object>(
    Expression<T> Function($$SesionEntrenamientosTableAnnotationComposer a) f,
  ) {
    final $$SesionEntrenamientosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.idUsuario,
          referencedTable: $db.sesionEntrenamientos,
          getReferencedColumn: (t) => t.idUsuario,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SesionEntrenamientosTableAnnotationComposer(
                $db: $db,
                $table: $db.sesionEntrenamientos,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> logSincronizacionesRefs<T extends Object>(
    Expression<T> Function($$LogSincronizacionesTableAnnotationComposer a) f,
  ) {
    final $$LogSincronizacionesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.idUsuario,
          referencedTable: $db.logSincronizaciones,
          getReferencedColumn: (t) => t.idUsuario,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LogSincronizacionesTableAnnotationComposer(
                $db: $db,
                $table: $db.logSincronizaciones,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$UsuariosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsuariosTable,
          Usuario,
          $$UsuariosTableFilterComposer,
          $$UsuariosTableOrderingComposer,
          $$UsuariosTableAnnotationComposer,
          $$UsuariosTableCreateCompanionBuilder,
          $$UsuariosTableUpdateCompanionBuilder,
          (Usuario, $$UsuariosTableReferences),
          Usuario,
          PrefetchHooks Function({
            bool actividadesRefs,
            bool analisisRendimientosRefs,
            bool sesionEntrenamientosRefs,
            bool logSincronizacionesRefs,
          })
        > {
  $$UsuariosTableTableManager(_$AppDatabase db, $UsuariosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsuariosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsuariosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsuariosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> idUsuario = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> apellido = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<DateTime> fechaNacimiento = const Value.absent(),
                Value<double> pesoKg = const Value.absent(),
                Value<double> alturaM = const Value.absent(),
                Value<String> genero = const Value.absent(),
                Value<DateTime> fechaRegistro = const Value.absent(),
                Value<DateTime?> ultimoAcceso = const Value.absent(),
              }) => UsuariosCompanion(
                idUsuario: idUsuario,
                nombre: nombre,
                apellido: apellido,
                email: email,
                fechaNacimiento: fechaNacimiento,
                pesoKg: pesoKg,
                alturaM: alturaM,
                genero: genero,
                fechaRegistro: fechaRegistro,
                ultimoAcceso: ultimoAcceso,
              ),
          createCompanionCallback:
              ({
                Value<int> idUsuario = const Value.absent(),
                required String nombre,
                required String apellido,
                required String email,
                required DateTime fechaNacimiento,
                required double pesoKg,
                required double alturaM,
                required String genero,
                Value<DateTime> fechaRegistro = const Value.absent(),
                Value<DateTime?> ultimoAcceso = const Value.absent(),
              }) => UsuariosCompanion.insert(
                idUsuario: idUsuario,
                nombre: nombre,
                apellido: apellido,
                email: email,
                fechaNacimiento: fechaNacimiento,
                pesoKg: pesoKg,
                alturaM: alturaM,
                genero: genero,
                fechaRegistro: fechaRegistro,
                ultimoAcceso: ultimoAcceso,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$UsuariosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                actividadesRefs = false,
                analisisRendimientosRefs = false,
                sesionEntrenamientosRefs = false,
                logSincronizacionesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (actividadesRefs) db.actividades,
                    if (analisisRendimientosRefs) db.analisisRendimientos,
                    if (sesionEntrenamientosRefs) db.sesionEntrenamientos,
                    if (logSincronizacionesRefs) db.logSincronizaciones,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (actividadesRefs)
                        await $_getPrefetchedData<
                          Usuario,
                          $UsuariosTable,
                          Actividad
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._actividadesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).actividadesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.idUsuario == item.idUsuario,
                              ),
                          typedResults: items,
                        ),
                      if (analisisRendimientosRefs)
                        await $_getPrefetchedData<
                          Usuario,
                          $UsuariosTable,
                          AnalisisRendimiento
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._analisisRendimientosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).analisisRendimientosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.idUsuario == item.idUsuario,
                              ),
                          typedResults: items,
                        ),
                      if (sesionEntrenamientosRefs)
                        await $_getPrefetchedData<
                          Usuario,
                          $UsuariosTable,
                          SesionEntrenamiento
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._sesionEntrenamientosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).sesionEntrenamientosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.idUsuario == item.idUsuario,
                              ),
                          typedResults: items,
                        ),
                      if (logSincronizacionesRefs)
                        await $_getPrefetchedData<
                          Usuario,
                          $UsuariosTable,
                          LogSincronizacion
                        >(
                          currentTable: table,
                          referencedTable: $$UsuariosTableReferences
                              ._logSincronizacionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$UsuariosTableReferences(
                                db,
                                table,
                                p0,
                              ).logSincronizacionesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.idUsuario == item.idUsuario,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$UsuariosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsuariosTable,
      Usuario,
      $$UsuariosTableFilterComposer,
      $$UsuariosTableOrderingComposer,
      $$UsuariosTableAnnotationComposer,
      $$UsuariosTableCreateCompanionBuilder,
      $$UsuariosTableUpdateCompanionBuilder,
      (Usuario, $$UsuariosTableReferences),
      Usuario,
      PrefetchHooks Function({
        bool actividadesRefs,
        bool analisisRendimientosRefs,
        bool sesionEntrenamientosRefs,
        bool logSincronizacionesRefs,
      })
    >;
typedef $$TipoActividadesTableCreateCompanionBuilder =
    TipoActividadesCompanion Function({
      Value<int> idTipo,
      required String nombreTipo,
      required double factorCaloricoMet,
      Value<String> colorHex,
      Value<String> iconoNombre,
      Value<DateTime> fechaCreacion,
    });
typedef $$TipoActividadesTableUpdateCompanionBuilder =
    TipoActividadesCompanion Function({
      Value<int> idTipo,
      Value<String> nombreTipo,
      Value<double> factorCaloricoMet,
      Value<String> colorHex,
      Value<String> iconoNombre,
      Value<DateTime> fechaCreacion,
    });

final class $$TipoActividadesTableReferences
    extends
        BaseReferences<_$AppDatabase, $TipoActividadesTable, TipoActividad> {
  $$TipoActividadesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ActividadesTable, List<Actividad>>
  _actividadesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.actividades,
    aliasName: $_aliasNameGenerator(
      db.tipoActividades.idTipo,
      db.actividades.idTipo,
    ),
  );

  $$ActividadesTableProcessedTableManager get actividadesRefs {
    final manager = $$ActividadesTableTableManager(
      $_db,
      $_db.actividades,
    ).filter((f) => f.idTipo.idTipo.sqlEquals($_itemColumn<int>('id_tipo')!));

    final cache = $_typedResult.readTableOrNull(_actividadesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $AnalisisRendimientosTable,
    List<AnalisisRendimiento>
  >
  _analisisRendimientosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.analisisRendimientos,
        aliasName: $_aliasNameGenerator(
          db.tipoActividades.idTipo,
          db.analisisRendimientos.tipoActividadMasRealizada,
        ),
      );

  $$AnalisisRendimientosTableProcessedTableManager
  get analisisRendimientosRefs {
    final manager =
        $$AnalisisRendimientosTableTableManager(
          $_db,
          $_db.analisisRendimientos,
        ).filter(
          (f) => f.tipoActividadMasRealizada.idTipo.sqlEquals(
            $_itemColumn<int>('id_tipo')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _analisisRendimientosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TipoActividadesTableFilterComposer
    extends Composer<_$AppDatabase, $TipoActividadesTable> {
  $$TipoActividadesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get idTipo => $composableBuilder(
    column: $table.idTipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombreTipo => $composableBuilder(
    column: $table.nombreTipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get factorCaloricoMet => $composableBuilder(
    column: $table.factorCaloricoMet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconoNombre => $composableBuilder(
    column: $table.iconoNombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> actividadesRefs(
    Expression<bool> Function($$ActividadesTableFilterComposer f) f,
  ) {
    final $$ActividadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idTipo,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.idTipo,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableFilterComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> analisisRendimientosRefs(
    Expression<bool> Function($$AnalisisRendimientosTableFilterComposer f) f,
  ) {
    final $$AnalisisRendimientosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idTipo,
      referencedTable: $db.analisisRendimientos,
      getReferencedColumn: (t) => t.tipoActividadMasRealizada,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnalisisRendimientosTableFilterComposer(
            $db: $db,
            $table: $db.analisisRendimientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TipoActividadesTableOrderingComposer
    extends Composer<_$AppDatabase, $TipoActividadesTable> {
  $$TipoActividadesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get idTipo => $composableBuilder(
    column: $table.idTipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombreTipo => $composableBuilder(
    column: $table.nombreTipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get factorCaloricoMet => $composableBuilder(
    column: $table.factorCaloricoMet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorHex => $composableBuilder(
    column: $table.colorHex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconoNombre => $composableBuilder(
    column: $table.iconoNombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TipoActividadesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TipoActividadesTable> {
  $$TipoActividadesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get idTipo =>
      $composableBuilder(column: $table.idTipo, builder: (column) => column);

  GeneratedColumn<String> get nombreTipo => $composableBuilder(
    column: $table.nombreTipo,
    builder: (column) => column,
  );

  GeneratedColumn<double> get factorCaloricoMet => $composableBuilder(
    column: $table.factorCaloricoMet,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorHex =>
      $composableBuilder(column: $table.colorHex, builder: (column) => column);

  GeneratedColumn<String> get iconoNombre => $composableBuilder(
    column: $table.iconoNombre,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => column,
  );

  Expression<T> actividadesRefs<T extends Object>(
    Expression<T> Function($$ActividadesTableAnnotationComposer a) f,
  ) {
    final $$ActividadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idTipo,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.idTipo,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableAnnotationComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> analisisRendimientosRefs<T extends Object>(
    Expression<T> Function($$AnalisisRendimientosTableAnnotationComposer a) f,
  ) {
    final $$AnalisisRendimientosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.idTipo,
          referencedTable: $db.analisisRendimientos,
          getReferencedColumn: (t) => t.tipoActividadMasRealizada,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AnalisisRendimientosTableAnnotationComposer(
                $db: $db,
                $table: $db.analisisRendimientos,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TipoActividadesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TipoActividadesTable,
          TipoActividad,
          $$TipoActividadesTableFilterComposer,
          $$TipoActividadesTableOrderingComposer,
          $$TipoActividadesTableAnnotationComposer,
          $$TipoActividadesTableCreateCompanionBuilder,
          $$TipoActividadesTableUpdateCompanionBuilder,
          (TipoActividad, $$TipoActividadesTableReferences),
          TipoActividad,
          PrefetchHooks Function({
            bool actividadesRefs,
            bool analisisRendimientosRefs,
          })
        > {
  $$TipoActividadesTableTableManager(
    _$AppDatabase db,
    $TipoActividadesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TipoActividadesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TipoActividadesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TipoActividadesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> idTipo = const Value.absent(),
                Value<String> nombreTipo = const Value.absent(),
                Value<double> factorCaloricoMet = const Value.absent(),
                Value<String> colorHex = const Value.absent(),
                Value<String> iconoNombre = const Value.absent(),
                Value<DateTime> fechaCreacion = const Value.absent(),
              }) => TipoActividadesCompanion(
                idTipo: idTipo,
                nombreTipo: nombreTipo,
                factorCaloricoMet: factorCaloricoMet,
                colorHex: colorHex,
                iconoNombre: iconoNombre,
                fechaCreacion: fechaCreacion,
              ),
          createCompanionCallback:
              ({
                Value<int> idTipo = const Value.absent(),
                required String nombreTipo,
                required double factorCaloricoMet,
                Value<String> colorHex = const Value.absent(),
                Value<String> iconoNombre = const Value.absent(),
                Value<DateTime> fechaCreacion = const Value.absent(),
              }) => TipoActividadesCompanion.insert(
                idTipo: idTipo,
                nombreTipo: nombreTipo,
                factorCaloricoMet: factorCaloricoMet,
                colorHex: colorHex,
                iconoNombre: iconoNombre,
                fechaCreacion: fechaCreacion,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TipoActividadesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({actividadesRefs = false, analisisRendimientosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (actividadesRefs) db.actividades,
                    if (analisisRendimientosRefs) db.analisisRendimientos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (actividadesRefs)
                        await $_getPrefetchedData<
                          TipoActividad,
                          $TipoActividadesTable,
                          Actividad
                        >(
                          currentTable: table,
                          referencedTable: $$TipoActividadesTableReferences
                              ._actividadesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TipoActividadesTableReferences(
                                db,
                                table,
                                p0,
                              ).actividadesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.idTipo == item.idTipo,
                              ),
                          typedResults: items,
                        ),
                      if (analisisRendimientosRefs)
                        await $_getPrefetchedData<
                          TipoActividad,
                          $TipoActividadesTable,
                          AnalisisRendimiento
                        >(
                          currentTable: table,
                          referencedTable: $$TipoActividadesTableReferences
                              ._analisisRendimientosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TipoActividadesTableReferences(
                                db,
                                table,
                                p0,
                              ).analisisRendimientosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) =>
                                    e.tipoActividadMasRealizada == item.idTipo,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TipoActividadesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TipoActividadesTable,
      TipoActividad,
      $$TipoActividadesTableFilterComposer,
      $$TipoActividadesTableOrderingComposer,
      $$TipoActividadesTableAnnotationComposer,
      $$TipoActividadesTableCreateCompanionBuilder,
      $$TipoActividadesTableUpdateCompanionBuilder,
      (TipoActividad, $$TipoActividadesTableReferences),
      TipoActividad,
      PrefetchHooks Function({
        bool actividadesRefs,
        bool analisisRendimientosRefs,
      })
    >;
typedef $$ActividadesTableCreateCompanionBuilder =
    ActividadesCompanion Function({
      Value<int> idActividad,
      required int idUsuario,
      required int idTipo,
      required DateTime fechaHoraInicio,
      required DateTime fechaHoraFin,
      required int distanciaMetros,
      required int duracionSegundos,
      Value<double?> velocidadPromedioMs,
      Value<int?> ritmoPromedioSegKm,
      Value<int> desnivelPositivoMetros,
      Value<int> desnivelNegativoMetros,
      Value<int?> caloriasEstimadas,
      Value<String> estado,
      Value<String?> nota,
      Value<DateTime> fechaCreacion,
    });
typedef $$ActividadesTableUpdateCompanionBuilder =
    ActividadesCompanion Function({
      Value<int> idActividad,
      Value<int> idUsuario,
      Value<int> idTipo,
      Value<DateTime> fechaHoraInicio,
      Value<DateTime> fechaHoraFin,
      Value<int> distanciaMetros,
      Value<int> duracionSegundos,
      Value<double?> velocidadPromedioMs,
      Value<int?> ritmoPromedioSegKm,
      Value<int> desnivelPositivoMetros,
      Value<int> desnivelNegativoMetros,
      Value<int?> caloriasEstimadas,
      Value<String> estado,
      Value<String?> nota,
      Value<DateTime> fechaCreacion,
    });

final class $$ActividadesTableReferences
    extends BaseReferences<_$AppDatabase, $ActividadesTable, Actividad> {
  $$ActividadesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsuariosTable _idUsuarioTable(_$AppDatabase db) =>
      db.usuarios.createAlias(
        $_aliasNameGenerator(db.actividades.idUsuario, db.usuarios.idUsuario),
      );

  $$UsuariosTableProcessedTableManager get idUsuario {
    final $_column = $_itemColumn<int>('id_usuario')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.idUsuario.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idUsuarioTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TipoActividadesTable _idTipoTable(_$AppDatabase db) =>
      db.tipoActividades.createAlias(
        $_aliasNameGenerator(db.actividades.idTipo, db.tipoActividades.idTipo),
      );

  $$TipoActividadesTableProcessedTableManager get idTipo {
    final $_column = $_itemColumn<int>('id_tipo')!;

    final manager = $$TipoActividadesTableTableManager(
      $_db,
      $_db.tipoActividades,
    ).filter((f) => f.idTipo.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idTipoTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PuntoRutasTable, List<PuntoRuta>>
  _puntoRutasRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.puntoRutas,
    aliasName: $_aliasNameGenerator(
      db.actividades.idActividad,
      db.puntoRutas.idActividad,
    ),
  );

  $$PuntoRutasTableProcessedTableManager get puntoRutasRefs {
    final manager = $$PuntoRutasTableTableManager($_db, $_db.puntoRutas).filter(
      (f) => f.idActividad.idActividad.sqlEquals(
        $_itemColumn<int>('id_actividad')!,
      ),
    );

    final cache = $_typedResult.readTableOrNull(_puntoRutasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $SesionEntrenamientosTable,
    List<SesionEntrenamiento>
  >
  _sesionEntrenamientosRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.sesionEntrenamientos,
        aliasName: $_aliasNameGenerator(
          db.actividades.idActividad,
          db.sesionEntrenamientos.idActividadRelacionada,
        ),
      );

  $$SesionEntrenamientosTableProcessedTableManager
  get sesionEntrenamientosRefs {
    final manager =
        $$SesionEntrenamientosTableTableManager(
          $_db,
          $_db.sesionEntrenamientos,
        ).filter(
          (f) => f.idActividadRelacionada.idActividad.sqlEquals(
            $_itemColumn<int>('id_actividad')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _sesionEntrenamientosRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ActividadesTableFilterComposer
    extends Composer<_$AppDatabase, $ActividadesTable> {
  $$ActividadesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get idActividad => $composableBuilder(
    column: $table.idActividad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaHoraInicio => $composableBuilder(
    column: $table.fechaHoraInicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaHoraFin => $composableBuilder(
    column: $table.fechaHoraFin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get distanciaMetros => $composableBuilder(
    column: $table.distanciaMetros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duracionSegundos => $composableBuilder(
    column: $table.duracionSegundos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get velocidadPromedioMs => $composableBuilder(
    column: $table.velocidadPromedioMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ritmoPromedioSegKm => $composableBuilder(
    column: $table.ritmoPromedioSegKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get desnivelPositivoMetros => $composableBuilder(
    column: $table.desnivelPositivoMetros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get desnivelNegativoMetros => $composableBuilder(
    column: $table.desnivelNegativoMetros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get caloriasEstimadas => $composableBuilder(
    column: $table.caloriasEstimadas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => ColumnFilters(column),
  );

  $$UsuariosTableFilterComposer get idUsuario {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TipoActividadesTableFilterComposer get idTipo {
    final $$TipoActividadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idTipo,
      referencedTable: $db.tipoActividades,
      getReferencedColumn: (t) => t.idTipo,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TipoActividadesTableFilterComposer(
            $db: $db,
            $table: $db.tipoActividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> puntoRutasRefs(
    Expression<bool> Function($$PuntoRutasTableFilterComposer f) f,
  ) {
    final $$PuntoRutasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idActividad,
      referencedTable: $db.puntoRutas,
      getReferencedColumn: (t) => t.idActividad,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PuntoRutasTableFilterComposer(
            $db: $db,
            $table: $db.puntoRutas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sesionEntrenamientosRefs(
    Expression<bool> Function($$SesionEntrenamientosTableFilterComposer f) f,
  ) {
    final $$SesionEntrenamientosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idActividad,
      referencedTable: $db.sesionEntrenamientos,
      getReferencedColumn: (t) => t.idActividadRelacionada,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SesionEntrenamientosTableFilterComposer(
            $db: $db,
            $table: $db.sesionEntrenamientos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ActividadesTableOrderingComposer
    extends Composer<_$AppDatabase, $ActividadesTable> {
  $$ActividadesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get idActividad => $composableBuilder(
    column: $table.idActividad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaHoraInicio => $composableBuilder(
    column: $table.fechaHoraInicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaHoraFin => $composableBuilder(
    column: $table.fechaHoraFin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanciaMetros => $composableBuilder(
    column: $table.distanciaMetros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duracionSegundos => $composableBuilder(
    column: $table.duracionSegundos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get velocidadPromedioMs => $composableBuilder(
    column: $table.velocidadPromedioMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ritmoPromedioSegKm => $composableBuilder(
    column: $table.ritmoPromedioSegKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get desnivelPositivoMetros => $composableBuilder(
    column: $table.desnivelPositivoMetros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get desnivelNegativoMetros => $composableBuilder(
    column: $table.desnivelNegativoMetros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get caloriasEstimadas => $composableBuilder(
    column: $table.caloriasEstimadas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsuariosTableOrderingComposer get idUsuario {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TipoActividadesTableOrderingComposer get idTipo {
    final $$TipoActividadesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idTipo,
      referencedTable: $db.tipoActividades,
      getReferencedColumn: (t) => t.idTipo,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TipoActividadesTableOrderingComposer(
            $db: $db,
            $table: $db.tipoActividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ActividadesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActividadesTable> {
  $$ActividadesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get idActividad => $composableBuilder(
    column: $table.idActividad,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaHoraInicio => $composableBuilder(
    column: $table.fechaHoraInicio,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaHoraFin => $composableBuilder(
    column: $table.fechaHoraFin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get distanciaMetros => $composableBuilder(
    column: $table.distanciaMetros,
    builder: (column) => column,
  );

  GeneratedColumn<int> get duracionSegundos => $composableBuilder(
    column: $table.duracionSegundos,
    builder: (column) => column,
  );

  GeneratedColumn<double> get velocidadPromedioMs => $composableBuilder(
    column: $table.velocidadPromedioMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ritmoPromedioSegKm => $composableBuilder(
    column: $table.ritmoPromedioSegKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get desnivelPositivoMetros => $composableBuilder(
    column: $table.desnivelPositivoMetros,
    builder: (column) => column,
  );

  GeneratedColumn<int> get desnivelNegativoMetros => $composableBuilder(
    column: $table.desnivelNegativoMetros,
    builder: (column) => column,
  );

  GeneratedColumn<int> get caloriasEstimadas => $composableBuilder(
    column: $table.caloriasEstimadas,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<String> get nota =>
      $composableBuilder(column: $table.nota, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => column,
  );

  $$UsuariosTableAnnotationComposer get idUsuario {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TipoActividadesTableAnnotationComposer get idTipo {
    final $$TipoActividadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idTipo,
      referencedTable: $db.tipoActividades,
      getReferencedColumn: (t) => t.idTipo,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TipoActividadesTableAnnotationComposer(
            $db: $db,
            $table: $db.tipoActividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> puntoRutasRefs<T extends Object>(
    Expression<T> Function($$PuntoRutasTableAnnotationComposer a) f,
  ) {
    final $$PuntoRutasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idActividad,
      referencedTable: $db.puntoRutas,
      getReferencedColumn: (t) => t.idActividad,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PuntoRutasTableAnnotationComposer(
            $db: $db,
            $table: $db.puntoRutas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sesionEntrenamientosRefs<T extends Object>(
    Expression<T> Function($$SesionEntrenamientosTableAnnotationComposer a) f,
  ) {
    final $$SesionEntrenamientosTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.idActividad,
          referencedTable: $db.sesionEntrenamientos,
          getReferencedColumn: (t) => t.idActividadRelacionada,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SesionEntrenamientosTableAnnotationComposer(
                $db: $db,
                $table: $db.sesionEntrenamientos,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ActividadesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActividadesTable,
          Actividad,
          $$ActividadesTableFilterComposer,
          $$ActividadesTableOrderingComposer,
          $$ActividadesTableAnnotationComposer,
          $$ActividadesTableCreateCompanionBuilder,
          $$ActividadesTableUpdateCompanionBuilder,
          (Actividad, $$ActividadesTableReferences),
          Actividad,
          PrefetchHooks Function({
            bool idUsuario,
            bool idTipo,
            bool puntoRutasRefs,
            bool sesionEntrenamientosRefs,
          })
        > {
  $$ActividadesTableTableManager(_$AppDatabase db, $ActividadesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActividadesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActividadesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActividadesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> idActividad = const Value.absent(),
                Value<int> idUsuario = const Value.absent(),
                Value<int> idTipo = const Value.absent(),
                Value<DateTime> fechaHoraInicio = const Value.absent(),
                Value<DateTime> fechaHoraFin = const Value.absent(),
                Value<int> distanciaMetros = const Value.absent(),
                Value<int> duracionSegundos = const Value.absent(),
                Value<double?> velocidadPromedioMs = const Value.absent(),
                Value<int?> ritmoPromedioSegKm = const Value.absent(),
                Value<int> desnivelPositivoMetros = const Value.absent(),
                Value<int> desnivelNegativoMetros = const Value.absent(),
                Value<int?> caloriasEstimadas = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> nota = const Value.absent(),
                Value<DateTime> fechaCreacion = const Value.absent(),
              }) => ActividadesCompanion(
                idActividad: idActividad,
                idUsuario: idUsuario,
                idTipo: idTipo,
                fechaHoraInicio: fechaHoraInicio,
                fechaHoraFin: fechaHoraFin,
                distanciaMetros: distanciaMetros,
                duracionSegundos: duracionSegundos,
                velocidadPromedioMs: velocidadPromedioMs,
                ritmoPromedioSegKm: ritmoPromedioSegKm,
                desnivelPositivoMetros: desnivelPositivoMetros,
                desnivelNegativoMetros: desnivelNegativoMetros,
                caloriasEstimadas: caloriasEstimadas,
                estado: estado,
                nota: nota,
                fechaCreacion: fechaCreacion,
              ),
          createCompanionCallback:
              ({
                Value<int> idActividad = const Value.absent(),
                required int idUsuario,
                required int idTipo,
                required DateTime fechaHoraInicio,
                required DateTime fechaHoraFin,
                required int distanciaMetros,
                required int duracionSegundos,
                Value<double?> velocidadPromedioMs = const Value.absent(),
                Value<int?> ritmoPromedioSegKm = const Value.absent(),
                Value<int> desnivelPositivoMetros = const Value.absent(),
                Value<int> desnivelNegativoMetros = const Value.absent(),
                Value<int?> caloriasEstimadas = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<String?> nota = const Value.absent(),
                Value<DateTime> fechaCreacion = const Value.absent(),
              }) => ActividadesCompanion.insert(
                idActividad: idActividad,
                idUsuario: idUsuario,
                idTipo: idTipo,
                fechaHoraInicio: fechaHoraInicio,
                fechaHoraFin: fechaHoraFin,
                distanciaMetros: distanciaMetros,
                duracionSegundos: duracionSegundos,
                velocidadPromedioMs: velocidadPromedioMs,
                ritmoPromedioSegKm: ritmoPromedioSegKm,
                desnivelPositivoMetros: desnivelPositivoMetros,
                desnivelNegativoMetros: desnivelNegativoMetros,
                caloriasEstimadas: caloriasEstimadas,
                estado: estado,
                nota: nota,
                fechaCreacion: fechaCreacion,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ActividadesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                idUsuario = false,
                idTipo = false,
                puntoRutasRefs = false,
                sesionEntrenamientosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (puntoRutasRefs) db.puntoRutas,
                    if (sesionEntrenamientosRefs) db.sesionEntrenamientos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (idUsuario) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.idUsuario,
                                    referencedTable:
                                        $$ActividadesTableReferences
                                            ._idUsuarioTable(db),
                                    referencedColumn:
                                        $$ActividadesTableReferences
                                            ._idUsuarioTable(db)
                                            .idUsuario,
                                  )
                                  as T;
                        }
                        if (idTipo) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.idTipo,
                                    referencedTable:
                                        $$ActividadesTableReferences
                                            ._idTipoTable(db),
                                    referencedColumn:
                                        $$ActividadesTableReferences
                                            ._idTipoTable(db)
                                            .idTipo,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (puntoRutasRefs)
                        await $_getPrefetchedData<
                          Actividad,
                          $ActividadesTable,
                          PuntoRuta
                        >(
                          currentTable: table,
                          referencedTable: $$ActividadesTableReferences
                              ._puntoRutasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ActividadesTableReferences(
                                db,
                                table,
                                p0,
                              ).puntoRutasRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.idActividad == item.idActividad,
                              ),
                          typedResults: items,
                        ),
                      if (sesionEntrenamientosRefs)
                        await $_getPrefetchedData<
                          Actividad,
                          $ActividadesTable,
                          SesionEntrenamiento
                        >(
                          currentTable: table,
                          referencedTable: $$ActividadesTableReferences
                              ._sesionEntrenamientosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ActividadesTableReferences(
                                db,
                                table,
                                p0,
                              ).sesionEntrenamientosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) =>
                                    e.idActividadRelacionada ==
                                    item.idActividad,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ActividadesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActividadesTable,
      Actividad,
      $$ActividadesTableFilterComposer,
      $$ActividadesTableOrderingComposer,
      $$ActividadesTableAnnotationComposer,
      $$ActividadesTableCreateCompanionBuilder,
      $$ActividadesTableUpdateCompanionBuilder,
      (Actividad, $$ActividadesTableReferences),
      Actividad,
      PrefetchHooks Function({
        bool idUsuario,
        bool idTipo,
        bool puntoRutasRefs,
        bool sesionEntrenamientosRefs,
      })
    >;
typedef $$PuntoRutasTableCreateCompanionBuilder =
    PuntoRutasCompanion Function({
      Value<int> idPunto,
      required int idActividad,
      required double latitud,
      required double longitud,
      Value<double?> altitudMetros,
      required int timestampRelativoSeg,
      Value<double?> velocidadInstantaneaMs,
      Value<int?> distanciaDesdeInicioMetros,
      Value<int?> frecuenciaCardiaca,
    });
typedef $$PuntoRutasTableUpdateCompanionBuilder =
    PuntoRutasCompanion Function({
      Value<int> idPunto,
      Value<int> idActividad,
      Value<double> latitud,
      Value<double> longitud,
      Value<double?> altitudMetros,
      Value<int> timestampRelativoSeg,
      Value<double?> velocidadInstantaneaMs,
      Value<int?> distanciaDesdeInicioMetros,
      Value<int?> frecuenciaCardiaca,
    });

final class $$PuntoRutasTableReferences
    extends BaseReferences<_$AppDatabase, $PuntoRutasTable, PuntoRuta> {
  $$PuntoRutasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ActividadesTable _idActividadTable(_$AppDatabase db) =>
      db.actividades.createAlias(
        $_aliasNameGenerator(
          db.puntoRutas.idActividad,
          db.actividades.idActividad,
        ),
      );

  $$ActividadesTableProcessedTableManager get idActividad {
    final $_column = $_itemColumn<int>('id_actividad')!;

    final manager = $$ActividadesTableTableManager(
      $_db,
      $_db.actividades,
    ).filter((f) => f.idActividad.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idActividadTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PuntoRutasTableFilterComposer
    extends Composer<_$AppDatabase, $PuntoRutasTable> {
  $$PuntoRutasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get idPunto => $composableBuilder(
    column: $table.idPunto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitud => $composableBuilder(
    column: $table.latitud,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitud => $composableBuilder(
    column: $table.longitud,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get altitudMetros => $composableBuilder(
    column: $table.altitudMetros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampRelativoSeg => $composableBuilder(
    column: $table.timestampRelativoSeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get velocidadInstantaneaMs => $composableBuilder(
    column: $table.velocidadInstantaneaMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get distanciaDesdeInicioMetros => $composableBuilder(
    column: $table.distanciaDesdeInicioMetros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get frecuenciaCardiaca => $composableBuilder(
    column: $table.frecuenciaCardiaca,
    builder: (column) => ColumnFilters(column),
  );

  $$ActividadesTableFilterComposer get idActividad {
    final $$ActividadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idActividad,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.idActividad,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableFilterComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PuntoRutasTableOrderingComposer
    extends Composer<_$AppDatabase, $PuntoRutasTable> {
  $$PuntoRutasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get idPunto => $composableBuilder(
    column: $table.idPunto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitud => $composableBuilder(
    column: $table.latitud,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitud => $composableBuilder(
    column: $table.longitud,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get altitudMetros => $composableBuilder(
    column: $table.altitudMetros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampRelativoSeg => $composableBuilder(
    column: $table.timestampRelativoSeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get velocidadInstantaneaMs => $composableBuilder(
    column: $table.velocidadInstantaneaMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanciaDesdeInicioMetros => $composableBuilder(
    column: $table.distanciaDesdeInicioMetros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get frecuenciaCardiaca => $composableBuilder(
    column: $table.frecuenciaCardiaca,
    builder: (column) => ColumnOrderings(column),
  );

  $$ActividadesTableOrderingComposer get idActividad {
    final $$ActividadesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idActividad,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.idActividad,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableOrderingComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PuntoRutasTableAnnotationComposer
    extends Composer<_$AppDatabase, $PuntoRutasTable> {
  $$PuntoRutasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get idPunto =>
      $composableBuilder(column: $table.idPunto, builder: (column) => column);

  GeneratedColumn<double> get latitud =>
      $composableBuilder(column: $table.latitud, builder: (column) => column);

  GeneratedColumn<double> get longitud =>
      $composableBuilder(column: $table.longitud, builder: (column) => column);

  GeneratedColumn<double> get altitudMetros => $composableBuilder(
    column: $table.altitudMetros,
    builder: (column) => column,
  );

  GeneratedColumn<int> get timestampRelativoSeg => $composableBuilder(
    column: $table.timestampRelativoSeg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get velocidadInstantaneaMs => $composableBuilder(
    column: $table.velocidadInstantaneaMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get distanciaDesdeInicioMetros => $composableBuilder(
    column: $table.distanciaDesdeInicioMetros,
    builder: (column) => column,
  );

  GeneratedColumn<int> get frecuenciaCardiaca => $composableBuilder(
    column: $table.frecuenciaCardiaca,
    builder: (column) => column,
  );

  $$ActividadesTableAnnotationComposer get idActividad {
    final $$ActividadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idActividad,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.idActividad,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableAnnotationComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PuntoRutasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PuntoRutasTable,
          PuntoRuta,
          $$PuntoRutasTableFilterComposer,
          $$PuntoRutasTableOrderingComposer,
          $$PuntoRutasTableAnnotationComposer,
          $$PuntoRutasTableCreateCompanionBuilder,
          $$PuntoRutasTableUpdateCompanionBuilder,
          (PuntoRuta, $$PuntoRutasTableReferences),
          PuntoRuta,
          PrefetchHooks Function({bool idActividad})
        > {
  $$PuntoRutasTableTableManager(_$AppDatabase db, $PuntoRutasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PuntoRutasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PuntoRutasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PuntoRutasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> idPunto = const Value.absent(),
                Value<int> idActividad = const Value.absent(),
                Value<double> latitud = const Value.absent(),
                Value<double> longitud = const Value.absent(),
                Value<double?> altitudMetros = const Value.absent(),
                Value<int> timestampRelativoSeg = const Value.absent(),
                Value<double?> velocidadInstantaneaMs = const Value.absent(),
                Value<int?> distanciaDesdeInicioMetros = const Value.absent(),
                Value<int?> frecuenciaCardiaca = const Value.absent(),
              }) => PuntoRutasCompanion(
                idPunto: idPunto,
                idActividad: idActividad,
                latitud: latitud,
                longitud: longitud,
                altitudMetros: altitudMetros,
                timestampRelativoSeg: timestampRelativoSeg,
                velocidadInstantaneaMs: velocidadInstantaneaMs,
                distanciaDesdeInicioMetros: distanciaDesdeInicioMetros,
                frecuenciaCardiaca: frecuenciaCardiaca,
              ),
          createCompanionCallback:
              ({
                Value<int> idPunto = const Value.absent(),
                required int idActividad,
                required double latitud,
                required double longitud,
                Value<double?> altitudMetros = const Value.absent(),
                required int timestampRelativoSeg,
                Value<double?> velocidadInstantaneaMs = const Value.absent(),
                Value<int?> distanciaDesdeInicioMetros = const Value.absent(),
                Value<int?> frecuenciaCardiaca = const Value.absent(),
              }) => PuntoRutasCompanion.insert(
                idPunto: idPunto,
                idActividad: idActividad,
                latitud: latitud,
                longitud: longitud,
                altitudMetros: altitudMetros,
                timestampRelativoSeg: timestampRelativoSeg,
                velocidadInstantaneaMs: velocidadInstantaneaMs,
                distanciaDesdeInicioMetros: distanciaDesdeInicioMetros,
                frecuenciaCardiaca: frecuenciaCardiaca,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PuntoRutasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({idActividad = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (idActividad) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.idActividad,
                                referencedTable: $$PuntoRutasTableReferences
                                    ._idActividadTable(db),
                                referencedColumn: $$PuntoRutasTableReferences
                                    ._idActividadTable(db)
                                    .idActividad,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PuntoRutasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PuntoRutasTable,
      PuntoRuta,
      $$PuntoRutasTableFilterComposer,
      $$PuntoRutasTableOrderingComposer,
      $$PuntoRutasTableAnnotationComposer,
      $$PuntoRutasTableCreateCompanionBuilder,
      $$PuntoRutasTableUpdateCompanionBuilder,
      (PuntoRuta, $$PuntoRutasTableReferences),
      PuntoRuta,
      PrefetchHooks Function({bool idActividad})
    >;
typedef $$AnalisisRendimientosTableCreateCompanionBuilder =
    AnalisisRendimientosCompanion Function({
      Value<int> idAnalisis,
      required int idUsuario,
      required DateTime periodo,
      Value<double> totalKm,
      Value<int> totalActividades,
      Value<int> totalTiempoSegundos,
      Value<double?> promedioVelocidadMs,
      Value<int> totalCalorias,
      Value<int?> tipoActividadMasRealizada,
      Value<double> mejorDistanciaKm,
      Value<DateTime> fechaActualizacion,
    });
typedef $$AnalisisRendimientosTableUpdateCompanionBuilder =
    AnalisisRendimientosCompanion Function({
      Value<int> idAnalisis,
      Value<int> idUsuario,
      Value<DateTime> periodo,
      Value<double> totalKm,
      Value<int> totalActividades,
      Value<int> totalTiempoSegundos,
      Value<double?> promedioVelocidadMs,
      Value<int> totalCalorias,
      Value<int?> tipoActividadMasRealizada,
      Value<double> mejorDistanciaKm,
      Value<DateTime> fechaActualizacion,
    });

final class $$AnalisisRendimientosTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AnalisisRendimientosTable,
          AnalisisRendimiento
        > {
  $$AnalisisRendimientosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsuariosTable _idUsuarioTable(_$AppDatabase db) =>
      db.usuarios.createAlias(
        $_aliasNameGenerator(
          db.analisisRendimientos.idUsuario,
          db.usuarios.idUsuario,
        ),
      );

  $$UsuariosTableProcessedTableManager get idUsuario {
    final $_column = $_itemColumn<int>('id_usuario')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.idUsuario.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idUsuarioTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TipoActividadesTable _tipoActividadMasRealizadaTable(
    _$AppDatabase db,
  ) => db.tipoActividades.createAlias(
    $_aliasNameGenerator(
      db.analisisRendimientos.tipoActividadMasRealizada,
      db.tipoActividades.idTipo,
    ),
  );

  $$TipoActividadesTableProcessedTableManager? get tipoActividadMasRealizada {
    final $_column = $_itemColumn<int>('tipo_actividad_mas_realizada');
    if ($_column == null) return null;
    final manager = $$TipoActividadesTableTableManager(
      $_db,
      $_db.tipoActividades,
    ).filter((f) => f.idTipo.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _tipoActividadMasRealizadaTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AnalisisRendimientosTableFilterComposer
    extends Composer<_$AppDatabase, $AnalisisRendimientosTable> {
  $$AnalisisRendimientosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get idAnalisis => $composableBuilder(
    column: $table.idAnalisis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get periodo => $composableBuilder(
    column: $table.periodo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalKm => $composableBuilder(
    column: $table.totalKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalActividades => $composableBuilder(
    column: $table.totalActividades,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalTiempoSegundos => $composableBuilder(
    column: $table.totalTiempoSegundos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get promedioVelocidadMs => $composableBuilder(
    column: $table.promedioVelocidadMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalCalorias => $composableBuilder(
    column: $table.totalCalorias,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get mejorDistanciaKm => $composableBuilder(
    column: $table.mejorDistanciaKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaActualizacion => $composableBuilder(
    column: $table.fechaActualizacion,
    builder: (column) => ColumnFilters(column),
  );

  $$UsuariosTableFilterComposer get idUsuario {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TipoActividadesTableFilterComposer get tipoActividadMasRealizada {
    final $$TipoActividadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tipoActividadMasRealizada,
      referencedTable: $db.tipoActividades,
      getReferencedColumn: (t) => t.idTipo,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TipoActividadesTableFilterComposer(
            $db: $db,
            $table: $db.tipoActividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnalisisRendimientosTableOrderingComposer
    extends Composer<_$AppDatabase, $AnalisisRendimientosTable> {
  $$AnalisisRendimientosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get idAnalisis => $composableBuilder(
    column: $table.idAnalisis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get periodo => $composableBuilder(
    column: $table.periodo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalKm => $composableBuilder(
    column: $table.totalKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalActividades => $composableBuilder(
    column: $table.totalActividades,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalTiempoSegundos => $composableBuilder(
    column: $table.totalTiempoSegundos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get promedioVelocidadMs => $composableBuilder(
    column: $table.promedioVelocidadMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalCalorias => $composableBuilder(
    column: $table.totalCalorias,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get mejorDistanciaKm => $composableBuilder(
    column: $table.mejorDistanciaKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaActualizacion => $composableBuilder(
    column: $table.fechaActualizacion,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsuariosTableOrderingComposer get idUsuario {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TipoActividadesTableOrderingComposer get tipoActividadMasRealizada {
    final $$TipoActividadesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tipoActividadMasRealizada,
      referencedTable: $db.tipoActividades,
      getReferencedColumn: (t) => t.idTipo,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TipoActividadesTableOrderingComposer(
            $db: $db,
            $table: $db.tipoActividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnalisisRendimientosTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnalisisRendimientosTable> {
  $$AnalisisRendimientosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get idAnalisis => $composableBuilder(
    column: $table.idAnalisis,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get periodo =>
      $composableBuilder(column: $table.periodo, builder: (column) => column);

  GeneratedColumn<double> get totalKm =>
      $composableBuilder(column: $table.totalKm, builder: (column) => column);

  GeneratedColumn<int> get totalActividades => $composableBuilder(
    column: $table.totalActividades,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalTiempoSegundos => $composableBuilder(
    column: $table.totalTiempoSegundos,
    builder: (column) => column,
  );

  GeneratedColumn<double> get promedioVelocidadMs => $composableBuilder(
    column: $table.promedioVelocidadMs,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalCalorias => $composableBuilder(
    column: $table.totalCalorias,
    builder: (column) => column,
  );

  GeneratedColumn<double> get mejorDistanciaKm => $composableBuilder(
    column: $table.mejorDistanciaKm,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaActualizacion => $composableBuilder(
    column: $table.fechaActualizacion,
    builder: (column) => column,
  );

  $$UsuariosTableAnnotationComposer get idUsuario {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TipoActividadesTableAnnotationComposer get tipoActividadMasRealizada {
    final $$TipoActividadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tipoActividadMasRealizada,
      referencedTable: $db.tipoActividades,
      getReferencedColumn: (t) => t.idTipo,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TipoActividadesTableAnnotationComposer(
            $db: $db,
            $table: $db.tipoActividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnalisisRendimientosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnalisisRendimientosTable,
          AnalisisRendimiento,
          $$AnalisisRendimientosTableFilterComposer,
          $$AnalisisRendimientosTableOrderingComposer,
          $$AnalisisRendimientosTableAnnotationComposer,
          $$AnalisisRendimientosTableCreateCompanionBuilder,
          $$AnalisisRendimientosTableUpdateCompanionBuilder,
          (AnalisisRendimiento, $$AnalisisRendimientosTableReferences),
          AnalisisRendimiento,
          PrefetchHooks Function({
            bool idUsuario,
            bool tipoActividadMasRealizada,
          })
        > {
  $$AnalisisRendimientosTableTableManager(
    _$AppDatabase db,
    $AnalisisRendimientosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnalisisRendimientosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnalisisRendimientosTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AnalisisRendimientosTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> idAnalisis = const Value.absent(),
                Value<int> idUsuario = const Value.absent(),
                Value<DateTime> periodo = const Value.absent(),
                Value<double> totalKm = const Value.absent(),
                Value<int> totalActividades = const Value.absent(),
                Value<int> totalTiempoSegundos = const Value.absent(),
                Value<double?> promedioVelocidadMs = const Value.absent(),
                Value<int> totalCalorias = const Value.absent(),
                Value<int?> tipoActividadMasRealizada = const Value.absent(),
                Value<double> mejorDistanciaKm = const Value.absent(),
                Value<DateTime> fechaActualizacion = const Value.absent(),
              }) => AnalisisRendimientosCompanion(
                idAnalisis: idAnalisis,
                idUsuario: idUsuario,
                periodo: periodo,
                totalKm: totalKm,
                totalActividades: totalActividades,
                totalTiempoSegundos: totalTiempoSegundos,
                promedioVelocidadMs: promedioVelocidadMs,
                totalCalorias: totalCalorias,
                tipoActividadMasRealizada: tipoActividadMasRealizada,
                mejorDistanciaKm: mejorDistanciaKm,
                fechaActualizacion: fechaActualizacion,
              ),
          createCompanionCallback:
              ({
                Value<int> idAnalisis = const Value.absent(),
                required int idUsuario,
                required DateTime periodo,
                Value<double> totalKm = const Value.absent(),
                Value<int> totalActividades = const Value.absent(),
                Value<int> totalTiempoSegundos = const Value.absent(),
                Value<double?> promedioVelocidadMs = const Value.absent(),
                Value<int> totalCalorias = const Value.absent(),
                Value<int?> tipoActividadMasRealizada = const Value.absent(),
                Value<double> mejorDistanciaKm = const Value.absent(),
                Value<DateTime> fechaActualizacion = const Value.absent(),
              }) => AnalisisRendimientosCompanion.insert(
                idAnalisis: idAnalisis,
                idUsuario: idUsuario,
                periodo: periodo,
                totalKm: totalKm,
                totalActividades: totalActividades,
                totalTiempoSegundos: totalTiempoSegundos,
                promedioVelocidadMs: promedioVelocidadMs,
                totalCalorias: totalCalorias,
                tipoActividadMasRealizada: tipoActividadMasRealizada,
                mejorDistanciaKm: mejorDistanciaKm,
                fechaActualizacion: fechaActualizacion,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AnalisisRendimientosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({idUsuario = false, tipoActividadMasRealizada = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (idUsuario) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.idUsuario,
                                    referencedTable:
                                        $$AnalisisRendimientosTableReferences
                                            ._idUsuarioTable(db),
                                    referencedColumn:
                                        $$AnalisisRendimientosTableReferences
                                            ._idUsuarioTable(db)
                                            .idUsuario,
                                  )
                                  as T;
                        }
                        if (tipoActividadMasRealizada) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn:
                                        table.tipoActividadMasRealizada,
                                    referencedTable:
                                        $$AnalisisRendimientosTableReferences
                                            ._tipoActividadMasRealizadaTable(
                                              db,
                                            ),
                                    referencedColumn:
                                        $$AnalisisRendimientosTableReferences
                                            ._tipoActividadMasRealizadaTable(db)
                                            .idTipo,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$AnalisisRendimientosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnalisisRendimientosTable,
      AnalisisRendimiento,
      $$AnalisisRendimientosTableFilterComposer,
      $$AnalisisRendimientosTableOrderingComposer,
      $$AnalisisRendimientosTableAnnotationComposer,
      $$AnalisisRendimientosTableCreateCompanionBuilder,
      $$AnalisisRendimientosTableUpdateCompanionBuilder,
      (AnalisisRendimiento, $$AnalisisRendimientosTableReferences),
      AnalisisRendimiento,
      PrefetchHooks Function({bool idUsuario, bool tipoActividadMasRealizada})
    >;
typedef $$SesionEntrenamientosTableCreateCompanionBuilder =
    SesionEntrenamientosCompanion Function({
      Value<int> idSesion,
      required int idUsuario,
      required String titulo,
      Value<String?> descripcion,
      Value<String> tipoEntrenamiento,
      Value<double?> objetivoDistanciaKm,
      Value<int?> objetivoTiempoSegundos,
      Value<DateTime?> fechaProgramada,
      Value<bool> completada,
      Value<int?> idActividadRelacionada,
      Value<DateTime> fechaCreacion,
    });
typedef $$SesionEntrenamientosTableUpdateCompanionBuilder =
    SesionEntrenamientosCompanion Function({
      Value<int> idSesion,
      Value<int> idUsuario,
      Value<String> titulo,
      Value<String?> descripcion,
      Value<String> tipoEntrenamiento,
      Value<double?> objetivoDistanciaKm,
      Value<int?> objetivoTiempoSegundos,
      Value<DateTime?> fechaProgramada,
      Value<bool> completada,
      Value<int?> idActividadRelacionada,
      Value<DateTime> fechaCreacion,
    });

final class $$SesionEntrenamientosTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SesionEntrenamientosTable,
          SesionEntrenamiento
        > {
  $$SesionEntrenamientosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsuariosTable _idUsuarioTable(_$AppDatabase db) =>
      db.usuarios.createAlias(
        $_aliasNameGenerator(
          db.sesionEntrenamientos.idUsuario,
          db.usuarios.idUsuario,
        ),
      );

  $$UsuariosTableProcessedTableManager get idUsuario {
    final $_column = $_itemColumn<int>('id_usuario')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.idUsuario.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idUsuarioTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ActividadesTable _idActividadRelacionadaTable(_$AppDatabase db) =>
      db.actividades.createAlias(
        $_aliasNameGenerator(
          db.sesionEntrenamientos.idActividadRelacionada,
          db.actividades.idActividad,
        ),
      );

  $$ActividadesTableProcessedTableManager? get idActividadRelacionada {
    final $_column = $_itemColumn<int>('id_actividad_relacionada');
    if ($_column == null) return null;
    final manager = $$ActividadesTableTableManager(
      $_db,
      $_db.actividades,
    ).filter((f) => f.idActividad.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(
      _idActividadRelacionadaTable($_db),
    );
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SesionEntrenamientosTableFilterComposer
    extends Composer<_$AppDatabase, $SesionEntrenamientosTable> {
  $$SesionEntrenamientosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get idSesion => $composableBuilder(
    column: $table.idSesion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoEntrenamiento => $composableBuilder(
    column: $table.tipoEntrenamiento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get objetivoDistanciaKm => $composableBuilder(
    column: $table.objetivoDistanciaKm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get objetivoTiempoSegundos => $composableBuilder(
    column: $table.objetivoTiempoSegundos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaProgramada => $composableBuilder(
    column: $table.fechaProgramada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completada => $composableBuilder(
    column: $table.completada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => ColumnFilters(column),
  );

  $$UsuariosTableFilterComposer get idUsuario {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ActividadesTableFilterComposer get idActividadRelacionada {
    final $$ActividadesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idActividadRelacionada,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.idActividad,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableFilterComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SesionEntrenamientosTableOrderingComposer
    extends Composer<_$AppDatabase, $SesionEntrenamientosTable> {
  $$SesionEntrenamientosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get idSesion => $composableBuilder(
    column: $table.idSesion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoEntrenamiento => $composableBuilder(
    column: $table.tipoEntrenamiento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get objetivoDistanciaKm => $composableBuilder(
    column: $table.objetivoDistanciaKm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get objetivoTiempoSegundos => $composableBuilder(
    column: $table.objetivoTiempoSegundos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaProgramada => $composableBuilder(
    column: $table.fechaProgramada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completada => $composableBuilder(
    column: $table.completada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsuariosTableOrderingComposer get idUsuario {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ActividadesTableOrderingComposer get idActividadRelacionada {
    final $$ActividadesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idActividadRelacionada,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.idActividad,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableOrderingComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SesionEntrenamientosTableAnnotationComposer
    extends Composer<_$AppDatabase, $SesionEntrenamientosTable> {
  $$SesionEntrenamientosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get idSesion =>
      $composableBuilder(column: $table.idSesion, builder: (column) => column);

  GeneratedColumn<String> get titulo =>
      $composableBuilder(column: $table.titulo, builder: (column) => column);

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoEntrenamiento => $composableBuilder(
    column: $table.tipoEntrenamiento,
    builder: (column) => column,
  );

  GeneratedColumn<double> get objetivoDistanciaKm => $composableBuilder(
    column: $table.objetivoDistanciaKm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get objetivoTiempoSegundos => $composableBuilder(
    column: $table.objetivoTiempoSegundos,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaProgramada => $composableBuilder(
    column: $table.fechaProgramada,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get completada => $composableBuilder(
    column: $table.completada,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => column,
  );

  $$UsuariosTableAnnotationComposer get idUsuario {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ActividadesTableAnnotationComposer get idActividadRelacionada {
    final $$ActividadesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idActividadRelacionada,
      referencedTable: $db.actividades,
      getReferencedColumn: (t) => t.idActividad,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ActividadesTableAnnotationComposer(
            $db: $db,
            $table: $db.actividades,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SesionEntrenamientosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SesionEntrenamientosTable,
          SesionEntrenamiento,
          $$SesionEntrenamientosTableFilterComposer,
          $$SesionEntrenamientosTableOrderingComposer,
          $$SesionEntrenamientosTableAnnotationComposer,
          $$SesionEntrenamientosTableCreateCompanionBuilder,
          $$SesionEntrenamientosTableUpdateCompanionBuilder,
          (SesionEntrenamiento, $$SesionEntrenamientosTableReferences),
          SesionEntrenamiento,
          PrefetchHooks Function({bool idUsuario, bool idActividadRelacionada})
        > {
  $$SesionEntrenamientosTableTableManager(
    _$AppDatabase db,
    $SesionEntrenamientosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SesionEntrenamientosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SesionEntrenamientosTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SesionEntrenamientosTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> idSesion = const Value.absent(),
                Value<int> idUsuario = const Value.absent(),
                Value<String> titulo = const Value.absent(),
                Value<String?> descripcion = const Value.absent(),
                Value<String> tipoEntrenamiento = const Value.absent(),
                Value<double?> objetivoDistanciaKm = const Value.absent(),
                Value<int?> objetivoTiempoSegundos = const Value.absent(),
                Value<DateTime?> fechaProgramada = const Value.absent(),
                Value<bool> completada = const Value.absent(),
                Value<int?> idActividadRelacionada = const Value.absent(),
                Value<DateTime> fechaCreacion = const Value.absent(),
              }) => SesionEntrenamientosCompanion(
                idSesion: idSesion,
                idUsuario: idUsuario,
                titulo: titulo,
                descripcion: descripcion,
                tipoEntrenamiento: tipoEntrenamiento,
                objetivoDistanciaKm: objetivoDistanciaKm,
                objetivoTiempoSegundos: objetivoTiempoSegundos,
                fechaProgramada: fechaProgramada,
                completada: completada,
                idActividadRelacionada: idActividadRelacionada,
                fechaCreacion: fechaCreacion,
              ),
          createCompanionCallback:
              ({
                Value<int> idSesion = const Value.absent(),
                required int idUsuario,
                required String titulo,
                Value<String?> descripcion = const Value.absent(),
                Value<String> tipoEntrenamiento = const Value.absent(),
                Value<double?> objetivoDistanciaKm = const Value.absent(),
                Value<int?> objetivoTiempoSegundos = const Value.absent(),
                Value<DateTime?> fechaProgramada = const Value.absent(),
                Value<bool> completada = const Value.absent(),
                Value<int?> idActividadRelacionada = const Value.absent(),
                Value<DateTime> fechaCreacion = const Value.absent(),
              }) => SesionEntrenamientosCompanion.insert(
                idSesion: idSesion,
                idUsuario: idUsuario,
                titulo: titulo,
                descripcion: descripcion,
                tipoEntrenamiento: tipoEntrenamiento,
                objetivoDistanciaKm: objetivoDistanciaKm,
                objetivoTiempoSegundos: objetivoTiempoSegundos,
                fechaProgramada: fechaProgramada,
                completada: completada,
                idActividadRelacionada: idActividadRelacionada,
                fechaCreacion: fechaCreacion,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SesionEntrenamientosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({idUsuario = false, idActividadRelacionada = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (idUsuario) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.idUsuario,
                                    referencedTable:
                                        $$SesionEntrenamientosTableReferences
                                            ._idUsuarioTable(db),
                                    referencedColumn:
                                        $$SesionEntrenamientosTableReferences
                                            ._idUsuarioTable(db)
                                            .idUsuario,
                                  )
                                  as T;
                        }
                        if (idActividadRelacionada) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.idActividadRelacionada,
                                    referencedTable:
                                        $$SesionEntrenamientosTableReferences
                                            ._idActividadRelacionadaTable(db),
                                    referencedColumn:
                                        $$SesionEntrenamientosTableReferences
                                            ._idActividadRelacionadaTable(db)
                                            .idActividad,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$SesionEntrenamientosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SesionEntrenamientosTable,
      SesionEntrenamiento,
      $$SesionEntrenamientosTableFilterComposer,
      $$SesionEntrenamientosTableOrderingComposer,
      $$SesionEntrenamientosTableAnnotationComposer,
      $$SesionEntrenamientosTableCreateCompanionBuilder,
      $$SesionEntrenamientosTableUpdateCompanionBuilder,
      (SesionEntrenamiento, $$SesionEntrenamientosTableReferences),
      SesionEntrenamiento,
      PrefetchHooks Function({bool idUsuario, bool idActividadRelacionada})
    >;
typedef $$LogSincronizacionesTableCreateCompanionBuilder =
    LogSincronizacionesCompanion Function({
      Value<int> idLog,
      required int idUsuario,
      required String entidad,
      required int idEntidadLocal,
      Value<int?> idEntidadRemoto,
      required String operacion,
      Value<String> estado,
      Value<DateTime?> fechaIntento,
      Value<String?> errorMensaje,
      Value<DateTime> fechaCreacion,
    });
typedef $$LogSincronizacionesTableUpdateCompanionBuilder =
    LogSincronizacionesCompanion Function({
      Value<int> idLog,
      Value<int> idUsuario,
      Value<String> entidad,
      Value<int> idEntidadLocal,
      Value<int?> idEntidadRemoto,
      Value<String> operacion,
      Value<String> estado,
      Value<DateTime?> fechaIntento,
      Value<String?> errorMensaje,
      Value<DateTime> fechaCreacion,
    });

final class $$LogSincronizacionesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LogSincronizacionesTable,
          LogSincronizacion
        > {
  $$LogSincronizacionesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $UsuariosTable _idUsuarioTable(_$AppDatabase db) =>
      db.usuarios.createAlias(
        $_aliasNameGenerator(
          db.logSincronizaciones.idUsuario,
          db.usuarios.idUsuario,
        ),
      );

  $$UsuariosTableProcessedTableManager get idUsuario {
    final $_column = $_itemColumn<int>('id_usuario')!;

    final manager = $$UsuariosTableTableManager(
      $_db,
      $_db.usuarios,
    ).filter((f) => f.idUsuario.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_idUsuarioTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LogSincronizacionesTableFilterComposer
    extends Composer<_$AppDatabase, $LogSincronizacionesTable> {
  $$LogSincronizacionesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get idLog => $composableBuilder(
    column: $table.idLog,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entidad => $composableBuilder(
    column: $table.entidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get idEntidadLocal => $composableBuilder(
    column: $table.idEntidadLocal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get idEntidadRemoto => $composableBuilder(
    column: $table.idEntidadRemoto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operacion => $composableBuilder(
    column: $table.operacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaIntento => $composableBuilder(
    column: $table.fechaIntento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorMensaje => $composableBuilder(
    column: $table.errorMensaje,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => ColumnFilters(column),
  );

  $$UsuariosTableFilterComposer get idUsuario {
    final $$UsuariosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableFilterComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LogSincronizacionesTableOrderingComposer
    extends Composer<_$AppDatabase, $LogSincronizacionesTable> {
  $$LogSincronizacionesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get idLog => $composableBuilder(
    column: $table.idLog,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entidad => $composableBuilder(
    column: $table.entidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get idEntidadLocal => $composableBuilder(
    column: $table.idEntidadLocal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get idEntidadRemoto => $composableBuilder(
    column: $table.idEntidadRemoto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operacion => $composableBuilder(
    column: $table.operacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaIntento => $composableBuilder(
    column: $table.fechaIntento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorMensaje => $composableBuilder(
    column: $table.errorMensaje,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => ColumnOrderings(column),
  );

  $$UsuariosTableOrderingComposer get idUsuario {
    final $$UsuariosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableOrderingComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LogSincronizacionesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LogSincronizacionesTable> {
  $$LogSincronizacionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get idLog =>
      $composableBuilder(column: $table.idLog, builder: (column) => column);

  GeneratedColumn<String> get entidad =>
      $composableBuilder(column: $table.entidad, builder: (column) => column);

  GeneratedColumn<int> get idEntidadLocal => $composableBuilder(
    column: $table.idEntidadLocal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get idEntidadRemoto => $composableBuilder(
    column: $table.idEntidadRemoto,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operacion =>
      $composableBuilder(column: $table.operacion, builder: (column) => column);

  GeneratedColumn<String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaIntento => $composableBuilder(
    column: $table.fechaIntento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorMensaje => $composableBuilder(
    column: $table.errorMensaje,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaCreacion => $composableBuilder(
    column: $table.fechaCreacion,
    builder: (column) => column,
  );

  $$UsuariosTableAnnotationComposer get idUsuario {
    final $$UsuariosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.idUsuario,
      referencedTable: $db.usuarios,
      getReferencedColumn: (t) => t.idUsuario,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsuariosTableAnnotationComposer(
            $db: $db,
            $table: $db.usuarios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LogSincronizacionesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LogSincronizacionesTable,
          LogSincronizacion,
          $$LogSincronizacionesTableFilterComposer,
          $$LogSincronizacionesTableOrderingComposer,
          $$LogSincronizacionesTableAnnotationComposer,
          $$LogSincronizacionesTableCreateCompanionBuilder,
          $$LogSincronizacionesTableUpdateCompanionBuilder,
          (LogSincronizacion, $$LogSincronizacionesTableReferences),
          LogSincronizacion,
          PrefetchHooks Function({bool idUsuario})
        > {
  $$LogSincronizacionesTableTableManager(
    _$AppDatabase db,
    $LogSincronizacionesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LogSincronizacionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LogSincronizacionesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LogSincronizacionesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> idLog = const Value.absent(),
                Value<int> idUsuario = const Value.absent(),
                Value<String> entidad = const Value.absent(),
                Value<int> idEntidadLocal = const Value.absent(),
                Value<int?> idEntidadRemoto = const Value.absent(),
                Value<String> operacion = const Value.absent(),
                Value<String> estado = const Value.absent(),
                Value<DateTime?> fechaIntento = const Value.absent(),
                Value<String?> errorMensaje = const Value.absent(),
                Value<DateTime> fechaCreacion = const Value.absent(),
              }) => LogSincronizacionesCompanion(
                idLog: idLog,
                idUsuario: idUsuario,
                entidad: entidad,
                idEntidadLocal: idEntidadLocal,
                idEntidadRemoto: idEntidadRemoto,
                operacion: operacion,
                estado: estado,
                fechaIntento: fechaIntento,
                errorMensaje: errorMensaje,
                fechaCreacion: fechaCreacion,
              ),
          createCompanionCallback:
              ({
                Value<int> idLog = const Value.absent(),
                required int idUsuario,
                required String entidad,
                required int idEntidadLocal,
                Value<int?> idEntidadRemoto = const Value.absent(),
                required String operacion,
                Value<String> estado = const Value.absent(),
                Value<DateTime?> fechaIntento = const Value.absent(),
                Value<String?> errorMensaje = const Value.absent(),
                Value<DateTime> fechaCreacion = const Value.absent(),
              }) => LogSincronizacionesCompanion.insert(
                idLog: idLog,
                idUsuario: idUsuario,
                entidad: entidad,
                idEntidadLocal: idEntidadLocal,
                idEntidadRemoto: idEntidadRemoto,
                operacion: operacion,
                estado: estado,
                fechaIntento: fechaIntento,
                errorMensaje: errorMensaje,
                fechaCreacion: fechaCreacion,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LogSincronizacionesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({idUsuario = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (idUsuario) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.idUsuario,
                                referencedTable:
                                    $$LogSincronizacionesTableReferences
                                        ._idUsuarioTable(db),
                                referencedColumn:
                                    $$LogSincronizacionesTableReferences
                                        ._idUsuarioTable(db)
                                        .idUsuario,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LogSincronizacionesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LogSincronizacionesTable,
      LogSincronizacion,
      $$LogSincronizacionesTableFilterComposer,
      $$LogSincronizacionesTableOrderingComposer,
      $$LogSincronizacionesTableAnnotationComposer,
      $$LogSincronizacionesTableCreateCompanionBuilder,
      $$LogSincronizacionesTableUpdateCompanionBuilder,
      (LogSincronizacion, $$LogSincronizacionesTableReferences),
      LogSincronizacion,
      PrefetchHooks Function({bool idUsuario})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsuariosTableTableManager get usuarios =>
      $$UsuariosTableTableManager(_db, _db.usuarios);
  $$TipoActividadesTableTableManager get tipoActividades =>
      $$TipoActividadesTableTableManager(_db, _db.tipoActividades);
  $$ActividadesTableTableManager get actividades =>
      $$ActividadesTableTableManager(_db, _db.actividades);
  $$PuntoRutasTableTableManager get puntoRutas =>
      $$PuntoRutasTableTableManager(_db, _db.puntoRutas);
  $$AnalisisRendimientosTableTableManager get analisisRendimientos =>
      $$AnalisisRendimientosTableTableManager(_db, _db.analisisRendimientos);
  $$SesionEntrenamientosTableTableManager get sesionEntrenamientos =>
      $$SesionEntrenamientosTableTableManager(_db, _db.sesionEntrenamientos);
  $$LogSincronizacionesTableTableManager get logSincronizaciones =>
      $$LogSincronizacionesTableTableManager(_db, _db.logSincronizaciones);
}
