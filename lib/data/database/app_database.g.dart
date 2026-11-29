// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $TasksTable extends Tasks with TableInfo<$TasksTable, Task> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v7(),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TaskType, int> type = GeneratedColumn<int>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  ).withConverter<TaskType>($TasksTable.$convertertype);
  static const VerificationMeta _baseRewardMeta = const VerificationMeta(
    'baseReward',
  );
  @override
  late final GeneratedColumn<int> baseReward = GeneratedColumn<int>(
    'base_reward',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _consecutiveCompletionsMeta = const VerificationMeta('consecutiveCompletions');
  @override
  late final GeneratedColumn<int> consecutiveCompletions = GeneratedColumn<int>(
    'consecutive_completions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxStreakReachedMeta = const VerificationMeta(
    'maxStreakReached',
  );
  @override
  late final GeneratedColumn<int> maxStreakReached = GeneratedColumn<int>(
    'max_streak_reached',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastCompletedLogicalDateMeta = const VerificationMeta('lastCompletedLogicalDate');
  @override
  late final GeneratedColumn<String> lastCompletedLogicalDate = GeneratedColumn<String>(
    'last_completed_logical_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    clientDefault: () => false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    type,
    baseReward,
    consecutiveCompletions,
    maxStreakReached,
    lastCompletedLogicalDate,
    isCompleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<Task> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('base_reward')) {
      context.handle(
        _baseRewardMeta,
        baseReward.isAcceptableOrUnknown(data['base_reward']!, _baseRewardMeta),
      );
    } else if (isInserting) {
      context.missing(_baseRewardMeta);
    }
    if (data.containsKey('consecutive_completions')) {
      context.handle(
        _consecutiveCompletionsMeta,
        consecutiveCompletions.isAcceptableOrUnknown(
          data['consecutive_completions']!,
          _consecutiveCompletionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_consecutiveCompletionsMeta);
    }
    if (data.containsKey('max_streak_reached')) {
      context.handle(
        _maxStreakReachedMeta,
        maxStreakReached.isAcceptableOrUnknown(
          data['max_streak_reached']!,
          _maxStreakReachedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_maxStreakReachedMeta);
    }
    if (data.containsKey('last_completed_logical_date')) {
      context.handle(
        _lastCompletedLogicalDateMeta,
        lastCompletedLogicalDate.isAcceptableOrUnknown(
          data['last_completed_logical_date']!,
          _lastCompletedLogicalDateMeta,
        ),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Task map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Task(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      type: $TasksTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}type'],
        )!,
      ),
      baseReward: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_reward'],
      )!,
      consecutiveCompletions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}consecutive_completions'],
      )!,
      maxStreakReached: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_streak_reached'],
      )!,
      lastCompletedLogicalDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_completed_logical_date'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
    );
  }

  @override
  $TasksTable createAlias(String alias) {
    return $TasksTable(attachedDatabase, alias);
  }

  static TypeConverter<TaskType, int> $convertertype = const TaskTypeConverter();
}

class Task extends DataClass implements Insertable<Task> {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  final String id;

  /// Human-readable title of the task.
  final String title;

  /// Whether this is a [TaskType.oneTime] or [TaskType.habit].
  final TaskType type;

  /// Base coin reward (1–100) before any streak multiplier.
  final int baseReward;

  /// Current streak of consecutive habit completions.
  final int consecutiveCompletions;

  /// Highest streak count ever reached for this habit.
  final int maxStreakReached;

  /// Logical date (`YYYY-MM-DD`, empty if never) of the most recent completion.
  ///
  /// Stored as text so streak math never depends on device time zones.
  final String lastCompletedLogicalDate;

  /// Whether this task has been completed (one-time tasks only).
  final bool isCompleted;
  const Task({
    required this.id,
    required this.title,
    required this.type,
    required this.baseReward,
    required this.consecutiveCompletions,
    required this.maxStreakReached,
    required this.lastCompletedLogicalDate,
    required this.isCompleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    {
      map['type'] = Variable<int>($TasksTable.$convertertype.toSql(type));
    }
    map['base_reward'] = Variable<int>(baseReward);
    map['consecutive_completions'] = Variable<int>(consecutiveCompletions);
    map['max_streak_reached'] = Variable<int>(maxStreakReached);
    map['last_completed_logical_date'] = Variable<String>(
      lastCompletedLogicalDate,
    );
    map['is_completed'] = Variable<bool>(isCompleted);
    return map;
  }

  TasksCompanion toCompanion(bool nullToAbsent) {
    return TasksCompanion(
      id: Value(id),
      title: Value(title),
      type: Value(type),
      baseReward: Value(baseReward),
      consecutiveCompletions: Value(consecutiveCompletions),
      maxStreakReached: Value(maxStreakReached),
      lastCompletedLogicalDate: Value(lastCompletedLogicalDate),
      isCompleted: Value(isCompleted),
    );
  }

  factory Task.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Task(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      type: serializer.fromJson<TaskType>(json['type']),
      baseReward: serializer.fromJson<int>(json['baseReward']),
      consecutiveCompletions: serializer.fromJson<int>(
        json['consecutiveCompletions'],
      ),
      maxStreakReached: serializer.fromJson<int>(json['maxStreakReached']),
      lastCompletedLogicalDate: serializer.fromJson<String>(
        json['lastCompletedLogicalDate'],
      ),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'type': serializer.toJson<TaskType>(type),
      'baseReward': serializer.toJson<int>(baseReward),
      'consecutiveCompletions': serializer.toJson<int>(consecutiveCompletions),
      'maxStreakReached': serializer.toJson<int>(maxStreakReached),
      'lastCompletedLogicalDate': serializer.toJson<String>(
        lastCompletedLogicalDate,
      ),
      'isCompleted': serializer.toJson<bool>(isCompleted),
    };
  }

