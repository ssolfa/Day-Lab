// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $TestsTable extends Tests with TableInfo<$TestsTable, Test> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _choiceAMeta = const VerificationMeta(
    'choiceA',
  );
  @override
  late final GeneratedColumn<String> choiceA = GeneratedColumn<String>(
    'choice_a',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _choiceBMeta = const VerificationMeta(
    'choiceB',
  );
  @override
  late final GeneratedColumn<String> choiceB = GeneratedColumn<String>(
    'choice_b',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chosenMeta = const VerificationMeta('chosen');
  @override
  late final GeneratedColumn<String> chosen = GeneratedColumn<String>(
    'chosen',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    choiceA,
    choiceB,
    chosen,
    date,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tests';
  @override
  VerificationContext validateIntegrity(
    Insertable<Test> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('choice_a')) {
      context.handle(
        _choiceAMeta,
        choiceA.isAcceptableOrUnknown(data['choice_a']!, _choiceAMeta),
      );
    } else if (isInserting) {
      context.missing(_choiceAMeta);
    }
    if (data.containsKey('choice_b')) {
      context.handle(
        _choiceBMeta,
        choiceB.isAcceptableOrUnknown(data['choice_b']!, _choiceBMeta),
      );
    } else if (isInserting) {
      context.missing(_choiceBMeta);
    }
    if (data.containsKey('chosen')) {
      context.handle(
        _chosenMeta,
        chosen.isAcceptableOrUnknown(data['chosen']!, _chosenMeta),
      );
    } else if (isInserting) {
      context.missing(_chosenMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Test map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Test(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      choiceA: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}choice_a'],
      )!,
      choiceB: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}choice_b'],
      )!,
      chosen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chosen'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $TestsTable createAlias(String alias) {
    return $TestsTable(attachedDatabase, alias);
  }
}

