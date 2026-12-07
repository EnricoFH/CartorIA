// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banco_local.dart';

// ignore_for_file: type=lint
class $ContasTable extends Contas
    with TableInfo<$ContasTable, ContaRegistrada> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cpfMeta = const VerificationMeta('cpf');
  @override
  late final GeneratedColumn<String> cpf = GeneratedColumn<String>(
    'cpf',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _telefoneMeta = const VerificationMeta(
    'telefone',
  );
  @override
  late final GeneratedColumn<String> telefone = GeneratedColumn<String>(
    'telefone',
    aliasedName,
    false,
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
  static const VerificationMeta _perfilMeta = const VerificationMeta('perfil');
  @override
  late final GeneratedColumn<String> perfil = GeneratedColumn<String>(
    'perfil',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _salMeta = const VerificationMeta('sal');
  @override
  late final GeneratedColumn<String> sal = GeneratedColumn<String>(
    'sal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hashMeta = const VerificationMeta('hash');
  @override
  late final GeneratedColumn<String> hash = GeneratedColumn<String>(
    'hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nome,
    cpf,
    telefone,
    email,
    perfil,
    sal,
    hash,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contas';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContaRegistrada> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('cpf')) {
      context.handle(
        _cpfMeta,
        cpf.isAcceptableOrUnknown(data['cpf']!, _cpfMeta),
      );
    } else if (isInserting) {
      context.missing(_cpfMeta);
    }
    if (data.containsKey('telefone')) {
      context.handle(
        _telefoneMeta,
        telefone.isAcceptableOrUnknown(data['telefone']!, _telefoneMeta),
      );
    } else if (isInserting) {
      context.missing(_telefoneMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('perfil')) {
      context.handle(
        _perfilMeta,
        perfil.isAcceptableOrUnknown(data['perfil']!, _perfilMeta),
      );
    } else if (isInserting) {
      context.missing(_perfilMeta);
    }
    if (data.containsKey('sal')) {
      context.handle(
        _salMeta,
        sal.isAcceptableOrUnknown(data['sal']!, _salMeta),
      );
    } else if (isInserting) {
      context.missing(_salMeta);
    }
    if (data.containsKey('hash')) {
      context.handle(
        _hashMeta,
        hash.isAcceptableOrUnknown(data['hash']!, _hashMeta),
      );
    } else if (isInserting) {
      context.missing(_hashMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContaRegistrada map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContaRegistrada(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      cpf: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cpf'],
      )!,
      telefone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telefone'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      perfil: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}perfil'],
      )!,
      sal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sal'],
      )!,
      hash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hash'],
      )!,
    );
  }

  @override
  $ContasTable createAlias(String alias) {
    return $ContasTable(attachedDatabase, alias);
  }
}