  Task copyWith({
    String? id,
    String? title,
    TaskType? type,
    int? baseReward,
    int? consecutiveCompletions,
    int? maxStreakReached,
    String? lastCompletedLogicalDate,
    bool? isCompleted,
  }) => Task(
    id: id ?? this.id,
    title: title ?? this.title,
    type: type ?? this.type,
    baseReward: baseReward ?? this.baseReward,
    consecutiveCompletions: consecutiveCompletions ?? this.consecutiveCompletions,
    maxStreakReached: maxStreakReached ?? this.maxStreakReached,
    lastCompletedLogicalDate: lastCompletedLogicalDate ?? this.lastCompletedLogicalDate,
    isCompleted: isCompleted ?? this.isCompleted,
  );
  Task copyWithCompanion(TasksCompanion data) {
    return Task(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      type: data.type.present ? data.type.value : this.type,
      baseReward: data.baseReward.present ? data.baseReward.value : this.baseReward,
      consecutiveCompletions: data.consecutiveCompletions.present ? data.consecutiveCompletions.value : this.consecutiveCompletions,
      maxStreakReached: data.maxStreakReached.present ? data.maxStreakReached.value : this.maxStreakReached,
      lastCompletedLogicalDate: data.lastCompletedLogicalDate.present ? data.lastCompletedLogicalDate.value : this.lastCompletedLogicalDate,
      isCompleted: data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Task(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('baseReward: $baseReward, ')
          ..write('consecutiveCompletions: $consecutiveCompletions, ')
          ..write('maxStreakReached: $maxStreakReached, ')
          ..write('lastCompletedLogicalDate: $lastCompletedLogicalDate, ')
          ..write('isCompleted: $isCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    type,
    baseReward,
    consecutiveCompletions,
    maxStreakReached,
    lastCompletedLogicalDate,
    isCompleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Task &&
          other.id == this.id &&
          other.title == this.title &&
          other.type == this.type &&
          other.baseReward == this.baseReward &&
          other.consecutiveCompletions == this.consecutiveCompletions &&
          other.maxStreakReached == this.maxStreakReached &&
          other.lastCompletedLogicalDate == this.lastCompletedLogicalDate &&
          other.isCompleted == this.isCompleted);
}

class TasksCompanion extends UpdateCompanion<Task> {
  final Value<String> id;
  final Value<String> title;
  final Value<TaskType> type;
  final Value<int> baseReward;
  final Value<int> consecutiveCompletions;
  final Value<int> maxStreakReached;
  final Value<String> lastCompletedLogicalDate;
  final Value<bool> isCompleted;
  final Value<int> rowid;
  const TasksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.type = const Value.absent(),
    this.baseReward = const Value.absent(),
    this.consecutiveCompletions = const Value.absent(),
    this.maxStreakReached = const Value.absent(),
    this.lastCompletedLogicalDate = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TasksCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required TaskType type,
    required int baseReward,
    required int consecutiveCompletions,
    required int maxStreakReached,
    this.lastCompletedLogicalDate = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : title = Value(title),
       type = Value(type),
       baseReward = Value(baseReward),
       consecutiveCompletions = Value(consecutiveCompletions),
       maxStreakReached = Value(maxStreakReached);
  static Insertable<Task> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? type,
    Expression<int>? baseReward,
    Expression<int>? consecutiveCompletions,
    Expression<int>? maxStreakReached,
    Expression<String>? lastCompletedLogicalDate,
    Expression<bool>? isCompleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (type != null) 'type': type,
      if (baseReward != null) 'base_reward': baseReward,
      if (consecutiveCompletions != null) 'consecutive_completions': consecutiveCompletions,
      if (maxStreakReached != null) 'max_streak_reached': maxStreakReached,
      if (lastCompletedLogicalDate != null) 'last_completed_logical_date': lastCompletedLogicalDate,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TasksCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<TaskType>? type,
    Value<int>? baseReward,
    Value<int>? consecutiveCompletions,
    Value<int>? maxStreakReached,
    Value<String>? lastCompletedLogicalDate,
    Value<bool>? isCompleted,
    Value<int>? rowid,
  }) {
    return TasksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      baseReward: baseReward ?? this.baseReward,
      consecutiveCompletions: consecutiveCompletions ?? this.consecutiveCompletions,
      maxStreakReached: maxStreakReached ?? this.maxStreakReached,
      lastCompletedLogicalDate: lastCompletedLogicalDate ?? this.lastCompletedLogicalDate,
      isCompleted: isCompleted ?? this.isCompleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (type.present) {
      map['type'] = Variable<int>($TasksTable.$convertertype.toSql(type.value));
    }
    if (baseReward.present) {
      map['base_reward'] = Variable<int>(baseReward.value);
    }
    if (consecutiveCompletions.present) {
      map['consecutive_completions'] = Variable<int>(
        consecutiveCompletions.value,
      );
    }
    if (maxStreakReached.present) {
      map['max_streak_reached'] = Variable<int>(maxStreakReached.value);
    }
    if (lastCompletedLogicalDate.present) {
      map['last_completed_logical_date'] = Variable<String>(
        lastCompletedLogicalDate.value,
      );
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TasksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('type: $type, ')
          ..write('baseReward: $baseReward, ')
          ..write('consecutiveCompletions: $consecutiveCompletions, ')
          ..write('maxStreakReached: $maxStreakReached, ')
          ..write('lastCompletedLogicalDate: $lastCompletedLogicalDate, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RewardsTable extends Rewards with TableInfo<$RewardsTable, Reward> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RewardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v7(),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<int> cost = GeneratedColumn<int>(
    'cost',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cooldownSecondsMeta = const VerificationMeta(
    'cooldownSeconds',
  );
  @override
  late final GeneratedColumn<int> cooldownSeconds = GeneratedColumn<int>(
    'cooldown_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nextAvailableAtMeta = const VerificationMeta(
    'nextAvailableAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextAvailableAt = GeneratedColumn<DateTime>(
    'next_available_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    cost,
    cooldownSeconds,
    nextAvailableAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rewards';
  @override
  VerificationContext validateIntegrity(
    Insertable<Reward> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    } else if (isInserting) {
      context.missing(_costMeta);
    }
    if (data.containsKey('cooldown_seconds')) {
      context.handle(
        _cooldownSecondsMeta,
        cooldownSeconds.isAcceptableOrUnknown(
          data['cooldown_seconds']!,
          _cooldownSecondsMeta,
        ),
      );
    }
    if (data.containsKey('next_available_at')) {
      context.handle(
        _nextAvailableAtMeta,
        nextAvailableAt.isAcceptableOrUnknown(
          data['next_available_at']!,
          _nextAvailableAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Reward map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Reward(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cost'],
      )!,
      cooldownSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cooldown_seconds'],
      ),
      nextAvailableAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_available_at'],
      ),
    );
  }

  @override
  $RewardsTable createAlias(String alias) {
    return $RewardsTable(attachedDatabase, alias);
  }
}

class Reward extends DataClass implements Insertable<Reward> {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  final String id;

  /// Human-readable title of the reward.
  final String title;

  /// Coin cost to purchase this reward.
  final int cost;

  /// Minimum seconds that must elapse between purchases (null = no cooldown).
  final int? cooldownSeconds;

  /// The earliest time the reward can be purchased again.
  final DateTime? nextAvailableAt;
  const Reward({
    required this.id,
    required this.title,
    required this.cost,
    this.cooldownSeconds,
    this.nextAvailableAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['cost'] = Variable<int>(cost);
    if (!nullToAbsent || cooldownSeconds != null) {
      map['cooldown_seconds'] = Variable<int>(cooldownSeconds);
    }
    if (!nullToAbsent || nextAvailableAt != null) {
      map['next_available_at'] = Variable<DateTime>(nextAvailableAt);
    }
    return map;
  }

  RewardsCompanion toCompanion(bool nullToAbsent) {
    return RewardsCompanion(
      id: Value(id),
      title: Value(title),
      cost: Value(cost),
      cooldownSeconds: cooldownSeconds == null && nullToAbsent ? const Value.absent() : Value(cooldownSeconds),
      nextAvailableAt: nextAvailableAt == null && nullToAbsent ? const Value.absent() : Value(nextAvailableAt),
    );
  }

  factory Reward.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Reward(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      cost: serializer.fromJson<int>(json['cost']),
      cooldownSeconds: serializer.fromJson<int?>(json['cooldownSeconds']),
      nextAvailableAt: serializer.fromJson<DateTime?>(json['nextAvailableAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'cost': serializer.toJson<int>(cost),
      'cooldownSeconds': serializer.toJson<int?>(cooldownSeconds),
      'nextAvailableAt': serializer.toJson<DateTime?>(nextAvailableAt),
    };
  }

  Reward copyWith({
    String? id,
    String? title,
    int? cost,
    Value<int?> cooldownSeconds = const Value.absent(),
    Value<DateTime?> nextAvailableAt = const Value.absent(),
  }) => Reward(
    id: id ?? this.id,
    title: title ?? this.title,
    cost: cost ?? this.cost,
    cooldownSeconds: cooldownSeconds.present ? cooldownSeconds.value : this.cooldownSeconds,
    nextAvailableAt: nextAvailableAt.present ? nextAvailableAt.value : this.nextAvailableAt,
  );
  Reward copyWithCompanion(RewardsCompanion data) {
    return Reward(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      cost: data.cost.present ? data.cost.value : this.cost,
      cooldownSeconds: data.cooldownSeconds.present ? data.cooldownSeconds.value : this.cooldownSeconds,
      nextAvailableAt: data.nextAvailableAt.present ? data.nextAvailableAt.value : this.nextAvailableAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Reward(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('cost: $cost, ')
          ..write('cooldownSeconds: $cooldownSeconds, ')
          ..write('nextAvailableAt: $nextAvailableAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, cost, cooldownSeconds, nextAvailableAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Reward &&
          other.id == this.id &&
          other.title == this.title &&
          other.cost == this.cost &&
          other.cooldownSeconds == this.cooldownSeconds &&
          other.nextAvailableAt == this.nextAvailableAt);
}

class RewardsCompanion extends UpdateCompanion<Reward> {
  final Value<String> id;
  final Value<String> title;
  final Value<int> cost;
  final Value<int?> cooldownSeconds;
  final Value<DateTime?> nextAvailableAt;
  final Value<int> rowid;
  const RewardsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.cost = const Value.absent(),
    this.cooldownSeconds = const Value.absent(),
    this.nextAvailableAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RewardsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required int cost,
    this.cooldownSeconds = const Value.absent(),
    this.nextAvailableAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : title = Value(title),
       cost = Value(cost);
  static Insertable<Reward> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? cost,
    Expression<int>? cooldownSeconds,
    Expression<DateTime>? nextAvailableAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (cost != null) 'cost': cost,
      if (cooldownSeconds != null) 'cooldown_seconds': cooldownSeconds,
      if (nextAvailableAt != null) 'next_available_at': nextAvailableAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RewardsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<int>? cost,
    Value<int?>? cooldownSeconds,
    Value<DateTime?>? nextAvailableAt,
    Value<int>? rowid,
  }) {
    return RewardsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      cost: cost ?? this.cost,
      cooldownSeconds: cooldownSeconds ?? this.cooldownSeconds,
      nextAvailableAt: nextAvailableAt ?? this.nextAvailableAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (cost.present) {
      map['cost'] = Variable<int>(cost.value);
    }
    if (cooldownSeconds.present) {
      map['cooldown_seconds'] = Variable<int>(cooldownSeconds.value);
    }
    if (nextAvailableAt.present) {
      map['next_available_at'] = Variable<DateTime>(nextAvailableAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RewardsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('cost: $cost, ')
          ..write('cooldownSeconds: $cooldownSeconds, ')
          ..write('nextAvailableAt: $nextAvailableAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LedgersTable extends Ledgers with TableInfo<$LedgersTable, Ledger> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LedgersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v7(),
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
    'task_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tasks (id)',
    ),
  );
  static const VerificationMeta _rewardIdMeta = const VerificationMeta(
    'rewardId',
  );
  @override
  late final GeneratedColumn<String> rewardId = GeneratedColumn<String>(
    'reward_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES rewards (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<EntryType, int> entryType = GeneratedColumn<int>(
    'entry_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  ).withConverter<EntryType>($LedgersTable.$converterentryType);
  static const VerificationMeta _baseAmountMeta = const VerificationMeta(
    'baseAmount',
  );
  @override
  late final GeneratedColumn<int> baseAmount = GeneratedColumn<int>(
    'base_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finalAmountMeta = const VerificationMeta(
    'finalAmount',
  );
  @override
  late final GeneratedColumn<int> finalAmount = GeneratedColumn<int>(
    'final_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appliedMultiplierMeta = const VerificationMeta(
    'appliedMultiplier',
  );
  @override
  late final GeneratedColumn<double> appliedMultiplier = GeneratedColumn<double>(
    'applied_multiplier',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    taskId,
    rewardId,
    entryType,
    baseAmount,
    finalAmount,
    appliedMultiplier,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ledgers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Ledger> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    }
    if (data.containsKey('reward_id')) {
      context.handle(
        _rewardIdMeta,
        rewardId.isAcceptableOrUnknown(data['reward_id']!, _rewardIdMeta),
      );
    }
    if (data.containsKey('base_amount')) {
      context.handle(
        _baseAmountMeta,
        baseAmount.isAcceptableOrUnknown(data['base_amount']!, _baseAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_baseAmountMeta);
    }
    if (data.containsKey('final_amount')) {
      context.handle(
        _finalAmountMeta,
        finalAmount.isAcceptableOrUnknown(
          data['final_amount']!,
          _finalAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_finalAmountMeta);
    }
    if (data.containsKey('applied_multiplier')) {
      context.handle(
        _appliedMultiplierMeta,
        appliedMultiplier.isAcceptableOrUnknown(
          data['applied_multiplier']!,
          _appliedMultiplierMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_appliedMultiplierMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Ledger map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Ledger(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_id'],
      ),
      rewardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_id'],
      ),
      entryType: $LedgersTable.$converterentryType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}entry_type'],
        )!,
      ),
      baseAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_amount'],
      )!,
      finalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}final_amount'],
      )!,
      appliedMultiplier: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}applied_multiplier'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $LedgersTable createAlias(String alias) {
    return $LedgersTable(attachedDatabase, alias);
  }

  static TypeConverter<EntryType, int> $converterentryType = const EntryTypeConverter();
}

class Ledger extends DataClass implements Insertable<Ledger> {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  final String id;

  /// Optional reference to the [Tasks] entry that triggered this ledger event.
  final String? taskId;

  /// Optional reference to the [Rewards] entry that triggered this ledger event.
  final String? rewardId;

  /// Category of the transaction (completion, purchase, or freeze).
  final EntryType entryType;

  /// The raw coin amount before any multiplier is applied.
  final int baseAmount;

  /// The net coin change applied to the balance.
  ///
  /// Positive for task completions, negative for shop purchases.
  final int finalAmount;

  /// The streak multiplier applied when [entryType] is [EntryType.taskCompletion].
  final double appliedMultiplier;

  /// Timestamp of when this entry was created, set automatically on insert.
  final DateTime createdAt;
  const Ledger({
    required this.id,
    this.taskId,
    this.rewardId,
    required this.entryType,
    required this.baseAmount,
    required this.finalAmount,
    required this.appliedMultiplier,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || taskId != null) {
      map['task_id'] = Variable<String>(taskId);
    }
    if (!nullToAbsent || rewardId != null) {
      map['reward_id'] = Variable<String>(rewardId);
    }
    {
      map['entry_type'] = Variable<int>(
        $LedgersTable.$converterentryType.toSql(entryType),
      );
    }
    map['base_amount'] = Variable<int>(baseAmount);
    map['final_amount'] = Variable<int>(finalAmount);
    map['applied_multiplier'] = Variable<double>(appliedMultiplier);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  LedgersCompanion toCompanion(bool nullToAbsent) {
    return LedgersCompanion(
      id: Value(id),
      taskId: taskId == null && nullToAbsent ? const Value.absent() : Value(taskId),
      rewardId: rewardId == null && nullToAbsent ? const Value.absent() : Value(rewardId),
      entryType: Value(entryType),
      baseAmount: Value(baseAmount),
      finalAmount: Value(finalAmount),
      appliedMultiplier: Value(appliedMultiplier),
      createdAt: Value(createdAt),
    );
  }

  factory Ledger.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Ledger(
      id: serializer.fromJson<String>(json['id']),
      taskId: serializer.fromJson<String?>(json['taskId']),
      rewardId: serializer.fromJson<String?>(json['rewardId']),
      entryType: serializer.fromJson<EntryType>(json['entryType']),
      baseAmount: serializer.fromJson<int>(json['baseAmount']),
      finalAmount: serializer.fromJson<int>(json['finalAmount']),
      appliedMultiplier: serializer.fromJson<double>(json['appliedMultiplier']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'taskId': serializer.toJson<String?>(taskId),
      'rewardId': serializer.toJson<String?>(rewardId),
      'entryType': serializer.toJson<EntryType>(entryType),
      'baseAmount': serializer.toJson<int>(baseAmount),
      'finalAmount': serializer.toJson<int>(finalAmount),
      'appliedMultiplier': serializer.toJson<double>(appliedMultiplier),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Ledger copyWith({
    String? id,
    Value<String?> taskId = const Value.absent(),
    Value<String?> rewardId = const Value.absent(),
    EntryType? entryType,
    int? baseAmount,
    int? finalAmount,
    double? appliedMultiplier,
    DateTime? createdAt,
  }) => Ledger(
    id: id ?? this.id,
    taskId: taskId.present ? taskId.value : this.taskId,
    rewardId: rewardId.present ? rewardId.value : this.rewardId,
    entryType: entryType ?? this.entryType,
    baseAmount: baseAmount ?? this.baseAmount,
    finalAmount: finalAmount ?? this.finalAmount,
    appliedMultiplier: appliedMultiplier ?? this.appliedMultiplier,
    createdAt: createdAt ?? this.createdAt,
  );
  Ledger copyWithCompanion(LedgersCompanion data) {
    return Ledger(
      id: data.id.present ? data.id.value : this.id,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      rewardId: data.rewardId.present ? data.rewardId.value : this.rewardId,
      entryType: data.entryType.present ? data.entryType.value : this.entryType,
      baseAmount: data.baseAmount.present ? data.baseAmount.value : this.baseAmount,
      finalAmount: data.finalAmount.present ? data.finalAmount.value : this.finalAmount,
      appliedMultiplier: data.appliedMultiplier.present ? data.appliedMultiplier.value : this.appliedMultiplier,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Ledger(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('rewardId: $rewardId, ')
          ..write('entryType: $entryType, ')
          ..write('baseAmount: $baseAmount, ')
          ..write('finalAmount: $finalAmount, ')
          ..write('appliedMultiplier: $appliedMultiplier, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    taskId,
    rewardId,
    entryType,
    baseAmount,
    finalAmount,
    appliedMultiplier,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Ledger &&
          other.id == this.id &&
          other.taskId == this.taskId &&
          other.rewardId == this.rewardId &&
          other.entryType == this.entryType &&
          other.baseAmount == this.baseAmount &&
          other.finalAmount == this.finalAmount &&
          other.appliedMultiplier == this.appliedMultiplier &&
          other.createdAt == this.createdAt);
}

class LedgersCompanion extends UpdateCompanion<Ledger> {
  final Value<String> id;
  final Value<String?> taskId;
  final Value<String?> rewardId;
  final Value<EntryType> entryType;
  final Value<int> baseAmount;
  final Value<int> finalAmount;
  final Value<double> appliedMultiplier;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const LedgersCompanion({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.rewardId = const Value.absent(),
    this.entryType = const Value.absent(),
    this.baseAmount = const Value.absent(),
    this.finalAmount = const Value.absent(),
    this.appliedMultiplier = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LedgersCompanion.insert({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.rewardId = const Value.absent(),
    required EntryType entryType,
    required int baseAmount,
    required int finalAmount,
    required double appliedMultiplier,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : entryType = Value(entryType),
       baseAmount = Value(baseAmount),
       finalAmount = Value(finalAmount),
       appliedMultiplier = Value(appliedMultiplier);
  static Insertable<Ledger> custom({
    Expression<String>? id,
    Expression<String>? taskId,
    Expression<String>? rewardId,
    Expression<int>? entryType,
    Expression<int>? baseAmount,
    Expression<int>? finalAmount,
    Expression<double>? appliedMultiplier,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskId != null) 'task_id': taskId,
      if (rewardId != null) 'reward_id': rewardId,
      if (entryType != null) 'entry_type': entryType,
      if (baseAmount != null) 'base_amount': baseAmount,
      if (finalAmount != null) 'final_amount': finalAmount,
      if (appliedMultiplier != null) 'applied_multiplier': appliedMultiplier,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LedgersCompanion copyWith({
    Value<String>? id,
    Value<String?>? taskId,
    Value<String?>? rewardId,
    Value<EntryType>? entryType,
    Value<int>? baseAmount,
    Value<int>? finalAmount,
    Value<double>? appliedMultiplier,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return LedgersCompanion(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      rewardId: rewardId ?? this.rewardId,
      entryType: entryType ?? this.entryType,
      baseAmount: baseAmount ?? this.baseAmount,
      finalAmount: finalAmount ?? this.finalAmount,
      appliedMultiplier: appliedMultiplier ?? this.appliedMultiplier,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (rewardId.present) {
      map['reward_id'] = Variable<String>(rewardId.value);
    }
    if (entryType.present) {
      map['entry_type'] = Variable<int>(
        $LedgersTable.$converterentryType.toSql(entryType.value),
      );
    }
    if (baseAmount.present) {
      map['base_amount'] = Variable<int>(baseAmount.value);
    }
    if (finalAmount.present) {
      map['final_amount'] = Variable<int>(finalAmount.value);
    }
    if (appliedMultiplier.present) {
      map['applied_multiplier'] = Variable<double>(appliedMultiplier.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LedgersCompanion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('rewardId: $rewardId, ')
          ..write('entryType: $entryType, ')
          ..write('baseAmount: $baseAmount, ')
          ..write('finalAmount: $finalAmount, ')
          ..write('appliedMultiplier: $appliedMultiplier, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v7(),
  );
  static const VerificationMeta _freezeChargesMeta = const VerificationMeta(
    'freezeCharges',
  );
  @override
  late final GeneratedColumn<int> freezeCharges = GeneratedColumn<int>(
    'freeze_charges',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, freezeCharges];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<User> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('freeze_charges')) {
      context.handle(
        _freezeChargesMeta,
        freezeCharges.isAcceptableOrUnknown(
          data['freeze_charges']!,
          _freezeChargesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_freezeChargesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      freezeCharges: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}freeze_charges'],
      )!,
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  final String id;

  /// Number of streak freeze charges available to the user.
  final int freezeCharges;
  const User({required this.id, required this.freezeCharges});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['freeze_charges'] = Variable<int>(freezeCharges);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(id: Value(id), freezeCharges: Value(freezeCharges));
  }

  factory User.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<String>(json['id']),
      freezeCharges: serializer.fromJson<int>(json['freezeCharges']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'freezeCharges': serializer.toJson<int>(freezeCharges),
    };
  }

  User copyWith({String? id, int? freezeCharges}) => User(
    id: id ?? this.id,
    freezeCharges: freezeCharges ?? this.freezeCharges,
  );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      freezeCharges: data.freezeCharges.present ? data.freezeCharges.value : this.freezeCharges,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('freezeCharges: $freezeCharges')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, freezeCharges);
  @override
  bool operator ==(Object other) => identical(this, other) || (other is User && other.id == this.id && other.freezeCharges == this.freezeCharges);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<String> id;
  final Value<int> freezeCharges;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.freezeCharges = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    this.id = const Value.absent(),
    required int freezeCharges,
    this.rowid = const Value.absent(),
  }) : freezeCharges = Value(freezeCharges);
  static Insertable<User> custom({
    Expression<String>? id,
    Expression<int>? freezeCharges,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (freezeCharges != null) 'freeze_charges': freezeCharges,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith({
    Value<String>? id,
    Value<int>? freezeCharges,
    Value<int>? rowid,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      freezeCharges: freezeCharges ?? this.freezeCharges,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (freezeCharges.present) {
      map['freeze_charges'] = Variable<int>(freezeCharges.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('freezeCharges: $freezeCharges, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CompletionsTable extends Completions with TableInfo<$CompletionsTable, Completion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompletionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v7(),
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
    'task_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tasks (id)',
    ),
  );
  static const VerificationMeta _logicalDateMeta = const VerificationMeta(
    'logicalDate',
  );
  @override
  late final GeneratedColumn<String> logicalDate = GeneratedColumn<String>(
    'logical_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc(),
  );
  @override
  List<GeneratedColumn> get $columns => [id, taskId, logicalDate, completedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'completions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Completion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    } else if (isInserting) {
      context.missing(_taskIdMeta);
    }
    if (data.containsKey('logical_date')) {
      context.handle(
        _logicalDateMeta,
        logicalDate.isAcceptableOrUnknown(
          data['logical_date']!,
          _logicalDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_logicalDateMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {taskId, logicalDate},
  ];
  @override
  Completion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Completion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_id'],
      )!,
      logicalDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logical_date'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $CompletionsTable createAlias(String alias) {
    return $CompletionsTable(attachedDatabase, alias);
  }
}

class Completion extends DataClass implements Insertable<Completion> {
  /// Primary key, a UUID v7 string (auto-generated on insert).
  final String id;

  /// The task or habit that was completed.
  final String taskId;

  /// Logical date in `YYYY-MM-DD` form, so dates never shift with time zones.
  final String logicalDate;

  /// UTC instant at which the completion was recorded.
  final DateTime completedAt;
  const Completion({
    required this.id,
    required this.taskId,
    required this.logicalDate,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['task_id'] = Variable<String>(taskId);
    map['logical_date'] = Variable<String>(logicalDate);
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  CompletionsCompanion toCompanion(bool nullToAbsent) {
    return CompletionsCompanion(
      id: Value(id),
      taskId: Value(taskId),
      logicalDate: Value(logicalDate),
      completedAt: Value(completedAt),
    );
  }

  factory Completion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Completion(
      id: serializer.fromJson<String>(json['id']),
      taskId: serializer.fromJson<String>(json['taskId']),
      logicalDate: serializer.fromJson<String>(json['logicalDate']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'taskId': serializer.toJson<String>(taskId),
      'logicalDate': serializer.toJson<String>(logicalDate),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  Completion copyWith({
    String? id,
    String? taskId,
    String? logicalDate,
    DateTime? completedAt,
  }) => Completion(
    id: id ?? this.id,
    taskId: taskId ?? this.taskId,
    logicalDate: logicalDate ?? this.logicalDate,
    completedAt: completedAt ?? this.completedAt,
  );
  Completion copyWithCompanion(CompletionsCompanion data) {
    return Completion(
      id: data.id.present ? data.id.value : this.id,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      logicalDate: data.logicalDate.present ? data.logicalDate.value : this.logicalDate,
      completedAt: data.completedAt.present ? data.completedAt.value : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Completion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('logicalDate: $logicalDate, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, taskId, logicalDate, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Completion && other.id == this.id && other.taskId == this.taskId && other.logicalDate == this.logicalDate && other.completedAt == this.completedAt);
}

class CompletionsCompanion extends UpdateCompanion<Completion> {
  final Value<String> id;
  final Value<String> taskId;
  final Value<String> logicalDate;
  final Value<DateTime> completedAt;
  final Value<int> rowid;
  const CompletionsCompanion({
    this.id = const Value.absent(),
    this.taskId = const Value.absent(),
    this.logicalDate = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CompletionsCompanion.insert({
    this.id = const Value.absent(),
    required String taskId,
    required String logicalDate,
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : taskId = Value(taskId),
       logicalDate = Value(logicalDate);
  static Insertable<Completion> custom({
    Expression<String>? id,
    Expression<String>? taskId,
    Expression<String>? logicalDate,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskId != null) 'task_id': taskId,
      if (logicalDate != null) 'logical_date': logicalDate,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CompletionsCompanion copyWith({
    Value<String>? id,
    Value<String>? taskId,
    Value<String>? logicalDate,
    Value<DateTime>? completedAt,
    Value<int>? rowid,
  }) {
    return CompletionsCompanion(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      logicalDate: logicalDate ?? this.logicalDate,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (logicalDate.present) {
      map['logical_date'] = Variable<String>(logicalDate.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompletionsCompanion(')
          ..write('id: $id, ')
          ..write('taskId: $taskId, ')
          ..write('logicalDate: $logicalDate, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $TasksTable tasks = $TasksTable(this);
  late final $RewardsTable rewards = $RewardsTable(this);
  late final $LedgersTable ledgers = $LedgersTable(this);
  late final $UsersTable users = $UsersTable(this);
  late final $CompletionsTable completions = $CompletionsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tasks,
    rewards,
    ledgers,
    users,
    completions,
  ];
}

typedef $$TasksTableCreateCompanionBuilder = TasksCompanion Function({
  Value<String> id,
  required String title,
  required TaskType type,
  required int baseReward,
  required int consecutiveCompletions,
  required int maxStreakReached,
  Value<String> lastCompletedLogicalDate,
  Value<bool> isCompleted,
  Value<int> rowid,
});
typedef $$TasksTableUpdateCompanionBuilder = TasksCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<TaskType> type,
  Value<int> baseReward,
  Value<int> consecutiveCompletions,
  Value<int> maxStreakReached,
  Value<String> lastCompletedLogicalDate,
  Value<bool> isCompleted,
  Value<int> rowid,
});

final class $$TasksTableReferences extends BaseReferences<_$AppDatabase, $TasksTable, Task> {
  $$TasksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LedgersTable, List<Ledger>> _ledgersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.ledgers,
    aliasName: 'tasks__id__ledgers__task_id',
  );

  $$LedgersTableProcessedTableManager get ledgersRefs {
    final manager = $$LedgersTableTableManager(
      $_db,
      $_db.ledgers,
    ).filter((f) => f.taskId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ledgersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CompletionsTable, List<Completion>> _completionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.completions,
    aliasName: 'tasks__id__completions__task_id',
  );

  $$CompletionsTableProcessedTableManager get completionsRefs {
    final manager = $$CompletionsTableTableManager(
      $_db,
      $_db.completions,
    ).filter((f) => f.taskId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_completionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TasksTableFilterComposer extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TaskType, TaskType, int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get baseReward => $composableBuilder(
    column: $table.baseReward,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get consecutiveCompletions => $composableBuilder(
    column: $table.consecutiveCompletions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxStreakReached => $composableBuilder(
    column: $table.maxStreakReached,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastCompletedLogicalDate => $composableBuilder(
    column: $table.lastCompletedLogicalDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> ledgersRefs(
    Expression<bool> Function($$LedgersTableFilterComposer f) f,
  ) {
    final $$LedgersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ledgers,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LedgersTableFilterComposer(
            $db: $db,
            $table: $db.ledgers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> completionsRefs(
    Expression<bool> Function($$CompletionsTableFilterComposer f) f,
  ) {
    final $$CompletionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.completions,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompletionsTableFilterComposer(
            $db: $db,
            $table: $db.completions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TasksTableOrderingComposer extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseReward => $composableBuilder(
    column: $table.baseReward,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get consecutiveCompletions => $composableBuilder(
    column: $table.consecutiveCompletions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxStreakReached => $composableBuilder(
    column: $table.maxStreakReached,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastCompletedLogicalDate => $composableBuilder(
    column: $table.lastCompletedLogicalDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TasksTableAnnotationComposer extends Composer<_$AppDatabase, $TasksTable> {
  $$TasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title => $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TaskType, int> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get baseReward => $composableBuilder(
    column: $table.baseReward,
    builder: (column) => column,
  );

  GeneratedColumn<int> get consecutiveCompletions => $composableBuilder(
    column: $table.consecutiveCompletions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxStreakReached => $composableBuilder(
    column: $table.maxStreakReached,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastCompletedLogicalDate => $composableBuilder(
    column: $table.lastCompletedLogicalDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  Expression<T> ledgersRefs<T extends Object>(
    Expression<T> Function($$LedgersTableAnnotationComposer a) f,
  ) {
    final $$LedgersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ledgers,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LedgersTableAnnotationComposer(
            $db: $db,
            $table: $db.ledgers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> completionsRefs<T extends Object>(
    Expression<T> Function($$CompletionsTableAnnotationComposer a) f,
  ) {
    final $$CompletionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.completions,
      getReferencedColumn: (t) => t.taskId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompletionsTableAnnotationComposer(
            $db: $db,
            $table: $db.completions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TasksTable,
          Task,
          $$TasksTableFilterComposer,
          $$TasksTableOrderingComposer,
          $$TasksTableAnnotationComposer,
          $$TasksTableCreateCompanionBuilder,
          $$TasksTableUpdateCompanionBuilder,
          (Task, $$TasksTableReferences),
          Task,
          PrefetchHooks Function({bool ledgersRefs, bool completionsRefs})
        > {
  $$TasksTableTableManager(_$AppDatabase db, $TasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$TasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$TasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$TasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<TaskType> type = const Value.absent(),
                Value<int> baseReward = const Value.absent(),
                Value<int> consecutiveCompletions = const Value.absent(),
                Value<int> maxStreakReached = const Value.absent(),
                Value<String> lastCompletedLogicalDate = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TasksCompanion(
                id: id,
                title: title,
                type: type,
                baseReward: baseReward,
                consecutiveCompletions: consecutiveCompletions,
                maxStreakReached: maxStreakReached,
                lastCompletedLogicalDate: lastCompletedLogicalDate,
                isCompleted: isCompleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String title,
                required TaskType type,
                required int baseReward,
                required int consecutiveCompletions,
                required int maxStreakReached,
                Value<String> lastCompletedLogicalDate = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TasksCompanion.insert(
                id: id,
                title: title,
                type: type,
                baseReward: baseReward,
                consecutiveCompletions: consecutiveCompletions,
                maxStreakReached: maxStreakReached,
                lastCompletedLogicalDate: lastCompletedLogicalDate,
                isCompleted: isCompleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TasksTable, Task>(table),
                  $$TasksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ledgersRefs = false, completionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (ledgersRefs) db.ledgers,
                if (completionsRefs) db.completions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ledgersRefs)
                    await $_getPrefetchedDataByColumns<Task, $TasksTable, Ledger, $LedgersTable>(
                      currentTable: table,
                      referencedTable: $$TasksTableReferences._ledgersRefsTable(db),
                      managerFromTypedResult: (p0) => $$TasksTableReferences(db, table, p0).ledgersRefs,
                      currentColumn: 'id',
                      referencedColumn: 'task_id',
                      typedResults: items,
                    ),
                  if (completionsRefs)
                    await $_getPrefetchedDataByColumns<Task, $TasksTable, Completion, $CompletionsTable>(
                      currentTable: table,
                      referencedTable: $$TasksTableReferences._completionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$TasksTableReferences(
                        db,
                        table,
                        p0,
                      ).completionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'task_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TasksTable,
      Task,
      $$TasksTableFilterComposer,
      $$TasksTableOrderingComposer,
      $$TasksTableAnnotationComposer,
      $$TasksTableCreateCompanionBuilder,
      $$TasksTableUpdateCompanionBuilder,
      (Task, $$TasksTableReferences),
      Task,
      PrefetchHooks Function({bool ledgersRefs, bool completionsRefs})
    >;
typedef $$RewardsTableCreateCompanionBuilder = RewardsCompanion Function({
  Value<String> id,
  required String title,
  required int cost,
  Value<int?> cooldownSeconds,
  Value<DateTime?> nextAvailableAt,
  Value<int> rowid,
});
typedef $$RewardsTableUpdateCompanionBuilder = RewardsCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<int> cost,
  Value<int?> cooldownSeconds,
  Value<DateTime?> nextAvailableAt,
  Value<int> rowid,
});

final class $$RewardsTableReferences extends BaseReferences<_$AppDatabase, $RewardsTable, Reward> {
  $$RewardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LedgersTable, List<Ledger>> _ledgersRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.ledgers,
    aliasName: 'rewards__id__ledgers__reward_id',
  );

  $$LedgersTableProcessedTableManager get ledgersRefs {
    final manager = $$LedgersTableTableManager(
      $_db,
      $_db.ledgers,
    ).filter((f) => f.rewardId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ledgersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RewardsTableFilterComposer extends Composer<_$AppDatabase, $RewardsTable> {
  $$RewardsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cooldownSeconds => $composableBuilder(
    column: $table.cooldownSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAvailableAt => $composableBuilder(
    column: $table.nextAvailableAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> ledgersRefs(
    Expression<bool> Function($$LedgersTableFilterComposer f) f,
  ) {
    final $$LedgersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ledgers,
      getReferencedColumn: (t) => t.rewardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LedgersTableFilterComposer(
            $db: $db,
            $table: $db.ledgers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RewardsTableOrderingComposer extends Composer<_$AppDatabase, $RewardsTable> {
  $$RewardsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cooldownSeconds => $composableBuilder(
    column: $table.cooldownSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAvailableAt => $composableBuilder(
    column: $table.nextAvailableAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RewardsTableAnnotationComposer extends Composer<_$AppDatabase, $RewardsTable> {
  $$RewardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title => $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get cost => $composableBuilder(column: $table.cost, builder: (column) => column);

  GeneratedColumn<int> get cooldownSeconds => $composableBuilder(
    column: $table.cooldownSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextAvailableAt => $composableBuilder(
    column: $table.nextAvailableAt,
    builder: (column) => column,
  );

  Expression<T> ledgersRefs<T extends Object>(
    Expression<T> Function($$LedgersTableAnnotationComposer a) f,
  ) {
    final $$LedgersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.ledgers,
      getReferencedColumn: (t) => t.rewardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LedgersTableAnnotationComposer(
            $db: $db,
            $table: $db.ledgers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RewardsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RewardsTable,
          Reward,
          $$RewardsTableFilterComposer,
          $$RewardsTableOrderingComposer,
          $$RewardsTableAnnotationComposer,
          $$RewardsTableCreateCompanionBuilder,
          $$RewardsTableUpdateCompanionBuilder,
          (Reward, $$RewardsTableReferences),
          Reward,
          PrefetchHooks Function({bool ledgersRefs})
        > {
  $$RewardsTableTableManager(_$AppDatabase db, $RewardsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$RewardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$RewardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$RewardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> cost = const Value.absent(),
                Value<int?> cooldownSeconds = const Value.absent(),
                Value<DateTime?> nextAvailableAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RewardsCompanion(
                id: id,
                title: title,
                cost: cost,
                cooldownSeconds: cooldownSeconds,
                nextAvailableAt: nextAvailableAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String title,
                required int cost,
                Value<int?> cooldownSeconds = const Value.absent(),
                Value<DateTime?> nextAvailableAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RewardsCompanion.insert(
                id: id,
                title: title,
                cost: cost,
                cooldownSeconds: cooldownSeconds,
                nextAvailableAt: nextAvailableAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RewardsTable, Reward>(table),
                  $$RewardsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({ledgersRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (ledgersRefs) db.ledgers],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (ledgersRefs)
                    await $_getPrefetchedDataByColumns<Reward, $RewardsTable, Ledger, $LedgersTable>(
                      currentTable: table,
                      referencedTable: $$RewardsTableReferences._ledgersRefsTable(db),
                      managerFromTypedResult: (p0) => $$RewardsTableReferences(db, table, p0).ledgersRefs,
                      currentColumn: 'id',
                      referencedColumn: 'reward_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RewardsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RewardsTable,
      Reward,
      $$RewardsTableFilterComposer,
      $$RewardsTableOrderingComposer,
      $$RewardsTableAnnotationComposer,
      $$RewardsTableCreateCompanionBuilder,
      $$RewardsTableUpdateCompanionBuilder,
      (Reward, $$RewardsTableReferences),
      Reward,
      PrefetchHooks Function({bool ledgersRefs})
    >;
typedef $$LedgersTableCreateCompanionBuilder = LedgersCompanion Function({
  Value<String> id,
  Value<String?> taskId,
  Value<String?> rewardId,
  required EntryType entryType,
  required int baseAmount,
  required int finalAmount,
  required double appliedMultiplier,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$LedgersTableUpdateCompanionBuilder = LedgersCompanion Function({
  Value<String> id,
  Value<String?> taskId,
  Value<String?> rewardId,
  Value<EntryType> entryType,
  Value<int> baseAmount,
  Value<int> finalAmount,
  Value<double> appliedMultiplier,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$LedgersTableReferences extends BaseReferences<_$AppDatabase, $LedgersTable, Ledger> {
  $$LedgersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TasksTable _taskIdTable(_$AppDatabase db) => db.tasks.createAlias('ledgers__task_id__tasks__id');

  $$TasksTableProcessedTableManager? get taskId {
    final $_column = $_itemColumn<String>('task_id');
    if ($_column == null) return null;
    final manager = $$TasksTableTableManager(
      $_db,
      $_db.tasks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RewardsTable _rewardIdTable(_$AppDatabase db) => db.rewards.createAlias('ledgers__reward_id__rewards__id');

  $$RewardsTableProcessedTableManager? get rewardId {
    final $_column = $_itemColumn<String>('reward_id');
    if ($_column == null) return null;
    final manager = $$RewardsTableTableManager(
      $_db,
      $_db.rewards,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_rewardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LedgersTableFilterComposer extends Composer<_$AppDatabase, $LedgersTable> {
  $$LedgersTableFilterComposer({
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

  ColumnWithTypeConverterFilters<EntryType, EntryType, int> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get finalAmount => $composableBuilder(
    column: $table.finalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get appliedMultiplier => $composableBuilder(
    column: $table.appliedMultiplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TasksTableFilterComposer get taskId {
    final $$TasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableFilterComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RewardsTableFilterComposer get rewardId {
    final $$RewardsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.rewardId,
      referencedTable: $db.rewards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RewardsTableFilterComposer(
            $db: $db,
            $table: $db.rewards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LedgersTableOrderingComposer extends Composer<_$AppDatabase, $LedgersTable> {
  $$LedgersTableOrderingComposer({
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

  ColumnOrderings<int> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get finalAmount => $composableBuilder(
    column: $table.finalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get appliedMultiplier => $composableBuilder(
    column: $table.appliedMultiplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TasksTableOrderingComposer get taskId {
    final $$TasksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableOrderingComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RewardsTableOrderingComposer get rewardId {
    final $$RewardsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.rewardId,
      referencedTable: $db.rewards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RewardsTableOrderingComposer(
            $db: $db,
            $table: $db.rewards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LedgersTableAnnotationComposer extends Composer<_$AppDatabase, $LedgersTable> {
  $$LedgersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EntryType, int> get entryType => $composableBuilder(column: $table.entryType, builder: (column) => column);

  GeneratedColumn<int> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get finalAmount => $composableBuilder(
    column: $table.finalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get appliedMultiplier => $composableBuilder(
    column: $table.appliedMultiplier,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$TasksTableAnnotationComposer get taskId {
    final $$TasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableAnnotationComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RewardsTableAnnotationComposer get rewardId {
    final $$RewardsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.rewardId,
      referencedTable: $db.rewards,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RewardsTableAnnotationComposer(
            $db: $db,
            $table: $db.rewards,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LedgersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LedgersTable,
          Ledger,
          $$LedgersTableFilterComposer,
          $$LedgersTableOrderingComposer,
          $$LedgersTableAnnotationComposer,
          $$LedgersTableCreateCompanionBuilder,
          $$LedgersTableUpdateCompanionBuilder,
          (Ledger, $$LedgersTableReferences),
          Ledger,
          PrefetchHooks Function({bool taskId, bool rewardId})
        > {
  $$LedgersTableTableManager(_$AppDatabase db, $LedgersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$LedgersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$LedgersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$LedgersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> taskId = const Value.absent(),
                Value<String?> rewardId = const Value.absent(),
                Value<EntryType> entryType = const Value.absent(),
                Value<int> baseAmount = const Value.absent(),
                Value<int> finalAmount = const Value.absent(),
                Value<double> appliedMultiplier = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LedgersCompanion(
                id: id,
                taskId: taskId,
                rewardId: rewardId,
                entryType: entryType,
                baseAmount: baseAmount,
                finalAmount: finalAmount,
                appliedMultiplier: appliedMultiplier,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> taskId = const Value.absent(),
                Value<String?> rewardId = const Value.absent(),
                required EntryType entryType,
                required int baseAmount,
                required int finalAmount,
                required double appliedMultiplier,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LedgersCompanion.insert(
                id: id,
                taskId: taskId,
                rewardId: rewardId,
                entryType: entryType,
                baseAmount: baseAmount,
                finalAmount: finalAmount,
                appliedMultiplier: appliedMultiplier,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LedgersTable, Ledger>(table),
                  $$LedgersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({taskId = false, rewardId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <T extends TableManagerState<dynamic, dynamic, dynamic, dynamic, dynamic, dynamic, dynamic, dynamic, dynamic, dynamic, dynamic>>(state) {
                if (taskId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.taskId,
                    referencedTable: $$LedgersTableReferences._taskIdTable(
                      db,
                    ),
                    referencedColumn: $$LedgersTableReferences._taskIdTable(db).id,
                  ) as T;
                }
                if (rewardId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.rewardId,
                    referencedTable: $$LedgersTableReferences._rewardIdTable(db),
                    referencedColumn: $$LedgersTableReferences._rewardIdTable(db).id,
                  ) as T;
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

typedef $$LedgersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LedgersTable,
      Ledger,
      $$LedgersTableFilterComposer,
      $$LedgersTableOrderingComposer,
      $$LedgersTableAnnotationComposer,
      $$LedgersTableCreateCompanionBuilder,
      $$LedgersTableUpdateCompanionBuilder,
      (Ledger, $$LedgersTableReferences),
      Ledger,
      PrefetchHooks Function({bool taskId, bool rewardId})
    >;
typedef $$UsersTableCreateCompanionBuilder = UsersCompanion Function({
  Value<String> id,
  required int freezeCharges,
  Value<int> rowid,
});
typedef $$UsersTableUpdateCompanionBuilder = UsersCompanion Function({
  Value<String> id,
  Value<int> freezeCharges,
  Value<int> rowid,
});

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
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

  ColumnFilters<int> get freezeCharges => $composableBuilder(
    column: $table.freezeCharges,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsersTableOrderingComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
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

  ColumnOrderings<int> get freezeCharges => $composableBuilder(
    column: $table.freezeCharges,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get freezeCharges => $composableBuilder(
    column: $table.freezeCharges,
    builder: (column) => column,
  );
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          User,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
          User,
          PrefetchHooks Function()
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> freezeCharges = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                freezeCharges: freezeCharges,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required int freezeCharges,
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                freezeCharges: freezeCharges,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsersTable, User>(table),
                  BaseReferences<_$AppDatabase, $UsersTable, User>(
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

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      User,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (User, BaseReferences<_$AppDatabase, $UsersTable, User>),
      User,
      PrefetchHooks Function()
    >;
typedef $$CompletionsTableCreateCompanionBuilder = CompletionsCompanion Function({
  Value<String> id,
  required String taskId,
  required String logicalDate,
  Value<DateTime> completedAt,
  Value<int> rowid,
});
typedef $$CompletionsTableUpdateCompanionBuilder = CompletionsCompanion Function({
  Value<String> id,
  Value<String> taskId,
  Value<String> logicalDate,
  Value<DateTime> completedAt,
  Value<int> rowid,
});

final class $$CompletionsTableReferences extends BaseReferences<_$AppDatabase, $CompletionsTable, Completion> {
  $$CompletionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TasksTable _taskIdTable(_$AppDatabase db) => db.tasks.createAlias('completions__task_id__tasks__id');

  $$TasksTableProcessedTableManager get taskId {
    final $_column = $_itemColumn<String>('task_id')!;

    final manager = $$TasksTableTableManager(
      $_db,
      $_db.tasks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_taskIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CompletionsTableFilterComposer extends Composer<_$AppDatabase, $CompletionsTable> {
  $$CompletionsTableFilterComposer({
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

  ColumnFilters<String> get logicalDate => $composableBuilder(
    column: $table.logicalDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TasksTableFilterComposer get taskId {
    final $$TasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableFilterComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompletionsTableOrderingComposer extends Composer<_$AppDatabase, $CompletionsTable> {
  $$CompletionsTableOrderingComposer({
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

  ColumnOrderings<String> get logicalDate => $composableBuilder(
    column: $table.logicalDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TasksTableOrderingComposer get taskId {
    final $$TasksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableOrderingComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompletionsTableAnnotationComposer extends Composer<_$AppDatabase, $CompletionsTable> {
  $$CompletionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get logicalDate => $composableBuilder(
    column: $table.logicalDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  $$TasksTableAnnotationComposer get taskId {
    final $$TasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.taskId,
      referencedTable: $db.tasks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TasksTableAnnotationComposer(
            $db: $db,
            $table: $db.tasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompletionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompletionsTable,
          Completion,
          $$CompletionsTableFilterComposer,
          $$CompletionsTableOrderingComposer,
          $$CompletionsTableAnnotationComposer,
          $$CompletionsTableCreateCompanionBuilder,
          $$CompletionsTableUpdateCompanionBuilder,
          (Completion, $$CompletionsTableReferences),
          Completion,
          PrefetchHooks Function({bool taskId})
        > {
  $$CompletionsTableTableManager(_$AppDatabase db, $CompletionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$CompletionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$CompletionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$CompletionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> taskId = const Value.absent(),
                Value<String> logicalDate = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompletionsCompanion(
                id: id,
                taskId: taskId,
                logicalDate: logicalDate,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                required String taskId,
                required String logicalDate,
                Value<DateTime> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompletionsCompanion.insert(
                id: id,
                taskId: taskId,
                logicalDate: logicalDate,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CompletionsTable, Completion>(table),
                  $$CompletionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({taskId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <T extends TableManagerState<dynamic, dynamic, dynamic, dynamic, dynamic, dynamic, dynamic, dynamic, dynamic, dynamic, dynamic>>(state) {
                if (taskId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.taskId,
                    referencedTable: $$CompletionsTableReferences._taskIdTable(db),
                    referencedColumn: $$CompletionsTableReferences._taskIdTable(db).id,
                  ) as T;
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

typedef $$CompletionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompletionsTable,
      Completion,
      $$CompletionsTableFilterComposer,
      $$CompletionsTableOrderingComposer,
      $$CompletionsTableAnnotationComposer,
      $$CompletionsTableCreateCompanionBuilder,
      $$CompletionsTableUpdateCompanionBuilder,
      (Completion, $$CompletionsTableReferences),
      Completion,
      PrefetchHooks Function({bool taskId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$TasksTableTableManager get tasks => $$TasksTableTableManager(_db, _db.tasks);
  $$RewardsTableTableManager get rewards => $$RewardsTableTableManager(_db, _db.rewards);
  $$LedgersTableTableManager get ledgers => $$LedgersTableTableManager(_db, _db.ledgers);
  $$UsersTableTableManager get users => $$UsersTableTableManager(_db, _db.users);
  $$CompletionsTableTableManager get completions => $$CompletionsTableTableManager(_db, _db.completions);
}