class Test extends DataClass implements Insertable<Test> {
  final int id;
  final String choiceA;
  final String choiceB;
  final String chosen;
  final DateTime date;
  final DateTime createdAt;
  const Test({
    required this.id,
    required this.choiceA,
    required this.choiceB,
    required this.chosen,
    required this.date,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['choice_a'] = Variable<String>(choiceA);
    map['choice_b'] = Variable<String>(choiceB);
    map['chosen'] = Variable<String>(chosen);
    map['date'] = Variable<DateTime>(date);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  TestsCompanion toCompanion(bool nullToAbsent) {
    return TestsCompanion(
      id: Value(id),
      choiceA: Value(choiceA),
      choiceB: Value(choiceB),
      chosen: Value(chosen),
      date: Value(date),
      createdAt: Value(createdAt),
    );
  }

  factory Test.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Test(
      id: serializer.fromJson<int>(json['id']),
      choiceA: serializer.fromJson<String>(json['choiceA']),
      choiceB: serializer.fromJson<String>(json['choiceB']),
      chosen: serializer.fromJson<String>(json['chosen']),
      date: serializer.fromJson<DateTime>(json['date']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'choiceA': serializer.toJson<String>(choiceA),
      'choiceB': serializer.toJson<String>(choiceB),
      'chosen': serializer.toJson<String>(chosen),
      'date': serializer.toJson<DateTime>(date),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Test copyWith({
    int? id,
    String? choiceA,
    String? choiceB,
    String? chosen,
    DateTime? date,
    DateTime? createdAt,
  }) => Test(
    id: id ?? this.id,
    choiceA: choiceA ?? this.choiceA,
    choiceB: choiceB ?? this.choiceB,
    chosen: chosen ?? this.chosen,
    date: date ?? this.date,
    createdAt: createdAt ?? this.createdAt,
  );
  Test copyWithCompanion(TestsCompanion data) {
    return Test(
      id: data.id.present ? data.id.value : this.id,
      choiceA: data.choiceA.present ? data.choiceA.value : this.choiceA,
      choiceB: data.choiceB.present ? data.choiceB.value : this.choiceB,
      chosen: data.chosen.present ? data.chosen.value : this.chosen,
      date: data.date.present ? data.date.value : this.date,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Test(')
          ..write('id: $id, ')
          ..write('choiceA: $choiceA, ')
          ..write('choiceB: $choiceB, ')
          ..write('chosen: $chosen, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, choiceA, choiceB, chosen, date, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Test &&
          other.id == this.id &&
          other.choiceA == this.choiceA &&
          other.choiceB == this.choiceB &&
          other.chosen == this.chosen &&
          other.date == this.date &&
          other.createdAt == this.createdAt);
}

class TestsCompanion extends UpdateCompanion<Test> {
  final Value<int> id;
  final Value<String> choiceA;
  final Value<String> choiceB;
  final Value<String> chosen;
  final Value<DateTime> date;
  final Value<DateTime> createdAt;
  const TestsCompanion({
    this.id = const Value.absent(),
    this.choiceA = const Value.absent(),
    this.choiceB = const Value.absent(),
    this.chosen = const Value.absent(),
    this.date = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  TestsCompanion.insert({
    this.id = const Value.absent(),
    required String choiceA,
    required String choiceB,
    required String chosen,
    required DateTime date,
    required DateTime createdAt,
  }) : choiceA = Value(choiceA),
       choiceB = Value(choiceB),
       chosen = Value(chosen),
       date = Value(date),
       createdAt = Value(createdAt);
  static Insertable<Test> custom({
    Expression<int>? id,
    Expression<String>? choiceA,
    Expression<String>? choiceB,
    Expression<String>? chosen,
    Expression<DateTime>? date,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (choiceA != null) 'choice_a': choiceA,
      if (choiceB != null) 'choice_b': choiceB,
      if (chosen != null) 'chosen': chosen,
      if (date != null) 'date': date,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  TestsCompanion copyWith({
    Value<int>? id,
    Value<String>? choiceA,
    Value<String>? choiceB,
    Value<String>? chosen,
    Value<DateTime>? date,
    Value<DateTime>? createdAt,
  }) {
    return TestsCompanion(
      id: id ?? this.id,
      choiceA: choiceA ?? this.choiceA,
      choiceB: choiceB ?? this.choiceB,
      chosen: chosen ?? this.chosen,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (choiceA.present) {
      map['choice_a'] = Variable<String>(choiceA.value);
    }
    if (choiceB.present) {
      map['choice_b'] = Variable<String>(choiceB.value);
    }
    if (chosen.present) {
      map['chosen'] = Variable<String>(chosen.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TestsCompanion(')
          ..write('id: $id, ')
          ..write('choiceA: $choiceA, ')
          ..write('choiceB: $choiceB, ')
          ..write('chosen: $chosen, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $DailyMoodsTable extends DailyMoods
    with TableInfo<$DailyMoodsTable, DailyMood> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyMoodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _moodMeta = const VerificationMeta('mood');
  @override
  late final GeneratedColumn<int> mood = GeneratedColumn<int>(
    'mood',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productivityMeta = const VerificationMeta(
    'productivity',
  );
  @override
  late final GeneratedColumn<int> productivity = GeneratedColumn<int>(
    'productivity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _energyMeta = const VerificationMeta('energy');
  @override
  late final GeneratedColumn<int> energy = GeneratedColumn<int>(
    'energy',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sleepMeta = const VerificationMeta('sleep');
  @override
  late final GeneratedColumn<int> sleep = GeneratedColumn<int>(
    'sleep',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memoMeta = const VerificationMeta('memo');
  @override
  late final GeneratedColumn<String> memo = GeneratedColumn<String>(
    'memo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    mood,
    productivity,
    energy,
    sleep,
    memo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_moods';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyMood> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('mood')) {
      context.handle(
        _moodMeta,
        mood.isAcceptableOrUnknown(data['mood']!, _moodMeta),
      );
    } else if (isInserting) {
      context.missing(_moodMeta);
    }
    if (data.containsKey('productivity')) {
      context.handle(
        _productivityMeta,
        productivity.isAcceptableOrUnknown(
          data['productivity']!,
          _productivityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_productivityMeta);
    }
    if (data.containsKey('energy')) {
      context.handle(
        _energyMeta,
        energy.isAcceptableOrUnknown(data['energy']!, _energyMeta),
      );
    } else if (isInserting) {
      context.missing(_energyMeta);
    }
    if (data.containsKey('sleep')) {
      context.handle(
        _sleepMeta,
        sleep.isAcceptableOrUnknown(data['sleep']!, _sleepMeta),
      );
    } else if (isInserting) {
      context.missing(_sleepMeta);
    }
    if (data.containsKey('memo')) {
      context.handle(
        _memoMeta,
        memo.isAcceptableOrUnknown(data['memo']!, _memoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyMood map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyMood(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      mood: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mood'],
      )!,
      productivity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}productivity'],
      )!,
      energy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}energy'],
      )!,
      sleep: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep'],
      )!,
      memo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}memo'],
      ),
    );
  }

  @override
  $DailyMoodsTable createAlias(String alias) {
    return $DailyMoodsTable(attachedDatabase, alias);
  }
}

class DailyMood extends DataClass implements Insertable<DailyMood> {
  final int id;
  final DateTime date;
  final int mood;
  final int productivity;
  final int energy;
  final int sleep;
  final String? memo;
  const DailyMood({
    required this.id,
    required this.date,
    required this.mood,
    required this.productivity,
    required this.energy,
    required this.sleep,
    this.memo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['mood'] = Variable<int>(mood);
    map['productivity'] = Variable<int>(productivity);
    map['energy'] = Variable<int>(energy);
    map['sleep'] = Variable<int>(sleep);
    if (!nullToAbsent || memo != null) {
      map['memo'] = Variable<String>(memo);
    }
    return map;
  }

  DailyMoodsCompanion toCompanion(bool nullToAbsent) {
    return DailyMoodsCompanion(
      id: Value(id),
      date: Value(date),
      mood: Value(mood),
      productivity: Value(productivity),
      energy: Value(energy),
      sleep: Value(sleep),
      memo: memo == null && nullToAbsent ? const Value.absent() : Value(memo),
    );
  }

  factory DailyMood.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyMood(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      mood: serializer.fromJson<int>(json['mood']),
      productivity: serializer.fromJson<int>(json['productivity']),
      energy: serializer.fromJson<int>(json['energy']),
      sleep: serializer.fromJson<int>(json['sleep']),
      memo: serializer.fromJson<String?>(json['memo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'mood': serializer.toJson<int>(mood),
      'productivity': serializer.toJson<int>(productivity),
      'energy': serializer.toJson<int>(energy),
      'sleep': serializer.toJson<int>(sleep),
      'memo': serializer.toJson<String?>(memo),
    };
  }

  DailyMood copyWith({
    int? id,
    DateTime? date,
    int? mood,
    int? productivity,
    int? energy,
    int? sleep,
    Value<String?> memo = const Value.absent(),
  }) => DailyMood(
    id: id ?? this.id,
    date: date ?? this.date,
    mood: mood ?? this.mood,
    productivity: productivity ?? this.productivity,
    energy: energy ?? this.energy,
    sleep: sleep ?? this.sleep,
    memo: memo.present ? memo.value : this.memo,
  );
  DailyMood copyWithCompanion(DailyMoodsCompanion data) {
    return DailyMood(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      mood: data.mood.present ? data.mood.value : this.mood,
      productivity: data.productivity.present
          ? data.productivity.value
          : this.productivity,
      energy: data.energy.present ? data.energy.value : this.energy,
      sleep: data.sleep.present ? data.sleep.value : this.sleep,
      memo: data.memo.present ? data.memo.value : this.memo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyMood(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('mood: $mood, ')
          ..write('productivity: $productivity, ')
          ..write('energy: $energy, ')
          ..write('sleep: $sleep, ')
          ..write('memo: $memo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, date, mood, productivity, energy, sleep, memo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyMood &&
          other.id == this.id &&
          other.date == this.date &&
          other.mood == this.mood &&
          other.productivity == this.productivity &&
          other.energy == this.energy &&
          other.sleep == this.sleep &&
          other.memo == this.memo);
}

class DailyMoodsCompanion extends UpdateCompanion<DailyMood> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<int> mood;
  final Value<int> productivity;
  final Value<int> energy;
  final Value<int> sleep;
  final Value<String?> memo;
  const DailyMoodsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.mood = const Value.absent(),
    this.productivity = const Value.absent(),
    this.energy = const Value.absent(),
    this.sleep = const Value.absent(),
    this.memo = const Value.absent(),
  });
  DailyMoodsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required int mood,
    required int productivity,
    required int energy,
    required int sleep,
    this.memo = const Value.absent(),
  }) : date = Value(date),
       mood = Value(mood),
       productivity = Value(productivity),
       energy = Value(energy),
       sleep = Value(sleep);
  static Insertable<DailyMood> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<int>? mood,
    Expression<int>? productivity,
    Expression<int>? energy,
    Expression<int>? sleep,
    Expression<String>? memo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (mood != null) 'mood': mood,
      if (productivity != null) 'productivity': productivity,
      if (energy != null) 'energy': energy,
      if (sleep != null) 'sleep': sleep,
      if (memo != null) 'memo': memo,
    });
  }

  DailyMoodsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<int>? mood,
    Value<int>? productivity,
    Value<int>? energy,
    Value<int>? sleep,
    Value<String?>? memo,
  }) {
    return DailyMoodsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      mood: mood ?? this.mood,
      productivity: productivity ?? this.productivity,
      energy: energy ?? this.energy,
      sleep: sleep ?? this.sleep,
      memo: memo ?? this.memo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (mood.present) {
      map['mood'] = Variable<int>(mood.value);
    }
    if (productivity.present) {
      map['productivity'] = Variable<int>(productivity.value);
    }
    if (energy.present) {
      map['energy'] = Variable<int>(energy.value);
    }
    if (sleep.present) {
      map['sleep'] = Variable<int>(sleep.value);
    }
    if (memo.present) {
      map['memo'] = Variable<String>(memo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyMoodsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('mood: $mood, ')
          ..write('productivity: $productivity, ')
          ..write('energy: $energy, ')
          ..write('sleep: $sleep, ')
          ..write('memo: $memo')
          ..write(')'))
        .toString();
  }
}

class $CustomMetricsTable extends CustomMetrics
    with TableInfo<$CustomMetricsTable, CustomMetric> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomMetricsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('star'),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, icon, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_metrics';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomMetric> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomMetric map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomMetric(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $CustomMetricsTable createAlias(String alias) {
    return $CustomMetricsTable(attachedDatabase, alias);
  }
}

class CustomMetric extends DataClass implements Insertable<CustomMetric> {
  final int id;
  final String name;
  final String icon;
  final int sortOrder;
  const CustomMetric({
    required this.id,
    required this.name,
    required this.icon,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['icon'] = Variable<String>(icon);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  CustomMetricsCompanion toCompanion(bool nullToAbsent) {
    return CustomMetricsCompanion(
      id: Value(id),
      name: Value(name),
      icon: Value(icon),
      sortOrder: Value(sortOrder),
    );
  }

  factory CustomMetric.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomMetric(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      icon: serializer.fromJson<String>(json['icon']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'icon': serializer.toJson<String>(icon),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  CustomMetric copyWith({
    int? id,
    String? name,
    String? icon,
    int? sortOrder,
  }) => CustomMetric(
    id: id ?? this.id,
    name: name ?? this.name,
    icon: icon ?? this.icon,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  CustomMetric copyWithCompanion(CustomMetricsCompanion data) {
    return CustomMetric(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      icon: data.icon.present ? data.icon.value : this.icon,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomMetric(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, icon, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomMetric &&
          other.id == this.id &&
          other.name == this.name &&
          other.icon == this.icon &&
          other.sortOrder == this.sortOrder);
}

class CustomMetricsCompanion extends UpdateCompanion<CustomMetric> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> icon;
  final Value<int> sortOrder;
  const CustomMetricsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.icon = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  CustomMetricsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.icon = const Value.absent(),
    this.sortOrder = const Value.absent(),
  }) : name = Value(name);
  static Insertable<CustomMetric> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? icon,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (icon != null) 'icon': icon,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  CustomMetricsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? icon,
    Value<int>? sortOrder,
  }) {
    return CustomMetricsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomMetricsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $CustomMetricValuesTable extends CustomMetricValues
    with TableInfo<$CustomMetricValuesTable, CustomMetricValue> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomMetricValuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _metricIdMeta = const VerificationMeta(
    'metricId',
  );
  @override
  late final GeneratedColumn<int> metricId = GeneratedColumn<int>(
    'metric_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES custom_metrics (id)',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, metricId, date, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_metric_values';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomMetricValue> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('metric_id')) {
      context.handle(
        _metricIdMeta,
        metricId.isAcceptableOrUnknown(data['metric_id']!, _metricIdMeta),
      );
    } else if (isInserting) {
      context.missing(_metricIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomMetricValue map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomMetricValue(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      metricId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}metric_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $CustomMetricValuesTable createAlias(String alias) {
    return $CustomMetricValuesTable(attachedDatabase, alias);
  }
}

class CustomMetricValue extends DataClass
    implements Insertable<CustomMetricValue> {
  final int id;
  final int metricId;
  final DateTime date;
  final int value;
  const CustomMetricValue({
    required this.id,
    required this.metricId,
    required this.date,
    required this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['metric_id'] = Variable<int>(metricId);
    map['date'] = Variable<DateTime>(date);
    map['value'] = Variable<int>(value);
    return map;
  }

  CustomMetricValuesCompanion toCompanion(bool nullToAbsent) {
    return CustomMetricValuesCompanion(
      id: Value(id),
      metricId: Value(metricId),
      date: Value(date),
      value: Value(value),
    );
  }

  factory CustomMetricValue.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomMetricValue(
      id: serializer.fromJson<int>(json['id']),
      metricId: serializer.fromJson<int>(json['metricId']),
      date: serializer.fromJson<DateTime>(json['date']),
      value: serializer.fromJson<int>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'metricId': serializer.toJson<int>(metricId),
      'date': serializer.toJson<DateTime>(date),
      'value': serializer.toJson<int>(value),
    };
  }

  CustomMetricValue copyWith({
    int? id,
    int? metricId,
    DateTime? date,
    int? value,
  }) => CustomMetricValue(
    id: id ?? this.id,
    metricId: metricId ?? this.metricId,
    date: date ?? this.date,
    value: value ?? this.value,
  );
  CustomMetricValue copyWithCompanion(CustomMetricValuesCompanion data) {
    return CustomMetricValue(
      id: data.id.present ? data.id.value : this.id,
      metricId: data.metricId.present ? data.metricId.value : this.metricId,
      date: data.date.present ? data.date.value : this.date,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomMetricValue(')
          ..write('id: $id, ')
          ..write('metricId: $metricId, ')
          ..write('date: $date, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, metricId, date, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomMetricValue &&
          other.id == this.id &&
          other.metricId == this.metricId &&
          other.date == this.date &&
          other.value == this.value);
}

class CustomMetricValuesCompanion extends UpdateCompanion<CustomMetricValue> {
  final Value<int> id;
  final Value<int> metricId;
  final Value<DateTime> date;
  final Value<int> value;
  const CustomMetricValuesCompanion({
    this.id = const Value.absent(),
    this.metricId = const Value.absent(),
    this.date = const Value.absent(),
    this.value = const Value.absent(),
  });
  CustomMetricValuesCompanion.insert({
    this.id = const Value.absent(),
    required int metricId,
    required DateTime date,
    required int value,
  }) : metricId = Value(metricId),
       date = Value(date),
       value = Value(value);
  static Insertable<CustomMetricValue> custom({
    Expression<int>? id,
    Expression<int>? metricId,
    Expression<DateTime>? date,
    Expression<int>? value,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (metricId != null) 'metric_id': metricId,
      if (date != null) 'date': date,
      if (value != null) 'value': value,
    });
  }

  CustomMetricValuesCompanion copyWith({
    Value<int>? id,
    Value<int>? metricId,
    Value<DateTime>? date,
    Value<int>? value,
  }) {
    return CustomMetricValuesCompanion(
      id: id ?? this.id,
      metricId: metricId ?? this.metricId,
      date: date ?? this.date,
      value: value ?? this.value,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (metricId.present) {
      map['metric_id'] = Variable<int>(metricId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomMetricValuesCompanion(')
          ..write('id: $id, ')
          ..write('metricId: $metricId, ')
          ..write('date: $date, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

class $FavoriteTestsTable extends FavoriteTests
    with TableInfo<$FavoriteTestsTable, FavoriteTest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteTestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _choiceAMeta = const VerificationMeta(
    'choiceA',
  );
  @override
  late final GeneratedColumn<String> choiceA = GeneratedColumn<String>(
    'choice_a',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _choiceBMeta = const VerificationMeta(
    'choiceB',
  );
  @override
  late final GeneratedColumn<String> choiceB = GeneratedColumn<String>(
    'choice_b',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, choiceA, choiceB, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_tests';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteTest> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('choice_a')) {
      context.handle(
        _choiceAMeta,
        choiceA.isAcceptableOrUnknown(data['choice_a']!, _choiceAMeta),
      );
    } else if (isInserting) {
      context.missing(_choiceAMeta);
    }
    if (data.containsKey('choice_b')) {
      context.handle(
        _choiceBMeta,
        choiceB.isAcceptableOrUnknown(data['choice_b']!, _choiceBMeta),
      );
    } else if (isInserting) {
      context.missing(_choiceBMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FavoriteTest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteTest(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      choiceA: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}choice_a'],
      )!,
      choiceB: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}choice_b'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FavoriteTestsTable createAlias(String alias) {
    return $FavoriteTestsTable(attachedDatabase, alias);
  }
}

class FavoriteTest extends DataClass implements Insertable<FavoriteTest> {
  final int id;
  final String choiceA;
  final String choiceB;
  final DateTime createdAt;
  const FavoriteTest({
    required this.id,
    required this.choiceA,
    required this.choiceB,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['choice_a'] = Variable<String>(choiceA);
    map['choice_b'] = Variable<String>(choiceB);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FavoriteTestsCompanion toCompanion(bool nullToAbsent) {
    return FavoriteTestsCompanion(
      id: Value(id),
      choiceA: Value(choiceA),
      choiceB: Value(choiceB),
      createdAt: Value(createdAt),
    );
  }

  factory FavoriteTest.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteTest(
      id: serializer.fromJson<int>(json['id']),
      choiceA: serializer.fromJson<String>(json['choiceA']),
      choiceB: serializer.fromJson<String>(json['choiceB']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'choiceA': serializer.toJson<String>(choiceA),
      'choiceB': serializer.toJson<String>(choiceB),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FavoriteTest copyWith({
    int? id,
    String? choiceA,
    String? choiceB,
    DateTime? createdAt,
  }) => FavoriteTest(
    id: id ?? this.id,
    choiceA: choiceA ?? this.choiceA,
    choiceB: choiceB ?? this.choiceB,
    createdAt: createdAt ?? this.createdAt,
  );
  FavoriteTest copyWithCompanion(FavoriteTestsCompanion data) {
    return FavoriteTest(
      id: data.id.present ? data.id.value : this.id,
      choiceA: data.choiceA.present ? data.choiceA.value : this.choiceA,
      choiceB: data.choiceB.present ? data.choiceB.value : this.choiceB,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteTest(')
          ..write('id: $id, ')
          ..write('choiceA: $choiceA, ')
          ..write('choiceB: $choiceB, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, choiceA, choiceB, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteTest &&
          other.id == this.id &&
          other.choiceA == this.choiceA &&
          other.choiceB == this.choiceB &&
          other.createdAt == this.createdAt);
}

class FavoriteTestsCompanion extends UpdateCompanion<FavoriteTest> {
  final Value<int> id;
  final Value<String> choiceA;
  final Value<String> choiceB;
  final Value<DateTime> createdAt;
  const FavoriteTestsCompanion({
    this.id = const Value.absent(),
    this.choiceA = const Value.absent(),
    this.choiceB = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FavoriteTestsCompanion.insert({
    this.id = const Value.absent(),
    required String choiceA,
    required String choiceB,
    required DateTime createdAt,
  }) : choiceA = Value(choiceA),
       choiceB = Value(choiceB),
       createdAt = Value(createdAt);
  static Insertable<FavoriteTest> custom({
    Expression<int>? id,
    Expression<String>? choiceA,
    Expression<String>? choiceB,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (choiceA != null) 'choice_a': choiceA,
      if (choiceB != null) 'choice_b': choiceB,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FavoriteTestsCompanion copyWith({
    Value<int>? id,
    Value<String>? choiceA,
    Value<String>? choiceB,
    Value<DateTime>? createdAt,
  }) {
    return FavoriteTestsCompanion(
      id: id ?? this.id,
      choiceA: choiceA ?? this.choiceA,
      choiceB: choiceB ?? this.choiceB,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (choiceA.present) {
      map['choice_a'] = Variable<String>(choiceA.value);
    }
    if (choiceB.present) {
      map['choice_b'] = Variable<String>(choiceB.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteTestsCompanion(')
          ..write('id: $id, ')
          ..write('choiceA: $choiceA, ')
          ..write('choiceB: $choiceB, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TestsTable tests = $TestsTable(this);
  late final $DailyMoodsTable dailyMoods = $DailyMoodsTable(this);
  late final $CustomMetricsTable customMetrics = $CustomMetricsTable(this);
  late final $CustomMetricValuesTable customMetricValues =
      $CustomMetricValuesTable(this);
  late final $FavoriteTestsTable favoriteTests = $FavoriteTestsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tests,
    dailyMoods,
    customMetrics,
    customMetricValues,
    favoriteTests,
  ];
}

typedef $$TestsTableCreateCompanionBuilder =
    TestsCompanion Function({
      Value<int> id,
      required String choiceA,
      required String choiceB,
      required String chosen,
      required DateTime date,
      required DateTime createdAt,
    });
typedef $$TestsTableUpdateCompanionBuilder =
    TestsCompanion Function({
      Value<int> id,
      Value<String> choiceA,
      Value<String> choiceB,
      Value<String> chosen,
      Value<DateTime> date,
      Value<DateTime> createdAt,
    });

class $$TestsTableFilterComposer extends Composer<_$AppDatabase, $TestsTable> {
  $$TestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get choiceA => $composableBuilder(
    column: $table.choiceA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get choiceB => $composableBuilder(
    column: $table.choiceB,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chosen => $composableBuilder(
    column: $table.chosen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TestsTableOrderingComposer
    extends Composer<_$AppDatabase, $TestsTable> {
  $$TestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get choiceA => $composableBuilder(
    column: $table.choiceA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get choiceB => $composableBuilder(
    column: $table.choiceB,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chosen => $composableBuilder(
    column: $table.chosen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TestsTable> {
  $$TestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get choiceA =>
      $composableBuilder(column: $table.choiceA, builder: (column) => column);

  GeneratedColumn<String> get choiceB =>
      $composableBuilder(column: $table.choiceB, builder: (column) => column);

  GeneratedColumn<String> get chosen =>
      $composableBuilder(column: $table.chosen, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$TestsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TestsTable,
          Test,
          $$TestsTableFilterComposer,
          $$TestsTableOrderingComposer,
          $$TestsTableAnnotationComposer,
          $$TestsTableCreateCompanionBuilder,
          $$TestsTableUpdateCompanionBuilder,
          (Test, BaseReferences<_$AppDatabase, $TestsTable, Test>),
          Test,
          PrefetchHooks Function()
        > {
  $$TestsTableTableManager(_$AppDatabase db, $TestsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> choiceA = const Value.absent(),
                Value<String> choiceB = const Value.absent(),
                Value<String> chosen = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => TestsCompanion(
                id: id,
                choiceA: choiceA,
                choiceB: choiceB,
                chosen: chosen,
                date: date,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String choiceA,
                required String choiceB,
                required String chosen,
                required DateTime date,
                required DateTime createdAt,
              }) => TestsCompanion.insert(
                id: id,
                choiceA: choiceA,
                choiceB: choiceB,
                chosen: chosen,
                date: date,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TestsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TestsTable,
      Test,
      $$TestsTableFilterComposer,
      $$TestsTableOrderingComposer,
      $$TestsTableAnnotationComposer,
      $$TestsTableCreateCompanionBuilder,
      $$TestsTableUpdateCompanionBuilder,
      (Test, BaseReferences<_$AppDatabase, $TestsTable, Test>),
      Test,
      PrefetchHooks Function()
    >;
typedef $$DailyMoodsTableCreateCompanionBuilder =
    DailyMoodsCompanion Function({
      Value<int> id,
      required DateTime date,
      required int mood,
      required int productivity,
      required int energy,
      required int sleep,
      Value<String?> memo,
    });
typedef $$DailyMoodsTableUpdateCompanionBuilder =
    DailyMoodsCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<int> mood,
      Value<int> productivity,
      Value<int> energy,
      Value<int> sleep,
      Value<String?> memo,
    });

class $$DailyMoodsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyMoodsTable> {
  $$DailyMoodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productivity => $composableBuilder(
    column: $table.productivity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get energy => $composableBuilder(
    column: $table.energy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleep => $composableBuilder(
    column: $table.sleep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get memo => $composableBuilder(
    column: $table.memo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyMoodsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyMoodsTable> {
  $$DailyMoodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productivity => $composableBuilder(
    column: $table.productivity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get energy => $composableBuilder(
    column: $table.energy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleep => $composableBuilder(
    column: $table.sleep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get memo => $composableBuilder(
    column: $table.memo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyMoodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyMoodsTable> {
  $$DailyMoodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<int> get productivity => $composableBuilder(
    column: $table.productivity,
    builder: (column) => column,
  );

  GeneratedColumn<int> get energy =>
      $composableBuilder(column: $table.energy, builder: (column) => column);

  GeneratedColumn<int> get sleep =>
      $composableBuilder(column: $table.sleep, builder: (column) => column);

  GeneratedColumn<String> get memo =>
      $composableBuilder(column: $table.memo, builder: (column) => column);
}

class $$DailyMoodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyMoodsTable,
          DailyMood,
          $$DailyMoodsTableFilterComposer,
          $$DailyMoodsTableOrderingComposer,
          $$DailyMoodsTableAnnotationComposer,
          $$DailyMoodsTableCreateCompanionBuilder,
          $$DailyMoodsTableUpdateCompanionBuilder,
          (
            DailyMood,
            BaseReferences<_$AppDatabase, $DailyMoodsTable, DailyMood>,
          ),
          DailyMood,
          PrefetchHooks Function()
        > {
  $$DailyMoodsTableTableManager(_$AppDatabase db, $DailyMoodsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyMoodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyMoodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyMoodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> mood = const Value.absent(),
                Value<int> productivity = const Value.absent(),
                Value<int> energy = const Value.absent(),
                Value<int> sleep = const Value.absent(),
                Value<String?> memo = const Value.absent(),
              }) => DailyMoodsCompanion(
                id: id,
                date: date,
                mood: mood,
                productivity: productivity,
                energy: energy,
                sleep: sleep,
                memo: memo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required int mood,
                required int productivity,
                required int energy,
                required int sleep,
                Value<String?> memo = const Value.absent(),
              }) => DailyMoodsCompanion.insert(
                id: id,
                date: date,
                mood: mood,
                productivity: productivity,
                energy: energy,
                sleep: sleep,
                memo: memo,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyMoodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyMoodsTable,
      DailyMood,
      $$DailyMoodsTableFilterComposer,
      $$DailyMoodsTableOrderingComposer,
      $$DailyMoodsTableAnnotationComposer,
      $$DailyMoodsTableCreateCompanionBuilder,
      $$DailyMoodsTableUpdateCompanionBuilder,
      (DailyMood, BaseReferences<_$AppDatabase, $DailyMoodsTable, DailyMood>),
      DailyMood,
      PrefetchHooks Function()
    >;
typedef $$CustomMetricsTableCreateCompanionBuilder =
    CustomMetricsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> icon,
      Value<int> sortOrder,
    });
typedef $$CustomMetricsTableUpdateCompanionBuilder =
    CustomMetricsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> icon,
      Value<int> sortOrder,
    });

final class $$CustomMetricsTableReferences
    extends BaseReferences<_$AppDatabase, $CustomMetricsTable, CustomMetric> {
  $$CustomMetricsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$CustomMetricValuesTable, List<CustomMetricValue>>
  _customMetricValuesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.customMetricValues,
        aliasName: $_aliasNameGenerator(
          db.customMetrics.id,
          db.customMetricValues.metricId,
        ),
      );

  $$CustomMetricValuesTableProcessedTableManager get customMetricValuesRefs {
    final manager = $$CustomMetricValuesTableTableManager(
      $_db,
      $_db.customMetricValues,
    ).filter((f) => f.metricId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _customMetricValuesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CustomMetricsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomMetricsTable> {
  $$CustomMetricsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> customMetricValuesRefs(
    Expression<bool> Function($$CustomMetricValuesTableFilterComposer f) f,
  ) {
    final $$CustomMetricValuesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.customMetricValues,
      getReferencedColumn: (t) => t.metricId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomMetricValuesTableFilterComposer(
            $db: $db,
            $table: $db.customMetricValues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomMetricsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomMetricsTable> {
  $$CustomMetricsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomMetricsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomMetricsTable> {
  $$CustomMetricsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> customMetricValuesRefs<T extends Object>(
    Expression<T> Function($$CustomMetricValuesTableAnnotationComposer a) f,
  ) {
    final $$CustomMetricValuesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.customMetricValues,
          getReferencedColumn: (t) => t.metricId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CustomMetricValuesTableAnnotationComposer(
                $db: $db,
                $table: $db.customMetricValues,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CustomMetricsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomMetricsTable,
          CustomMetric,
          $$CustomMetricsTableFilterComposer,
          $$CustomMetricsTableOrderingComposer,
          $$CustomMetricsTableAnnotationComposer,
          $$CustomMetricsTableCreateCompanionBuilder,
          $$CustomMetricsTableUpdateCompanionBuilder,
          (CustomMetric, $$CustomMetricsTableReferences),
          CustomMetric,
          PrefetchHooks Function({bool customMetricValuesRefs})
        > {
  $$CustomMetricsTableTableManager(_$AppDatabase db, $CustomMetricsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomMetricsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomMetricsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomMetricsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => CustomMetricsCompanion(
                id: id,
                name: name,
                icon: icon,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> icon = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => CustomMetricsCompanion.insert(
                id: id,
                name: name,
                icon: icon,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CustomMetricsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({customMetricValuesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (customMetricValuesRefs) db.customMetricValues,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (customMetricValuesRefs)
                    await $_getPrefetchedData<
                      CustomMetric,
                      $CustomMetricsTable,
                      CustomMetricValue
                    >(
                      currentTable: table,
                      referencedTable: $$CustomMetricsTableReferences
                          ._customMetricValuesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CustomMetricsTableReferences(
                            db,
                            table,
                            p0,
                          ).customMetricValuesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.metricId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CustomMetricsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomMetricsTable,
      CustomMetric,
      $$CustomMetricsTableFilterComposer,
      $$CustomMetricsTableOrderingComposer,
      $$CustomMetricsTableAnnotationComposer,
      $$CustomMetricsTableCreateCompanionBuilder,
      $$CustomMetricsTableUpdateCompanionBuilder,
      (CustomMetric, $$CustomMetricsTableReferences),
      CustomMetric,
      PrefetchHooks Function({bool customMetricValuesRefs})
    >;
typedef $$CustomMetricValuesTableCreateCompanionBuilder =
    CustomMetricValuesCompanion Function({
      Value<int> id,
      required int metricId,
      required DateTime date,
      required int value,
    });
typedef $$CustomMetricValuesTableUpdateCompanionBuilder =
    CustomMetricValuesCompanion Function({
      Value<int> id,
      Value<int> metricId,
      Value<DateTime> date,
      Value<int> value,
    });

final class $$CustomMetricValuesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CustomMetricValuesTable,
          CustomMetricValue
        > {
  $$CustomMetricValuesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CustomMetricsTable _metricIdTable(_$AppDatabase db) =>
      db.customMetrics.createAlias(
        $_aliasNameGenerator(
          db.customMetricValues.metricId,
          db.customMetrics.id,
        ),
      );

  $$CustomMetricsTableProcessedTableManager get metricId {
    final $_column = $_itemColumn<int>('metric_id')!;

    final manager = $$CustomMetricsTableTableManager(
      $_db,
      $_db.customMetrics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_metricIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CustomMetricValuesTableFilterComposer
    extends Composer<_$AppDatabase, $CustomMetricValuesTable> {
  $$CustomMetricValuesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  $$CustomMetricsTableFilterComposer get metricId {
    final $$CustomMetricsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.metricId,
      referencedTable: $db.customMetrics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomMetricsTableFilterComposer(
            $db: $db,
            $table: $db.customMetrics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomMetricValuesTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomMetricValuesTable> {
  $$CustomMetricValuesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  $$CustomMetricsTableOrderingComposer get metricId {
    final $$CustomMetricsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.metricId,
      referencedTable: $db.customMetrics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomMetricsTableOrderingComposer(
            $db: $db,
            $table: $db.customMetrics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomMetricValuesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomMetricValuesTable> {
  $$CustomMetricValuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  $$CustomMetricsTableAnnotationComposer get metricId {
    final $$CustomMetricsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.metricId,
      referencedTable: $db.customMetrics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomMetricsTableAnnotationComposer(
            $db: $db,
            $table: $db.customMetrics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CustomMetricValuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomMetricValuesTable,
          CustomMetricValue,
          $$CustomMetricValuesTableFilterComposer,
          $$CustomMetricValuesTableOrderingComposer,
          $$CustomMetricValuesTableAnnotationComposer,
          $$CustomMetricValuesTableCreateCompanionBuilder,
          $$CustomMetricValuesTableUpdateCompanionBuilder,
          (CustomMetricValue, $$CustomMetricValuesTableReferences),
          CustomMetricValue,
          PrefetchHooks Function({bool metricId})
        > {
  $$CustomMetricValuesTableTableManager(
    _$AppDatabase db,
    $CustomMetricValuesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomMetricValuesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomMetricValuesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomMetricValuesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> metricId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> value = const Value.absent(),
              }) => CustomMetricValuesCompanion(
                id: id,
                metricId: metricId,
                date: date,
                value: value,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int metricId,
                required DateTime date,
                required int value,
              }) => CustomMetricValuesCompanion.insert(
                id: id,
                metricId: metricId,
                date: date,
                value: value,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CustomMetricValuesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({metricId = false}) {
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
                    if (metricId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.metricId,
                                referencedTable:
                                    $$CustomMetricValuesTableReferences
                                        ._metricIdTable(db),
                                referencedColumn:
                                    $$CustomMetricValuesTableReferences
                                        ._metricIdTable(db)
                                        .id,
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

typedef $$CustomMetricValuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomMetricValuesTable,
      CustomMetricValue,
      $$CustomMetricValuesTableFilterComposer,
      $$CustomMetricValuesTableOrderingComposer,
      $$CustomMetricValuesTableAnnotationComposer,
      $$CustomMetricValuesTableCreateCompanionBuilder,
      $$CustomMetricValuesTableUpdateCompanionBuilder,
      (CustomMetricValue, $$CustomMetricValuesTableReferences),
      CustomMetricValue,
      PrefetchHooks Function({bool metricId})
    >;
typedef $$FavoriteTestsTableCreateCompanionBuilder =
    FavoriteTestsCompanion Function({
      Value<int> id,
      required String choiceA,
      required String choiceB,
      required DateTime createdAt,
    });
typedef $$FavoriteTestsTableUpdateCompanionBuilder =
    FavoriteTestsCompanion Function({
      Value<int> id,
      Value<String> choiceA,
      Value<String> choiceB,
      Value<DateTime> createdAt,
    });

class $$FavoriteTestsTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteTestsTable> {
  $$FavoriteTestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get choiceA => $composableBuilder(
    column: $table.choiceA,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get choiceB => $composableBuilder(
    column: $table.choiceB,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoriteTestsTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteTestsTable> {
  $$FavoriteTestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get choiceA => $composableBuilder(
    column: $table.choiceA,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get choiceB => $composableBuilder(
    column: $table.choiceB,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoriteTestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteTestsTable> {
  $$FavoriteTestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get choiceA =>
      $composableBuilder(column: $table.choiceA, builder: (column) => column);

  GeneratedColumn<String> get choiceB =>
      $composableBuilder(column: $table.choiceB, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FavoriteTestsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoriteTestsTable,
          FavoriteTest,
          $$FavoriteTestsTableFilterComposer,
          $$FavoriteTestsTableOrderingComposer,
          $$FavoriteTestsTableAnnotationComposer,
          $$FavoriteTestsTableCreateCompanionBuilder,
          $$FavoriteTestsTableUpdateCompanionBuilder,
          (
            FavoriteTest,
            BaseReferences<_$AppDatabase, $FavoriteTestsTable, FavoriteTest>,
          ),
          FavoriteTest,
          PrefetchHooks Function()
        > {
  $$FavoriteTestsTableTableManager(_$AppDatabase db, $FavoriteTestsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteTestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteTestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteTestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> choiceA = const Value.absent(),
                Value<String> choiceB = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FavoriteTestsCompanion(
                id: id,
                choiceA: choiceA,
                choiceB: choiceB,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String choiceA,
                required String choiceB,
                required DateTime createdAt,
              }) => FavoriteTestsCompanion.insert(
                id: id,
                choiceA: choiceA,
                choiceB: choiceB,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoriteTestsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoriteTestsTable,
      FavoriteTest,
      $$FavoriteTestsTableFilterComposer,
      $$FavoriteTestsTableOrderingComposer,
      $$FavoriteTestsTableAnnotationComposer,
      $$FavoriteTestsTableCreateCompanionBuilder,
      $$FavoriteTestsTableUpdateCompanionBuilder,
      (
        FavoriteTest,
        BaseReferences<_$AppDatabase, $FavoriteTestsTable, FavoriteTest>,
      ),
      FavoriteTest,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TestsTableTableManager get tests =>
      $$TestsTableTableManager(_db, _db.tests);
  $$DailyMoodsTableTableManager get dailyMoods =>
      $$DailyMoodsTableTableManager(_db, _db.dailyMoods);
  $$CustomMetricsTableTableManager get customMetrics =>
      $$CustomMetricsTableTableManager(_db, _db.customMetrics);
  $$CustomMetricValuesTableTableManager get customMetricValues =>
      $$CustomMetricValuesTableTableManager(_db, _db.customMetricValues);
  $$FavoriteTestsTableTableManager get favoriteTests =>
      $$FavoriteTestsTableTableManager(_db, _db.favoriteTests);
}