class ContaRegistrada extends DataClass implements Insertable<ContaRegistrada> {
  final String id;
  final String nome;
  final String cpf;
  final String telefone;
  final String email;
  final String perfil;
  final String sal;
  final String hash;
  const ContaRegistrada({
    required this.id,
    required this.nome,
    required this.cpf,
    required this.telefone,
    required this.email,
    required this.perfil,
    required this.sal,
    required this.hash,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nome'] = Variable<String>(nome);
    map['cpf'] = Variable<String>(cpf);
    map['telefone'] = Variable<String>(telefone);
    map['email'] = Variable<String>(email);
    map['perfil'] = Variable<String>(perfil);
    map['sal'] = Variable<String>(sal);
    map['hash'] = Variable<String>(hash);
    return map;
  }

  ContasCompanion toCompanion(bool nullToAbsent) {
    return ContasCompanion(
      id: Value(id),
      nome: Value(nome),
      cpf: Value(cpf),
      telefone: Value(telefone),
      email: Value(email),
      perfil: Value(perfil),
      sal: Value(sal),
      hash: Value(hash),
    );
  }

  factory ContaRegistrada.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContaRegistrada(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      cpf: serializer.fromJson<String>(json['cpf']),
      telefone: serializer.fromJson<String>(json['telefone']),
      email: serializer.fromJson<String>(json['email']),
      perfil: serializer.fromJson<String>(json['perfil']),
      sal: serializer.fromJson<String>(json['sal']),
      hash: serializer.fromJson<String>(json['hash']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String>(nome),
      'cpf': serializer.toJson<String>(cpf),
      'telefone': serializer.toJson<String>(telefone),
      'email': serializer.toJson<String>(email),
      'perfil': serializer.toJson<String>(perfil),
      'sal': serializer.toJson<String>(sal),
      'hash': serializer.toJson<String>(hash),
    };
  }

  ContaRegistrada copyWith({
    String? id,
    String? nome,
    String? cpf,
    String? telefone,
    String? email,
    String? perfil,
    String? sal,
    String? hash,
  }) => ContaRegistrada(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    cpf: cpf ?? this.cpf,
    telefone: telefone ?? this.telefone,
    email: email ?? this.email,
    perfil: perfil ?? this.perfil,
    sal: sal ?? this.sal,
    hash: hash ?? this.hash,
  );
  ContaRegistrada copyWithCompanion(ContasCompanion data) {
    return ContaRegistrada(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      cpf: data.cpf.present ? data.cpf.value : this.cpf,
      telefone: data.telefone.present ? data.telefone.value : this.telefone,
      email: data.email.present ? data.email.value : this.email,
      perfil: data.perfil.present ? data.perfil.value : this.perfil,
      sal: data.sal.present ? data.sal.value : this.sal,
      hash: data.hash.present ? data.hash.value : this.hash,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContaRegistrada(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('cpf: $cpf, ')
          ..write('telefone: $telefone, ')
          ..write('email: $email, ')
          ..write('perfil: $perfil, ')
          ..write('sal: $sal, ')
          ..write('hash: $hash')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nome, cpf, telefone, email, perfil, sal, hash);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContaRegistrada &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.cpf == this.cpf &&
          other.telefone == this.telefone &&
          other.email == this.email &&
          other.perfil == this.perfil &&
          other.sal == this.sal &&
          other.hash == this.hash);
}

class ContasCompanion extends UpdateCompanion<ContaRegistrada> {
  final Value<String> id;
  final Value<String> nome;
  final Value<String> cpf;
  final Value<String> telefone;
  final Value<String> email;
  final Value<String> perfil;
  final Value<String> sal;
  final Value<String> hash;
  final Value<int> rowid;
  const ContasCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.cpf = const Value.absent(),
    this.telefone = const Value.absent(),
    this.email = const Value.absent(),
    this.perfil = const Value.absent(),
    this.sal = const Value.absent(),
    this.hash = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContasCompanion.insert({
    required String id,
    required String nome,
    required String cpf,
    required String telefone,
    required String email,
    required String perfil,
    required String sal,
    required String hash,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nome = Value(nome),
       cpf = Value(cpf),
       telefone = Value(telefone),
       email = Value(email),
       perfil = Value(perfil),
       sal = Value(sal),
       hash = Value(hash);
  static Insertable<ContaRegistrada> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? cpf,
    Expression<String>? telefone,
    Expression<String>? email,
    Expression<String>? perfil,
    Expression<String>? sal,
    Expression<String>? hash,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (cpf != null) 'cpf': cpf,
      if (telefone != null) 'telefone': telefone,
      if (email != null) 'email': email,
      if (perfil != null) 'perfil': perfil,
      if (sal != null) 'sal': sal,
      if (hash != null) 'hash': hash,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContasCompanion copyWith({
    Value<String>? id,
    Value<String>? nome,
    Value<String>? cpf,
    Value<String>? telefone,
    Value<String>? email,
    Value<String>? perfil,
    Value<String>? sal,
    Value<String>? hash,
    Value<int>? rowid,
  }) {
    return ContasCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      cpf: cpf ?? this.cpf,
      telefone: telefone ?? this.telefone,
      email: email ?? this.email,
      perfil: perfil ?? this.perfil,
      sal: sal ?? this.sal,
      hash: hash ?? this.hash,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (cpf.present) {
      map['cpf'] = Variable<String>(cpf.value);
    }
    if (telefone.present) {
      map['telefone'] = Variable<String>(telefone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (perfil.present) {
      map['perfil'] = Variable<String>(perfil.value);
    }
    if (sal.present) {
      map['sal'] = Variable<String>(sal.value);
    }
    if (hash.present) {
      map['hash'] = Variable<String>(hash.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContasCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('cpf: $cpf, ')
          ..write('telefone: $telefone, ')
          ..write('email: $email, ')
          ..write('perfil: $perfil, ')
          ..write('sal: $sal, ')
          ..write('hash: $hash, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DocumentosTable extends Documentos
    with TableInfo<$DocumentosTable, DocumentoRegistrado> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ordemMeta = const VerificationMeta('ordem');
  @override
  late final GeneratedColumn<int> ordem = GeneratedColumn<int>(
    'ordem',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _cidadaoIdMeta = const VerificationMeta(
    'cidadaoId',
  );
  @override
  late final GeneratedColumn<String> cidadaoId = GeneratedColumn<String>(
    'cidadao_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoDocumento, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoDocumento>($DocumentosTable.$convertertipo);
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _caminhoMeta = const VerificationMeta(
    'caminho',
  );
  @override
  late final GeneratedColumn<String> caminho = GeneratedColumn<String>(
    'caminho',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    ordem,
    id,
    cidadaoId,
    tipo,
    nome,
    caminho,
    mimeType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'documentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<DocumentoRegistrado> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ordem')) {
      context.handle(
        _ordemMeta,
        ordem.isAcceptableOrUnknown(data['ordem']!, _ordemMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('cidadao_id')) {
      context.handle(
        _cidadaoIdMeta,
        cidadaoId.isAcceptableOrUnknown(data['cidadao_id']!, _cidadaoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cidadaoIdMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('caminho')) {
      context.handle(
        _caminhoMeta,
        caminho.isAcceptableOrUnknown(data['caminho']!, _caminhoMeta),
      );
    } else if (isInserting) {
      context.missing(_caminhoMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ordem};
  @override
  DocumentoRegistrado map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentoRegistrado(
      ordem: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordem'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cidadaoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cidadao_id'],
      )!,
      tipo: $DocumentosTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      caminho: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caminho'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      ),
    );
  }

  @override
  $DocumentosTable createAlias(String alias) {
    return $DocumentosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoDocumento, String, String> $convertertipo =
      const EnumNameConverter<TipoDocumento>(TipoDocumento.values);
}

class DocumentoRegistrado extends DataClass
    implements Insertable<DocumentoRegistrado> {
  final int ordem;
  final String id;
  final String cidadaoId;
  final TipoDocumento tipo;
  final String nome;
  final String caminho;
  final String? mimeType;
  const DocumentoRegistrado({
    required this.ordem,
    required this.id,
    required this.cidadaoId,
    required this.tipo,
    required this.nome,
    required this.caminho,
    this.mimeType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ordem'] = Variable<int>(ordem);
    map['id'] = Variable<String>(id);
    map['cidadao_id'] = Variable<String>(cidadaoId);
    {
      map['tipo'] = Variable<String>(
        $DocumentosTable.$convertertipo.toSql(tipo),
      );
    }
    map['nome'] = Variable<String>(nome);
    map['caminho'] = Variable<String>(caminho);
    if (!nullToAbsent || mimeType != null) {
      map['mime_type'] = Variable<String>(mimeType);
    }
    return map;
  }

  DocumentosCompanion toCompanion(bool nullToAbsent) {
    return DocumentosCompanion(
      ordem: Value(ordem),
      id: Value(id),
      cidadaoId: Value(cidadaoId),
      tipo: Value(tipo),
      nome: Value(nome),
      caminho: Value(caminho),
      mimeType: mimeType == null && nullToAbsent
          ? const Value.absent()
          : Value(mimeType),
    );
  }

  factory DocumentoRegistrado.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentoRegistrado(
      ordem: serializer.fromJson<int>(json['ordem']),
      id: serializer.fromJson<String>(json['id']),
      cidadaoId: serializer.fromJson<String>(json['cidadaoId']),
      tipo: $DocumentosTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      nome: serializer.fromJson<String>(json['nome']),
      caminho: serializer.fromJson<String>(json['caminho']),
      mimeType: serializer.fromJson<String?>(json['mimeType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ordem': serializer.toJson<int>(ordem),
      'id': serializer.toJson<String>(id),
      'cidadaoId': serializer.toJson<String>(cidadaoId),
      'tipo': serializer.toJson<String>(
        $DocumentosTable.$convertertipo.toJson(tipo),
      ),
      'nome': serializer.toJson<String>(nome),
      'caminho': serializer.toJson<String>(caminho),
      'mimeType': serializer.toJson<String?>(mimeType),
    };
  }

  DocumentoRegistrado copyWith({
    int? ordem,
    String? id,
    String? cidadaoId,
    TipoDocumento? tipo,
    String? nome,
    String? caminho,
    Value<String?> mimeType = const Value.absent(),
  }) => DocumentoRegistrado(
    ordem: ordem ?? this.ordem,
    id: id ?? this.id,
    cidadaoId: cidadaoId ?? this.cidadaoId,
    tipo: tipo ?? this.tipo,
    nome: nome ?? this.nome,
    caminho: caminho ?? this.caminho,
    mimeType: mimeType.present ? mimeType.value : this.mimeType,
  );
  DocumentoRegistrado copyWithCompanion(DocumentosCompanion data) {
    return DocumentoRegistrado(
      ordem: data.ordem.present ? data.ordem.value : this.ordem,
      id: data.id.present ? data.id.value : this.id,
      cidadaoId: data.cidadaoId.present ? data.cidadaoId.value : this.cidadaoId,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      nome: data.nome.present ? data.nome.value : this.nome,
      caminho: data.caminho.present ? data.caminho.value : this.caminho,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentoRegistrado(')
          ..write('ordem: $ordem, ')
          ..write('id: $id, ')
          ..write('cidadaoId: $cidadaoId, ')
          ..write('tipo: $tipo, ')
          ..write('nome: $nome, ')
          ..write('caminho: $caminho, ')
          ..write('mimeType: $mimeType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(ordem, id, cidadaoId, tipo, nome, caminho, mimeType);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentoRegistrado &&
          other.ordem == this.ordem &&
          other.id == this.id &&
          other.cidadaoId == this.cidadaoId &&
          other.tipo == this.tipo &&
          other.nome == this.nome &&
          other.caminho == this.caminho &&
          other.mimeType == this.mimeType);
}

class DocumentosCompanion extends UpdateCompanion<DocumentoRegistrado> {
  final Value<int> ordem;
  final Value<String> id;
  final Value<String> cidadaoId;
  final Value<TipoDocumento> tipo;
  final Value<String> nome;
  final Value<String> caminho;
  final Value<String?> mimeType;
  const DocumentosCompanion({
    this.ordem = const Value.absent(),
    this.id = const Value.absent(),
    this.cidadaoId = const Value.absent(),
    this.tipo = const Value.absent(),
    this.nome = const Value.absent(),
    this.caminho = const Value.absent(),
    this.mimeType = const Value.absent(),
  });
  DocumentosCompanion.insert({
    this.ordem = const Value.absent(),
    required String id,
    required String cidadaoId,
    required TipoDocumento tipo,
    required String nome,
    required String caminho,
    this.mimeType = const Value.absent(),
  }) : id = Value(id),
       cidadaoId = Value(cidadaoId),
       tipo = Value(tipo),
       nome = Value(nome),
       caminho = Value(caminho);
  static Insertable<DocumentoRegistrado> custom({
    Expression<int>? ordem,
    Expression<String>? id,
    Expression<String>? cidadaoId,
    Expression<String>? tipo,
    Expression<String>? nome,
    Expression<String>? caminho,
    Expression<String>? mimeType,
  }) {
    return RawValuesInsertable({
      if (ordem != null) 'ordem': ordem,
      if (id != null) 'id': id,
      if (cidadaoId != null) 'cidadao_id': cidadaoId,
      if (tipo != null) 'tipo': tipo,
      if (nome != null) 'nome': nome,
      if (caminho != null) 'caminho': caminho,
      if (mimeType != null) 'mime_type': mimeType,
    });
  }

  DocumentosCompanion copyWith({
    Value<int>? ordem,
    Value<String>? id,
    Value<String>? cidadaoId,
    Value<TipoDocumento>? tipo,
    Value<String>? nome,
    Value<String>? caminho,
    Value<String?>? mimeType,
  }) {
    return DocumentosCompanion(
      ordem: ordem ?? this.ordem,
      id: id ?? this.id,
      cidadaoId: cidadaoId ?? this.cidadaoId,
      tipo: tipo ?? this.tipo,
      nome: nome ?? this.nome,
      caminho: caminho ?? this.caminho,
      mimeType: mimeType ?? this.mimeType,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ordem.present) {
      map['ordem'] = Variable<int>(ordem.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cidadaoId.present) {
      map['cidadao_id'] = Variable<String>(cidadaoId.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $DocumentosTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (caminho.present) {
      map['caminho'] = Variable<String>(caminho.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentosCompanion(')
          ..write('ordem: $ordem, ')
          ..write('id: $id, ')
          ..write('cidadaoId: $cidadaoId, ')
          ..write('tipo: $tipo, ')
          ..write('nome: $nome, ')
          ..write('caminho: $caminho, ')
          ..write('mimeType: $mimeType')
          ..write(')'))
        .toString();
  }
}

class $PedidosTable extends Pedidos
    with TableInfo<$PedidosTable, PedidoRegistrado> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PedidosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cidadaoIdMeta = const VerificationMeta(
    'cidadaoId',
  );
  @override
  late final GeneratedColumn<String> cidadaoId = GeneratedColumn<String>(
    'cidadao_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _envolvidoIdMeta = const VerificationMeta(
    'envolvidoId',
  );
  @override
  late final GeneratedColumn<String> envolvidoId = GeneratedColumn<String>(
    'envolvido_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tipoServicoMeta = const VerificationMeta(
    'tipoServico',
  );
  @override
  late final GeneratedColumn<String> tipoServico = GeneratedColumn<String>(
    'tipo_servico',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rgIdMeta = const VerificationMeta('rgId');
  @override
  late final GeneratedColumn<String> rgId = GeneratedColumn<String>(
    'rg_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _documentoIdMeta = const VerificationMeta(
    'documentoId',
  );
  @override
  late final GeneratedColumn<String> documentoId = GeneratedColumn<String>(
    'documento_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<int> criadoEm = GeneratedColumn<int>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<int> atualizadoEm = GeneratedColumn<int>(
    'atualizado_em',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _excluidoMeta = const VerificationMeta(
    'excluido',
  );
  @override
  late final GeneratedColumn<bool> excluido = GeneratedColumn<bool>(
    'excluido',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("excluido" IN (0, 1))',
    ),
  );
  static const VerificationMeta _sincronizadoMeta = const VerificationMeta(
    'sincronizado',
  );
  @override
  late final GeneratedColumn<bool> sincronizado = GeneratedColumn<bool>(
    'sincronizado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sincronizado" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cidadaoId,
    envolvidoId,
    tipoServico,
    status,
    rgId,
    documentoId,
    criadoEm,
    atualizadoEm,
    excluido,
    sincronizado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pedidos';
  @override
  VerificationContext validateIntegrity(
    Insertable<PedidoRegistrado> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('cidadao_id')) {
      context.handle(
        _cidadaoIdMeta,
        cidadaoId.isAcceptableOrUnknown(data['cidadao_id']!, _cidadaoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cidadaoIdMeta);
    }
    if (data.containsKey('envolvido_id')) {
      context.handle(
        _envolvidoIdMeta,
        envolvidoId.isAcceptableOrUnknown(
          data['envolvido_id']!,
          _envolvidoIdMeta,
        ),
      );
    }
    if (data.containsKey('tipo_servico')) {
      context.handle(
        _tipoServicoMeta,
        tipoServico.isAcceptableOrUnknown(
          data['tipo_servico']!,
          _tipoServicoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipoServicoMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('rg_id')) {
      context.handle(
        _rgIdMeta,
        rgId.isAcceptableOrUnknown(data['rg_id']!, _rgIdMeta),
      );
    }
    if (data.containsKey('documento_id')) {
      context.handle(
        _documentoIdMeta,
        documentoId.isAcceptableOrUnknown(
          data['documento_id']!,
          _documentoIdMeta,
        ),
      );
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    } else if (isInserting) {
      context.missing(_criadoEmMeta);
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_atualizadoEmMeta);
    }
    if (data.containsKey('excluido')) {
      context.handle(
        _excluidoMeta,
        excluido.isAcceptableOrUnknown(data['excluido']!, _excluidoMeta),
      );
    } else if (isInserting) {
      context.missing(_excluidoMeta);
    }
    if (data.containsKey('sincronizado')) {
      context.handle(
        _sincronizadoMeta,
        sincronizado.isAcceptableOrUnknown(
          data['sincronizado']!,
          _sincronizadoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sincronizadoMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PedidoRegistrado map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PedidoRegistrado(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cidadaoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cidadao_id'],
      )!,
      envolvidoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}envolvido_id'],
      ),
      tipoServico: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo_servico'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      rgId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rg_id'],
      ),
      documentoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}documento_id'],
      ),
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}criado_em'],
      )!,
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}atualizado_em'],
      )!,
      excluido: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}excluido'],
      )!,
      sincronizado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sincronizado'],
      )!,
    );
  }

  @override
  $PedidosTable createAlias(String alias) {
    return $PedidosTable(attachedDatabase, alias);
  }
}

class PedidoRegistrado extends DataClass
    implements Insertable<PedidoRegistrado> {
  final String id;
  final String cidadaoId;
  final String? envolvidoId;
  final String tipoServico;
  final String status;
  final String? rgId;
  final String? documentoId;
  final int criadoEm;
  final int atualizadoEm;
  final bool excluido;
  final bool sincronizado;
  const PedidoRegistrado({
    required this.id,
    required this.cidadaoId,
    this.envolvidoId,
    required this.tipoServico,
    required this.status,
    this.rgId,
    this.documentoId,
    required this.criadoEm,
    required this.atualizadoEm,
    required this.excluido,
    required this.sincronizado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['cidadao_id'] = Variable<String>(cidadaoId);
    if (!nullToAbsent || envolvidoId != null) {
      map['envolvido_id'] = Variable<String>(envolvidoId);
    }
    map['tipo_servico'] = Variable<String>(tipoServico);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || rgId != null) {
      map['rg_id'] = Variable<String>(rgId);
    }
    if (!nullToAbsent || documentoId != null) {
      map['documento_id'] = Variable<String>(documentoId);
    }
    map['criado_em'] = Variable<int>(criadoEm);
    map['atualizado_em'] = Variable<int>(atualizadoEm);
    map['excluido'] = Variable<bool>(excluido);
    map['sincronizado'] = Variable<bool>(sincronizado);
    return map;
  }

  PedidosCompanion toCompanion(bool nullToAbsent) {
    return PedidosCompanion(
      id: Value(id),
      cidadaoId: Value(cidadaoId),
      envolvidoId: envolvidoId == null && nullToAbsent
          ? const Value.absent()
          : Value(envolvidoId),
      tipoServico: Value(tipoServico),
      status: Value(status),
      rgId: rgId == null && nullToAbsent ? const Value.absent() : Value(rgId),
      documentoId: documentoId == null && nullToAbsent
          ? const Value.absent()
          : Value(documentoId),
      criadoEm: Value(criadoEm),
      atualizadoEm: Value(atualizadoEm),
      excluido: Value(excluido),
      sincronizado: Value(sincronizado),
    );
  }

  factory PedidoRegistrado.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PedidoRegistrado(
      id: serializer.fromJson<String>(json['id']),
      cidadaoId: serializer.fromJson<String>(json['cidadaoId']),
      envolvidoId: serializer.fromJson<String?>(json['envolvidoId']),
      tipoServico: serializer.fromJson<String>(json['tipoServico']),
      status: serializer.fromJson<String>(json['status']),
      rgId: serializer.fromJson<String?>(json['rgId']),
      documentoId: serializer.fromJson<String?>(json['documentoId']),
      criadoEm: serializer.fromJson<int>(json['criadoEm']),
      atualizadoEm: serializer.fromJson<int>(json['atualizadoEm']),
      excluido: serializer.fromJson<bool>(json['excluido']),
      sincronizado: serializer.fromJson<bool>(json['sincronizado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cidadaoId': serializer.toJson<String>(cidadaoId),
      'envolvidoId': serializer.toJson<String?>(envolvidoId),
      'tipoServico': serializer.toJson<String>(tipoServico),
      'status': serializer.toJson<String>(status),
      'rgId': serializer.toJson<String?>(rgId),
      'documentoId': serializer.toJson<String?>(documentoId),
      'criadoEm': serializer.toJson<int>(criadoEm),
      'atualizadoEm': serializer.toJson<int>(atualizadoEm),
      'excluido': serializer.toJson<bool>(excluido),
      'sincronizado': serializer.toJson<bool>(sincronizado),
    };
  }

  PedidoRegistrado copyWith({
    String? id,
    String? cidadaoId,
    Value<String?> envolvidoId = const Value.absent(),
    String? tipoServico,
    String? status,
    Value<String?> rgId = const Value.absent(),
    Value<String?> documentoId = const Value.absent(),
    int? criadoEm,
    int? atualizadoEm,
    bool? excluido,
    bool? sincronizado,
  }) => PedidoRegistrado(
    id: id ?? this.id,
    cidadaoId: cidadaoId ?? this.cidadaoId,
    envolvidoId: envolvidoId.present ? envolvidoId.value : this.envolvidoId,
    tipoServico: tipoServico ?? this.tipoServico,
    status: status ?? this.status,
    rgId: rgId.present ? rgId.value : this.rgId,
    documentoId: documentoId.present ? documentoId.value : this.documentoId,
    criadoEm: criadoEm ?? this.criadoEm,
    atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    excluido: excluido ?? this.excluido,
    sincronizado: sincronizado ?? this.sincronizado,
  );
  PedidoRegistrado copyWithCompanion(PedidosCompanion data) {
    return PedidoRegistrado(
      id: data.id.present ? data.id.value : this.id,
      cidadaoId: data.cidadaoId.present ? data.cidadaoId.value : this.cidadaoId,
      envolvidoId: data.envolvidoId.present
          ? data.envolvidoId.value
          : this.envolvidoId,
      tipoServico: data.tipoServico.present
          ? data.tipoServico.value
          : this.tipoServico,
      status: data.status.present ? data.status.value : this.status,
      rgId: data.rgId.present ? data.rgId.value : this.rgId,
      documentoId: data.documentoId.present
          ? data.documentoId.value
          : this.documentoId,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
      excluido: data.excluido.present ? data.excluido.value : this.excluido,
      sincronizado: data.sincronizado.present
          ? data.sincronizado.value
          : this.sincronizado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PedidoRegistrado(')
          ..write('id: $id, ')
          ..write('cidadaoId: $cidadaoId, ')
          ..write('envolvidoId: $envolvidoId, ')
          ..write('tipoServico: $tipoServico, ')
          ..write('status: $status, ')
          ..write('rgId: $rgId, ')
          ..write('documentoId: $documentoId, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluido: $excluido, ')
          ..write('sincronizado: $sincronizado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cidadaoId,
    envolvidoId,
    tipoServico,
    status,
    rgId,
    documentoId,
    criadoEm,
    atualizadoEm,
    excluido,
    sincronizado,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PedidoRegistrado &&
          other.id == this.id &&
          other.cidadaoId == this.cidadaoId &&
          other.envolvidoId == this.envolvidoId &&
          other.tipoServico == this.tipoServico &&
          other.status == this.status &&
          other.rgId == this.rgId &&
          other.documentoId == this.documentoId &&
          other.criadoEm == this.criadoEm &&
          other.atualizadoEm == this.atualizadoEm &&
          other.excluido == this.excluido &&
          other.sincronizado == this.sincronizado);
}

class PedidosCompanion extends UpdateCompanion<PedidoRegistrado> {
  final Value<String> id;
  final Value<String> cidadaoId;
  final Value<String?> envolvidoId;
  final Value<String> tipoServico;
  final Value<String> status;
  final Value<String?> rgId;
  final Value<String?> documentoId;
  final Value<int> criadoEm;
  final Value<int> atualizadoEm;
  final Value<bool> excluido;
  final Value<bool> sincronizado;
  final Value<int> rowid;
  const PedidosCompanion({
    this.id = const Value.absent(),
    this.cidadaoId = const Value.absent(),
    this.envolvidoId = const Value.absent(),
    this.tipoServico = const Value.absent(),
    this.status = const Value.absent(),
    this.rgId = const Value.absent(),
    this.documentoId = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
    this.excluido = const Value.absent(),
    this.sincronizado = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PedidosCompanion.insert({
    required String id,
    required String cidadaoId,
    this.envolvidoId = const Value.absent(),
    required String tipoServico,
    required String status,
    this.rgId = const Value.absent(),
    this.documentoId = const Value.absent(),
    required int criadoEm,
    required int atualizadoEm,
    required bool excluido,
    required bool sincronizado,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cidadaoId = Value(cidadaoId),
       tipoServico = Value(tipoServico),
       status = Value(status),
       criadoEm = Value(criadoEm),
       atualizadoEm = Value(atualizadoEm),
       excluido = Value(excluido),
       sincronizado = Value(sincronizado);
  static Insertable<PedidoRegistrado> custom({
    Expression<String>? id,
    Expression<String>? cidadaoId,
    Expression<String>? envolvidoId,
    Expression<String>? tipoServico,
    Expression<String>? status,
    Expression<String>? rgId,
    Expression<String>? documentoId,
    Expression<int>? criadoEm,
    Expression<int>? atualizadoEm,
    Expression<bool>? excluido,
    Expression<bool>? sincronizado,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cidadaoId != null) 'cidadao_id': cidadaoId,
      if (envolvidoId != null) 'envolvido_id': envolvidoId,
      if (tipoServico != null) 'tipo_servico': tipoServico,
      if (status != null) 'status': status,
      if (rgId != null) 'rg_id': rgId,
      if (documentoId != null) 'documento_id': documentoId,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
      if (excluido != null) 'excluido': excluido,
      if (sincronizado != null) 'sincronizado': sincronizado,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PedidosCompanion copyWith({
    Value<String>? id,
    Value<String>? cidadaoId,
    Value<String?>? envolvidoId,
    Value<String>? tipoServico,
    Value<String>? status,
    Value<String?>? rgId,
    Value<String?>? documentoId,
    Value<int>? criadoEm,
    Value<int>? atualizadoEm,
    Value<bool>? excluido,
    Value<bool>? sincronizado,
    Value<int>? rowid,
  }) {
    return PedidosCompanion(
      id: id ?? this.id,
      cidadaoId: cidadaoId ?? this.cidadaoId,
      envolvidoId: envolvidoId ?? this.envolvidoId,
      tipoServico: tipoServico ?? this.tipoServico,
      status: status ?? this.status,
      rgId: rgId ?? this.rgId,
      documentoId: documentoId ?? this.documentoId,
      criadoEm: criadoEm ?? this.criadoEm,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
      excluido: excluido ?? this.excluido,
      sincronizado: sincronizado ?? this.sincronizado,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cidadaoId.present) {
      map['cidadao_id'] = Variable<String>(cidadaoId.value);
    }
    if (envolvidoId.present) {
      map['envolvido_id'] = Variable<String>(envolvidoId.value);
    }
    if (tipoServico.present) {
      map['tipo_servico'] = Variable<String>(tipoServico.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rgId.present) {
      map['rg_id'] = Variable<String>(rgId.value);
    }
    if (documentoId.present) {
      map['documento_id'] = Variable<String>(documentoId.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<int>(criadoEm.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<int>(atualizadoEm.value);
    }
    if (excluido.present) {
      map['excluido'] = Variable<bool>(excluido.value);
    }
    if (sincronizado.present) {
      map['sincronizado'] = Variable<bool>(sincronizado.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PedidosCompanion(')
          ..write('id: $id, ')
          ..write('cidadaoId: $cidadaoId, ')
          ..write('envolvidoId: $envolvidoId, ')
          ..write('tipoServico: $tipoServico, ')
          ..write('status: $status, ')
          ..write('rgId: $rgId, ')
          ..write('documentoId: $documentoId, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('atualizadoEm: $atualizadoEm, ')
          ..write('excluido: $excluido, ')
          ..write('sincronizado: $sincronizado, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AgendamentosTable extends Agendamentos
    with TableInfo<$AgendamentosTable, AgendamentoRegistrado> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AgendamentosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _ordemMeta = const VerificationMeta('ordem');
  @override
  late final GeneratedColumn<int> ordem = GeneratedColumn<int>(
    'ordem',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _solicitacaoIdMeta = const VerificationMeta(
    'solicitacaoId',
  );
  @override
  late final GeneratedColumn<String> solicitacaoId = GeneratedColumn<String>(
    'solicitacao_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataHoraMeta = const VerificationMeta(
    'dataHora',
  );
  @override
  late final GeneratedColumn<int> dataHora = GeneratedColumn<int>(
    'data_hora',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    ordem,
    id,
    solicitacaoId,
    dataHora,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'agendamentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<AgendamentoRegistrado> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('ordem')) {
      context.handle(
        _ordemMeta,
        ordem.isAcceptableOrUnknown(data['ordem']!, _ordemMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('solicitacao_id')) {
      context.handle(
        _solicitacaoIdMeta,
        solicitacaoId.isAcceptableOrUnknown(
          data['solicitacao_id']!,
          _solicitacaoIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_solicitacaoIdMeta);
    }
    if (data.containsKey('data_hora')) {
      context.handle(
        _dataHoraMeta,
        dataHora.isAcceptableOrUnknown(data['data_hora']!, _dataHoraMeta),
      );
    } else if (isInserting) {
      context.missing(_dataHoraMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {ordem};
  @override
  AgendamentoRegistrado map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AgendamentoRegistrado(
      ordem: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ordem'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      solicitacaoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}solicitacao_id'],
      )!,
      dataHora: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}data_hora'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $AgendamentosTable createAlias(String alias) {
    return $AgendamentosTable(attachedDatabase, alias);
  }
}

class AgendamentoRegistrado extends DataClass
    implements Insertable<AgendamentoRegistrado> {
  final int ordem;
  final String id;
  final String solicitacaoId;
  final int dataHora;
  final String status;
  const AgendamentoRegistrado({
    required this.ordem,
    required this.id,
    required this.solicitacaoId,
    required this.dataHora,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['ordem'] = Variable<int>(ordem);
    map['id'] = Variable<String>(id);
    map['solicitacao_id'] = Variable<String>(solicitacaoId);
    map['data_hora'] = Variable<int>(dataHora);
    map['status'] = Variable<String>(status);
    return map;
  }

  AgendamentosCompanion toCompanion(bool nullToAbsent) {
    return AgendamentosCompanion(
      ordem: Value(ordem),
      id: Value(id),
      solicitacaoId: Value(solicitacaoId),
      dataHora: Value(dataHora),
      status: Value(status),
    );
  }

  factory AgendamentoRegistrado.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AgendamentoRegistrado(
      ordem: serializer.fromJson<int>(json['ordem']),
      id: serializer.fromJson<String>(json['id']),
      solicitacaoId: serializer.fromJson<String>(json['solicitacaoId']),
      dataHora: serializer.fromJson<int>(json['dataHora']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'ordem': serializer.toJson<int>(ordem),
      'id': serializer.toJson<String>(id),
      'solicitacaoId': serializer.toJson<String>(solicitacaoId),
      'dataHora': serializer.toJson<int>(dataHora),
      'status': serializer.toJson<String>(status),
    };
  }

  AgendamentoRegistrado copyWith({
    int? ordem,
    String? id,
    String? solicitacaoId,
    int? dataHora,
    String? status,
  }) => AgendamentoRegistrado(
    ordem: ordem ?? this.ordem,
    id: id ?? this.id,
    solicitacaoId: solicitacaoId ?? this.solicitacaoId,
    dataHora: dataHora ?? this.dataHora,
    status: status ?? this.status,
  );
  AgendamentoRegistrado copyWithCompanion(AgendamentosCompanion data) {
    return AgendamentoRegistrado(
      ordem: data.ordem.present ? data.ordem.value : this.ordem,
      id: data.id.present ? data.id.value : this.id,
      solicitacaoId: data.solicitacaoId.present
          ? data.solicitacaoId.value
          : this.solicitacaoId,
      dataHora: data.dataHora.present ? data.dataHora.value : this.dataHora,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AgendamentoRegistrado(')
          ..write('ordem: $ordem, ')
          ..write('id: $id, ')
          ..write('solicitacaoId: $solicitacaoId, ')
          ..write('dataHora: $dataHora, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(ordem, id, solicitacaoId, dataHora, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AgendamentoRegistrado &&
          other.ordem == this.ordem &&
          other.id == this.id &&
          other.solicitacaoId == this.solicitacaoId &&
          other.dataHora == this.dataHora &&
          other.status == this.status);
}

class AgendamentosCompanion extends UpdateCompanion<AgendamentoRegistrado> {
  final Value<int> ordem;
  final Value<String> id;
  final Value<String> solicitacaoId;
  final Value<int> dataHora;
  final Value<String> status;
  const AgendamentosCompanion({
    this.ordem = const Value.absent(),
    this.id = const Value.absent(),
    this.solicitacaoId = const Value.absent(),
    this.dataHora = const Value.absent(),
    this.status = const Value.absent(),
  });
  AgendamentosCompanion.insert({
    this.ordem = const Value.absent(),
    required String id,
    required String solicitacaoId,
    required int dataHora,
    required String status,
  }) : id = Value(id),
       solicitacaoId = Value(solicitacaoId),
       dataHora = Value(dataHora),
       status = Value(status);
  static Insertable<AgendamentoRegistrado> custom({
    Expression<int>? ordem,
    Expression<String>? id,
    Expression<String>? solicitacaoId,
    Expression<int>? dataHora,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (ordem != null) 'ordem': ordem,
      if (id != null) 'id': id,
      if (solicitacaoId != null) 'solicitacao_id': solicitacaoId,
      if (dataHora != null) 'data_hora': dataHora,
      if (status != null) 'status': status,
    });
  }

  AgendamentosCompanion copyWith({
    Value<int>? ordem,
    Value<String>? id,
    Value<String>? solicitacaoId,
    Value<int>? dataHora,
    Value<String>? status,
  }) {
    return AgendamentosCompanion(
      ordem: ordem ?? this.ordem,
      id: id ?? this.id,
      solicitacaoId: solicitacaoId ?? this.solicitacaoId,
      dataHora: dataHora ?? this.dataHora,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (ordem.present) {
      map['ordem'] = Variable<int>(ordem.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (solicitacaoId.present) {
      map['solicitacao_id'] = Variable<String>(solicitacaoId.value);
    }
    if (dataHora.present) {
      map['data_hora'] = Variable<int>(dataHora.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AgendamentosCompanion(')
          ..write('ordem: $ordem, ')
          ..write('id: $id, ')
          ..write('solicitacaoId: $solicitacaoId, ')
          ..write('dataHora: $dataHora, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $ConfiguracoesSyncTable extends ConfiguracoesSync
    with TableInfo<$ConfiguracoesSyncTable, ConfiguracoesSyncData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConfiguracoesSyncTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _chaveMeta = const VerificationMeta('chave');
  @override
  late final GeneratedColumn<String> chave = GeneratedColumn<String>(
    'chave',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [chave, valor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'configuracoes_sync';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConfiguracoesSyncData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('chave')) {
      context.handle(
        _chaveMeta,
        chave.isAcceptableOrUnknown(data['chave']!, _chaveMeta),
      );
    } else if (isInserting) {
      context.missing(_chaveMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {chave};
  @override
  ConfiguracoesSyncData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConfiguracoesSyncData(
      chave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chave'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valor'],
      )!,
    );
  }

  @override
  $ConfiguracoesSyncTable createAlias(String alias) {
    return $ConfiguracoesSyncTable(attachedDatabase, alias);
  }
}

class ConfiguracoesSyncData extends DataClass
    implements Insertable<ConfiguracoesSyncData> {
  final String chave;
  final String valor;
  const ConfiguracoesSyncData({required this.chave, required this.valor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['chave'] = Variable<String>(chave);
    map['valor'] = Variable<String>(valor);
    return map;
  }

  ConfiguracoesSyncCompanion toCompanion(bool nullToAbsent) {
    return ConfiguracoesSyncCompanion(chave: Value(chave), valor: Value(valor));
  }

  factory ConfiguracoesSyncData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConfiguracoesSyncData(
      chave: serializer.fromJson<String>(json['chave']),
      valor: serializer.fromJson<String>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'chave': serializer.toJson<String>(chave),
      'valor': serializer.toJson<String>(valor),
    };
  }

  ConfiguracoesSyncData copyWith({String? chave, String? valor}) =>
      ConfiguracoesSyncData(
        chave: chave ?? this.chave,
        valor: valor ?? this.valor,
      );
  ConfiguracoesSyncData copyWithCompanion(ConfiguracoesSyncCompanion data) {
    return ConfiguracoesSyncData(
      chave: data.chave.present ? data.chave.value : this.chave,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConfiguracoesSyncData(')
          ..write('chave: $chave, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(chave, valor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConfiguracoesSyncData &&
          other.chave == this.chave &&
          other.valor == this.valor);
}

class ConfiguracoesSyncCompanion
    extends UpdateCompanion<ConfiguracoesSyncData> {
  final Value<String> chave;
  final Value<String> valor;
  final Value<int> rowid;
  const ConfiguracoesSyncCompanion({
    this.chave = const Value.absent(),
    this.valor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConfiguracoesSyncCompanion.insert({
    required String chave,
    required String valor,
    this.rowid = const Value.absent(),
  }) : chave = Value(chave),
       valor = Value(valor);
  static Insertable<ConfiguracoesSyncData> custom({
    Expression<String>? chave,
    Expression<String>? valor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (chave != null) 'chave': chave,
      if (valor != null) 'valor': valor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConfiguracoesSyncCompanion copyWith({
    Value<String>? chave,
    Value<String>? valor,
    Value<int>? rowid,
  }) {
    return ConfiguracoesSyncCompanion(
      chave: chave ?? this.chave,
      valor: valor ?? this.valor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (chave.present) {
      map['chave'] = Variable<String>(chave.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConfiguracoesSyncCompanion(')
          ..write('chave: $chave, ')
          ..write('valor: $valor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$BancoLocal extends GeneratedDatabase {
  _$BancoLocal(QueryExecutor e) : super(e);
  $BancoLocalManager get managers => $BancoLocalManager(this);
  late final $ContasTable contas = $ContasTable(this);
  late final $DocumentosTable documentos = $DocumentosTable(this);
  late final $PedidosTable pedidos = $PedidosTable(this);
  late final $AgendamentosTable agendamentos = $AgendamentosTable(this);
  late final $ConfiguracoesSyncTable configuracoesSync =
      $ConfiguracoesSyncTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    contas,
    documentos,
    pedidos,
    agendamentos,
    configuracoesSync,
  ];
}

typedef $$ContasTableCreateCompanionBuilder = ContasCompanion Function({
  required String id,
  required String nome,
  required String cpf,
  required String telefone,
  required String email,
  required String perfil,
  required String sal,
  required String hash,
  Value<int> rowid,
});
typedef $$ContasTableUpdateCompanionBuilder = ContasCompanion Function({
  Value<String> id,
  Value<String> nome,
  Value<String> cpf,
  Value<String> telefone,
  Value<String> email,
  Value<String> perfil,
  Value<String> sal,
  Value<String> hash,
  Value<int> rowid,
});

class $$ContasTableFilterComposer extends Composer<_$BancoLocal, $ContasTable> {
  $$ContasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cpf => $composableBuilder(
    column: $table.cpf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get perfil => $composableBuilder(
    column: $table.perfil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sal => $composableBuilder(
    column: $table.sal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContasTableOrderingComposer
    extends Composer<_$BancoLocal, $ContasTable> {
  $$ContasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cpf => $composableBuilder(
    column: $table.cpf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telefone => $composableBuilder(
    column: $table.telefone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get perfil => $composableBuilder(
    column: $table.perfil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sal => $composableBuilder(
    column: $table.sal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContasTableAnnotationComposer
    extends Composer<_$BancoLocal, $ContasTable> {
  $$ContasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get cpf =>
      $composableBuilder(column: $table.cpf, builder: (column) => column);

  GeneratedColumn<String> get telefone =>
      $composableBuilder(column: $table.telefone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get perfil =>
      $composableBuilder(column: $table.perfil, builder: (column) => column);

  GeneratedColumn<String> get sal =>
      $composableBuilder(column: $table.sal, builder: (column) => column);

  GeneratedColumn<String> get hash =>
      $composableBuilder(column: $table.hash, builder: (column) => column);
}

class $$ContasTableTableManager
    extends
        RootTableManager<
          _$BancoLocal,
          $ContasTable,
          ContaRegistrada,
          $$ContasTableFilterComposer,
          $$ContasTableOrderingComposer,
          $$ContasTableAnnotationComposer,
          $$ContasTableCreateCompanionBuilder,
          $$ContasTableUpdateCompanionBuilder,
          (
            ContaRegistrada,
            BaseReferences<_$BancoLocal, $ContasTable, ContaRegistrada>,
          ),
          ContaRegistrada,
          PrefetchHooks Function()
        > {
  $$ContasTableTableManager(_$BancoLocal db, $ContasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> cpf = const Value.absent(),
                Value<String> telefone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> perfil = const Value.absent(),
                Value<String> sal = const Value.absent(),
                Value<String> hash = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContasCompanion(
                id: id,
                nome: nome,
                cpf: cpf,
                telefone: telefone,
                email: email,
                perfil: perfil,
                sal: sal,
                hash: hash,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nome,
                required String cpf,
                required String telefone,
                required String email,
                required String perfil,
                required String sal,
                required String hash,
                Value<int> rowid = const Value.absent(),
              }) => ContasCompanion.insert(
                id: id,
                nome: nome,
                cpf: cpf,
                telefone: telefone,
                email: email,
                perfil: perfil,
                sal: sal,
                hash: hash,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContasTable, ContaRegistrada>(table),
                  BaseReferences<_$BancoLocal, $ContasTable, ContaRegistrada>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContasTableProcessedTableManager =
    ProcessedTableManager<
      _$BancoLocal,
      $ContasTable,
      ContaRegistrada,
      $$ContasTableFilterComposer,
      $$ContasTableOrderingComposer,
      $$ContasTableAnnotationComposer,
      $$ContasTableCreateCompanionBuilder,
      $$ContasTableUpdateCompanionBuilder,
      (
        ContaRegistrada,
        BaseReferences<_$BancoLocal, $ContasTable, ContaRegistrada>,
      ),
      ContaRegistrada,
      PrefetchHooks Function()
    >;
typedef $$DocumentosTableCreateCompanionBuilder = DocumentosCompanion Function({
  Value<int> ordem,
  required String id,
  required String cidadaoId,
  required TipoDocumento tipo,
  required String nome,
  required String caminho,
  Value<String?> mimeType,
});
typedef $$DocumentosTableUpdateCompanionBuilder = DocumentosCompanion Function({
  Value<int> ordem,
  Value<String> id,
  Value<String> cidadaoId,
  Value<TipoDocumento> tipo,
  Value<String> nome,
  Value<String> caminho,
  Value<String?> mimeType,
});

class $$DocumentosTableFilterComposer
    extends Composer<_$BancoLocal, $DocumentosTable> {
  $$DocumentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cidadaoId => $composableBuilder(
    column: $table.cidadaoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoDocumento, TipoDocumento, String>
  get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caminho => $composableBuilder(
    column: $table.caminho,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DocumentosTableOrderingComposer
    extends Composer<_$BancoLocal, $DocumentosTable> {
  $$DocumentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cidadaoId => $composableBuilder(
    column: $table.cidadaoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caminho => $composableBuilder(
    column: $table.caminho,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DocumentosTableAnnotationComposer
    extends Composer<_$BancoLocal, $DocumentosTable> {
  $$DocumentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ordem =>
      $composableBuilder(column: $table.ordem, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cidadaoId =>
      $composableBuilder(column: $table.cidadaoId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoDocumento, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get caminho =>
      $composableBuilder(column: $table.caminho, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);
}

class $$DocumentosTableTableManager
    extends
        RootTableManager<
          _$BancoLocal,
          $DocumentosTable,
          DocumentoRegistrado,
          $$DocumentosTableFilterComposer,
          $$DocumentosTableOrderingComposer,
          $$DocumentosTableAnnotationComposer,
          $$DocumentosTableCreateCompanionBuilder,
          $$DocumentosTableUpdateCompanionBuilder,
          (
            DocumentoRegistrado,
            BaseReferences<_$BancoLocal, $DocumentosTable, DocumentoRegistrado>,
          ),
          DocumentoRegistrado,
          PrefetchHooks Function()
        > {
  $$DocumentosTableTableManager(_$BancoLocal db, $DocumentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ordem = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> cidadaoId = const Value.absent(),
                Value<TipoDocumento> tipo = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> caminho = const Value.absent(),
                Value<String?> mimeType = const Value.absent(),
              }) => DocumentosCompanion(
                ordem: ordem,
                id: id,
                cidadaoId: cidadaoId,
                tipo: tipo,
                nome: nome,
                caminho: caminho,
                mimeType: mimeType,
              ),
          createCompanionCallback:
              ({
                Value<int> ordem = const Value.absent(),
                required String id,
                required String cidadaoId,
                required TipoDocumento tipo,
                required String nome,
                required String caminho,
                Value<String?> mimeType = const Value.absent(),
              }) => DocumentosCompanion.insert(
                ordem: ordem,
                id: id,
                cidadaoId: cidadaoId,
                tipo: tipo,
                nome: nome,
                caminho: caminho,
                mimeType: mimeType,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DocumentosTable, DocumentoRegistrado>(table),
                  BaseReferences<
                    _$BancoLocal,
                    $DocumentosTable,
                    DocumentoRegistrado
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DocumentosTableProcessedTableManager =
    ProcessedTableManager<
      _$BancoLocal,
      $DocumentosTable,
      DocumentoRegistrado,
      $$DocumentosTableFilterComposer,
      $$DocumentosTableOrderingComposer,
      $$DocumentosTableAnnotationComposer,
      $$DocumentosTableCreateCompanionBuilder,
      $$DocumentosTableUpdateCompanionBuilder,
      (
        DocumentoRegistrado,
        BaseReferences<_$BancoLocal, $DocumentosTable, DocumentoRegistrado>,
      ),
      DocumentoRegistrado,
      PrefetchHooks Function()
    >;
typedef $$PedidosTableCreateCompanionBuilder = PedidosCompanion Function({
  required String id,
  required String cidadaoId,
  Value<String?> envolvidoId,
  required String tipoServico,
  required String status,
  Value<String?> rgId,
  Value<String?> documentoId,
  required int criadoEm,
  required int atualizadoEm,
  required bool excluido,
  required bool sincronizado,
  Value<int> rowid,
});
typedef $$PedidosTableUpdateCompanionBuilder = PedidosCompanion Function({
  Value<String> id,
  Value<String> cidadaoId,
  Value<String?> envolvidoId,
  Value<String> tipoServico,
  Value<String> status,
  Value<String?> rgId,
  Value<String?> documentoId,
  Value<int> criadoEm,
  Value<int> atualizadoEm,
  Value<bool> excluido,
  Value<bool> sincronizado,
  Value<int> rowid,
});

class $$PedidosTableFilterComposer
    extends Composer<_$BancoLocal, $PedidosTable> {
  $$PedidosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cidadaoId => $composableBuilder(
    column: $table.cidadaoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get envolvidoId => $composableBuilder(
    column: $table.envolvidoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipoServico => $composableBuilder(
    column: $table.tipoServico,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rgId => $composableBuilder(
    column: $table.rgId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get documentoId => $composableBuilder(
    column: $table.documentoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get excluido => $composableBuilder(
    column: $table.excluido,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PedidosTableOrderingComposer
    extends Composer<_$BancoLocal, $PedidosTable> {
  $$PedidosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cidadaoId => $composableBuilder(
    column: $table.cidadaoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get envolvidoId => $composableBuilder(
    column: $table.envolvidoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipoServico => $composableBuilder(
    column: $table.tipoServico,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rgId => $composableBuilder(
    column: $table.rgId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get documentoId => $composableBuilder(
    column: $table.documentoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get excluido => $composableBuilder(
    column: $table.excluido,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PedidosTableAnnotationComposer
    extends Composer<_$BancoLocal, $PedidosTable> {
  $$PedidosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cidadaoId =>
      $composableBuilder(column: $table.cidadaoId, builder: (column) => column);

  GeneratedColumn<String> get envolvidoId => $composableBuilder(
    column: $table.envolvidoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipoServico => $composableBuilder(
    column: $table.tipoServico,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get rgId =>
      $composableBuilder(column: $table.rgId, builder: (column) => column);

  GeneratedColumn<String> get documentoId => $composableBuilder(
    column: $table.documentoId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<int> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get excluido =>
      $composableBuilder(column: $table.excluido, builder: (column) => column);

  GeneratedColumn<bool> get sincronizado => $composableBuilder(
    column: $table.sincronizado,
    builder: (column) => column,
  );
}

class $$PedidosTableTableManager
    extends
        RootTableManager<
          _$BancoLocal,
          $PedidosTable,
          PedidoRegistrado,
          $$PedidosTableFilterComposer,
          $$PedidosTableOrderingComposer,
          $$PedidosTableAnnotationComposer,
          $$PedidosTableCreateCompanionBuilder,
          $$PedidosTableUpdateCompanionBuilder,
          (
            PedidoRegistrado,
            BaseReferences<_$BancoLocal, $PedidosTable, PedidoRegistrado>,
          ),
          PedidoRegistrado,
          PrefetchHooks Function()
        > {
  $$PedidosTableTableManager(_$BancoLocal db, $PedidosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PedidosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PedidosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PedidosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cidadaoId = const Value.absent(),
                Value<String?> envolvidoId = const Value.absent(),
                Value<String> tipoServico = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> rgId = const Value.absent(),
                Value<String?> documentoId = const Value.absent(),
                Value<int> criadoEm = const Value.absent(),
                Value<int> atualizadoEm = const Value.absent(),
                Value<bool> excluido = const Value.absent(),
                Value<bool> sincronizado = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PedidosCompanion(
                id: id,
                cidadaoId: cidadaoId,
                envolvidoId: envolvidoId,
                tipoServico: tipoServico,
                status: status,
                rgId: rgId,
                documentoId: documentoId,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluido: excluido,
                sincronizado: sincronizado,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cidadaoId,
                Value<String?> envolvidoId = const Value.absent(),
                required String tipoServico,
                required String status,
                Value<String?> rgId = const Value.absent(),
                Value<String?> documentoId = const Value.absent(),
                required int criadoEm,
                required int atualizadoEm,
                required bool excluido,
                required bool sincronizado,
                Value<int> rowid = const Value.absent(),
              }) => PedidosCompanion.insert(
                id: id,
                cidadaoId: cidadaoId,
                envolvidoId: envolvidoId,
                tipoServico: tipoServico,
                status: status,
                rgId: rgId,
                documentoId: documentoId,
                criadoEm: criadoEm,
                atualizadoEm: atualizadoEm,
                excluido: excluido,
                sincronizado: sincronizado,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PedidosTable, PedidoRegistrado>(table),
                  BaseReferences<_$BancoLocal, $PedidosTable, PedidoRegistrado>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PedidosTableProcessedTableManager =
    ProcessedTableManager<
      _$BancoLocal,
      $PedidosTable,
      PedidoRegistrado,
      $$PedidosTableFilterComposer,
      $$PedidosTableOrderingComposer,
      $$PedidosTableAnnotationComposer,
      $$PedidosTableCreateCompanionBuilder,
      $$PedidosTableUpdateCompanionBuilder,
      (
        PedidoRegistrado,
        BaseReferences<_$BancoLocal, $PedidosTable, PedidoRegistrado>,
      ),
      PedidoRegistrado,
      PrefetchHooks Function()
    >;
typedef $$AgendamentosTableCreateCompanionBuilder =
    AgendamentosCompanion Function({
      Value<int> ordem,
      required String id,
      required String solicitacaoId,
      required int dataHora,
      required String status,
    });
typedef $$AgendamentosTableUpdateCompanionBuilder =
    AgendamentosCompanion Function({
      Value<int> ordem,
      Value<String> id,
      Value<String> solicitacaoId,
      Value<int> dataHora,
      Value<String> status,
    });

class $$AgendamentosTableFilterComposer
    extends Composer<_$BancoLocal, $AgendamentosTable> {
  $$AgendamentosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get solicitacaoId => $composableBuilder(
    column: $table.solicitacaoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dataHora => $composableBuilder(
    column: $table.dataHora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AgendamentosTableOrderingComposer
    extends Composer<_$BancoLocal, $AgendamentosTable> {
  $$AgendamentosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get ordem => $composableBuilder(
    column: $table.ordem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get solicitacaoId => $composableBuilder(
    column: $table.solicitacaoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dataHora => $composableBuilder(
    column: $table.dataHora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AgendamentosTableAnnotationComposer
    extends Composer<_$BancoLocal, $AgendamentosTable> {
  $$AgendamentosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get ordem =>
      $composableBuilder(column: $table.ordem, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get solicitacaoId => $composableBuilder(
    column: $table.solicitacaoId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dataHora =>
      $composableBuilder(column: $table.dataHora, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$AgendamentosTableTableManager
    extends
        RootTableManager<
          _$BancoLocal,
          $AgendamentosTable,
          AgendamentoRegistrado,
          $$AgendamentosTableFilterComposer,
          $$AgendamentosTableOrderingComposer,
          $$AgendamentosTableAnnotationComposer,
          $$AgendamentosTableCreateCompanionBuilder,
          $$AgendamentosTableUpdateCompanionBuilder,
          (
            AgendamentoRegistrado,
            BaseReferences<
              _$BancoLocal,
              $AgendamentosTable,
              AgendamentoRegistrado
            >,
          ),
          AgendamentoRegistrado,
          PrefetchHooks Function()
        > {
  $$AgendamentosTableTableManager(_$BancoLocal db, $AgendamentosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AgendamentosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AgendamentosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AgendamentosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> ordem = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> solicitacaoId = const Value.absent(),
                Value<int> dataHora = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => AgendamentosCompanion(
                ordem: ordem,
                id: id,
                solicitacaoId: solicitacaoId,
                dataHora: dataHora,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> ordem = const Value.absent(),
                required String id,
                required String solicitacaoId,
                required int dataHora,
                required String status,
              }) => AgendamentosCompanion.insert(
                ordem: ordem,
                id: id,
                solicitacaoId: solicitacaoId,
                dataHora: dataHora,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AgendamentosTable, AgendamentoRegistrado>(table),
                  BaseReferences<
                    _$BancoLocal,
                    $AgendamentosTable,
                    AgendamentoRegistrado
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AgendamentosTableProcessedTableManager =
    ProcessedTableManager<
      _$BancoLocal,
      $AgendamentosTable,
      AgendamentoRegistrado,
      $$AgendamentosTableFilterComposer,
      $$AgendamentosTableOrderingComposer,
      $$AgendamentosTableAnnotationComposer,
      $$AgendamentosTableCreateCompanionBuilder,
      $$AgendamentosTableUpdateCompanionBuilder,
      (
        AgendamentoRegistrado,
        BaseReferences<_$BancoLocal, $AgendamentosTable, AgendamentoRegistrado>,
      ),
      AgendamentoRegistrado,
      PrefetchHooks Function()
    >;
typedef $$ConfiguracoesSyncTableCreateCompanionBuilder =
    ConfiguracoesSyncCompanion Function({
      required String chave,
      required String valor,
      Value<int> rowid,
    });
typedef $$ConfiguracoesSyncTableUpdateCompanionBuilder =
    ConfiguracoesSyncCompanion Function({
      Value<String> chave,
      Value<String> valor,
      Value<int> rowid,
    });

class $$ConfiguracoesSyncTableFilterComposer
    extends Composer<_$BancoLocal, $ConfiguracoesSyncTable> {
  $$ConfiguracoesSyncTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get chave => $composableBuilder(
    column: $table.chave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConfiguracoesSyncTableOrderingComposer
    extends Composer<_$BancoLocal, $ConfiguracoesSyncTable> {
  $$ConfiguracoesSyncTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get chave => $composableBuilder(
    column: $table.chave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConfiguracoesSyncTableAnnotationComposer
    extends Composer<_$BancoLocal, $ConfiguracoesSyncTable> {
  $$ConfiguracoesSyncTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get chave =>
      $composableBuilder(column: $table.chave, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$ConfiguracoesSyncTableTableManager
    extends
        RootTableManager<
          _$BancoLocal,
          $ConfiguracoesSyncTable,
          ConfiguracoesSyncData,
          $$ConfiguracoesSyncTableFilterComposer,
          $$ConfiguracoesSyncTableOrderingComposer,
          $$ConfiguracoesSyncTableAnnotationComposer,
          $$ConfiguracoesSyncTableCreateCompanionBuilder,
          $$ConfiguracoesSyncTableUpdateCompanionBuilder,
          (
            ConfiguracoesSyncData,
            BaseReferences<
              _$BancoLocal,
              $ConfiguracoesSyncTable,
              ConfiguracoesSyncData
            >,
          ),
          ConfiguracoesSyncData,
          PrefetchHooks Function()
        > {
  $$ConfiguracoesSyncTableTableManager(
    _$BancoLocal db,
    $ConfiguracoesSyncTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConfiguracoesSyncTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConfiguracoesSyncTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConfiguracoesSyncTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> chave = const Value.absent(),
                Value<String> valor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConfiguracoesSyncCompanion(
                chave: chave,
                valor: valor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String chave,
                required String valor,
                Value<int> rowid = const Value.absent(),
              }) => ConfiguracoesSyncCompanion.insert(
                chave: chave,
                valor: valor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConfiguracoesSyncTable, ConfiguracoesSyncData>(
                    table,
                  ),
                  BaseReferences<
                    _$BancoLocal,
                    $ConfiguracoesSyncTable,
                    ConfiguracoesSyncData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConfiguracoesSyncTableProcessedTableManager =
    ProcessedTableManager<
      _$BancoLocal,
      $ConfiguracoesSyncTable,
      ConfiguracoesSyncData,
      $$ConfiguracoesSyncTableFilterComposer,
      $$ConfiguracoesSyncTableOrderingComposer,
      $$ConfiguracoesSyncTableAnnotationComposer,
      $$ConfiguracoesSyncTableCreateCompanionBuilder,
      $$ConfiguracoesSyncTableUpdateCompanionBuilder,
      (
        ConfiguracoesSyncData,
        BaseReferences<
          _$BancoLocal,
          $ConfiguracoesSyncTable,
          ConfiguracoesSyncData
        >,
      ),
      ConfiguracoesSyncData,
      PrefetchHooks Function()
    >;

class $BancoLocalManager {
  final _$BancoLocal _db;
  $BancoLocalManager(this._db);
  $$ContasTableTableManager get contas =>
      $$ContasTableTableManager(_db, _db.contas);
  $$DocumentosTableTableManager get documentos =>
      $$DocumentosTableTableManager(_db, _db.documentos);
  $$PedidosTableTableManager get pedidos =>
      $$PedidosTableTableManager(_db, _db.pedidos);
  $$AgendamentosTableTableManager get agendamentos =>
      $$AgendamentosTableTableManager(_db, _db.agendamentos);
  $$ConfiguracoesSyncTableTableManager get configuracoesSync =>
      $$ConfiguracoesSyncTableTableManager(_db, _db.configuracoesSync);
}
