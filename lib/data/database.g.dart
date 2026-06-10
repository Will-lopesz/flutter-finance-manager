// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SettingsTableTable extends SettingsTable
    with TableInfo<$SettingsTableTable, SettingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paydayMeta = const VerificationMeta('payday');
  @override
  late final GeneratedColumn<int> payday = GeneratedColumn<int>(
    'payday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _reminderDaysBeforeMeta =
      const VerificationMeta('reminderDaysBefore');
  @override
  late final GeneratedColumn<int> reminderDaysBefore = GeneratedColumn<int>(
    'reminder_days_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _defaultIncomeCentsMeta =
      const VerificationMeta('defaultIncomeCents');
  @override
  late final GeneratedColumn<int> defaultIncomeCents = GeneratedColumn<int>(
    'default_income_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _onboardingDoneMeta = const VerificationMeta(
    'onboardingDone',
  );
  @override
  late final GeneratedColumn<bool> onboardingDone = GeneratedColumn<bool>(
    'onboarding_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _savingsTargetPctMeta = const VerificationMeta(
    'savingsTargetPct',
  );
  @override
  late final GeneratedColumn<double> savingsTargetPct = GeneratedColumn<double>(
    'savings_target_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.20),
  );
  static const VerificationMeta _fixedCapPctMeta = const VerificationMeta(
    'fixedCapPct',
  );
  @override
  late final GeneratedColumn<double> fixedCapPct = GeneratedColumn<double>(
    'fixed_cap_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.50),
  );
  static const VerificationMeta _dailyTargetPctMeta = const VerificationMeta(
    'dailyTargetPct',
  );
  @override
  late final GeneratedColumn<double> dailyTargetPct = GeneratedColumn<double>(
    'daily_target_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.30),
  );
  static const VerificationMeta _milestoneMultipleMeta = const VerificationMeta(
    'milestoneMultiple',
  );
  @override
  late final GeneratedColumn<int> milestoneMultiple = GeneratedColumn<int>(
    'milestone_multiple',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(6),
  );
  static const VerificationMeta _goalMultipleMeta = const VerificationMeta(
    'goalMultiple',
  );
  @override
  late final GeneratedColumn<int> goalMultiple = GeneratedColumn<int>(
    'goal_multiple',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(93),
  );
  static const VerificationMeta _investedBaseCentsMeta = const VerificationMeta(
    'investedBaseCents',
  );
  @override
  late final GeneratedColumn<int> investedBaseCents = GeneratedColumn<int>(
    'invested_base_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _investedAnchorYearMeta =
      const VerificationMeta('investedAnchorYear');
  @override
  late final GeneratedColumn<int> investedAnchorYear = GeneratedColumn<int>(
    'invested_anchor_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _investedAnchorMonthMeta =
      const VerificationMeta('investedAnchorMonth');
  @override
  late final GeneratedColumn<int> investedAnchorMonth = GeneratedColumn<int>(
    'invested_anchor_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    payday,
    reminderDaysBefore,
    defaultIncomeCents,
    onboardingDone,
    savingsTargetPct,
    fixedCapPct,
    dailyTargetPct,
    milestoneMultiple,
    goalMultiple,
    investedBaseCents,
    investedAnchorYear,
    investedAnchorMonth,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('payday')) {
      context.handle(
        _paydayMeta,
        payday.isAcceptableOrUnknown(data['payday']!, _paydayMeta),
      );
    }
    if (data.containsKey('reminder_days_before')) {
      context.handle(
        _reminderDaysBeforeMeta,
        reminderDaysBefore.isAcceptableOrUnknown(
          data['reminder_days_before']!,
          _reminderDaysBeforeMeta,
        ),
      );
    }
    if (data.containsKey('default_income_cents')) {
      context.handle(
        _defaultIncomeCentsMeta,
        defaultIncomeCents.isAcceptableOrUnknown(
          data['default_income_cents']!,
          _defaultIncomeCentsMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_done')) {
      context.handle(
        _onboardingDoneMeta,
        onboardingDone.isAcceptableOrUnknown(
          data['onboarding_done']!,
          _onboardingDoneMeta,
        ),
      );
    }
    if (data.containsKey('savings_target_pct')) {
      context.handle(
        _savingsTargetPctMeta,
        savingsTargetPct.isAcceptableOrUnknown(
          data['savings_target_pct']!,
          _savingsTargetPctMeta,
        ),
      );
    }
    if (data.containsKey('fixed_cap_pct')) {
      context.handle(
        _fixedCapPctMeta,
        fixedCapPct.isAcceptableOrUnknown(
          data['fixed_cap_pct']!,
          _fixedCapPctMeta,
        ),
      );
    }
    if (data.containsKey('daily_target_pct')) {
      context.handle(
        _dailyTargetPctMeta,
        dailyTargetPct.isAcceptableOrUnknown(
          data['daily_target_pct']!,
          _dailyTargetPctMeta,
        ),
      );
    }
    if (data.containsKey('milestone_multiple')) {
      context.handle(
        _milestoneMultipleMeta,
        milestoneMultiple.isAcceptableOrUnknown(
          data['milestone_multiple']!,
          _milestoneMultipleMeta,
        ),
      );
    }
    if (data.containsKey('goal_multiple')) {
      context.handle(
        _goalMultipleMeta,
        goalMultiple.isAcceptableOrUnknown(
          data['goal_multiple']!,
          _goalMultipleMeta,
        ),
      );
    }
    if (data.containsKey('invested_base_cents')) {
      context.handle(
        _investedBaseCentsMeta,
        investedBaseCents.isAcceptableOrUnknown(
          data['invested_base_cents']!,
          _investedBaseCentsMeta,
        ),
      );
    }
    if (data.containsKey('invested_anchor_year')) {
      context.handle(
        _investedAnchorYearMeta,
        investedAnchorYear.isAcceptableOrUnknown(
          data['invested_anchor_year']!,
          _investedAnchorYearMeta,
        ),
      );
    }
    if (data.containsKey('invested_anchor_month')) {
      context.handle(
        _investedAnchorMonthMeta,
        investedAnchorMonth.isAcceptableOrUnknown(
          data['invested_anchor_month']!,
          _investedAnchorMonthMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      payday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payday'],
      )!,
      reminderDaysBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_days_before'],
      )!,
      defaultIncomeCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_income_cents'],
      )!,
      onboardingDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_done'],
      )!,
      savingsTargetPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}savings_target_pct'],
      )!,
      fixedCapPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fixed_cap_pct'],
      )!,
      dailyTargetPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daily_target_pct'],
      )!,
      milestoneMultiple: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}milestone_multiple'],
      )!,
      goalMultiple: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_multiple'],
      )!,
      investedBaseCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}invested_base_cents'],
      )!,
      investedAnchorYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}invested_anchor_year'],
      ),
      investedAnchorMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}invested_anchor_month'],
      ),
    );
  }

  @override
  $SettingsTableTable createAlias(String alias) {
    return $SettingsTableTable(attachedDatabase, alias);
  }
}

class SettingsTableData extends DataClass
    implements Insertable<SettingsTableData> {
  final int id;
  final int payday;
  final int reminderDaysBefore;

  /// Renda mensal default (centavos). Override por ciclo em IncomeOverrides.
  final int defaultIncomeCents;

  /// Onboarding concluído (não repetir o fluxo guiado).
  final bool onboardingDone;

  /// Fração do salário que é meta de poupança mensal (default 20%).
  final double savingsTargetPct;

  /// Fração do salário que é teto de gastos fixos/recorrentes (default 50%).
  final double fixedCapPct;

  /// Fração do salário que é orçamento de gastos do dia-a-dia (default 30%).
  final double dailyTargetPct;

  /// Múltiplo do salário do marco intermediário do pote (default 6×).
  final int milestoneMultiple;

  /// Múltiplo do salário do objetivo final do pote (default 93×).
  final int goalMultiple;

  /// Saldo já guardado quando o usuário começou a acompanhar (centavos).
  final int investedBaseCents;

  /// Ciclo-âncora a partir do qual os aportes somam em cima do base (evita
  /// double-count do que já está dentro de [investedBaseCents]). Null = conta
  /// só a partir do ciclo atual.
  final int? investedAnchorYear;
  final int? investedAnchorMonth;
  const SettingsTableData({
    required this.id,
    required this.payday,
    required this.reminderDaysBefore,
    required this.defaultIncomeCents,
    required this.onboardingDone,
    required this.savingsTargetPct,
    required this.fixedCapPct,
    required this.dailyTargetPct,
    required this.milestoneMultiple,
    required this.goalMultiple,
    required this.investedBaseCents,
    this.investedAnchorYear,
    this.investedAnchorMonth,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['payday'] = Variable<int>(payday);
    map['reminder_days_before'] = Variable<int>(reminderDaysBefore);
    map['default_income_cents'] = Variable<int>(defaultIncomeCents);
    map['onboarding_done'] = Variable<bool>(onboardingDone);
    map['savings_target_pct'] = Variable<double>(savingsTargetPct);
    map['fixed_cap_pct'] = Variable<double>(fixedCapPct);
    map['daily_target_pct'] = Variable<double>(dailyTargetPct);
    map['milestone_multiple'] = Variable<int>(milestoneMultiple);
    map['goal_multiple'] = Variable<int>(goalMultiple);
    map['invested_base_cents'] = Variable<int>(investedBaseCents);
    if (!nullToAbsent || investedAnchorYear != null) {
      map['invested_anchor_year'] = Variable<int>(investedAnchorYear);
    }
    if (!nullToAbsent || investedAnchorMonth != null) {
      map['invested_anchor_month'] = Variable<int>(investedAnchorMonth);
    }
    return map;
  }

  SettingsTableCompanion toCompanion(bool nullToAbsent) {
    return SettingsTableCompanion(
      id: Value(id),
      payday: Value(payday),
      reminderDaysBefore: Value(reminderDaysBefore),
      defaultIncomeCents: Value(defaultIncomeCents),
      onboardingDone: Value(onboardingDone),
      savingsTargetPct: Value(savingsTargetPct),
      fixedCapPct: Value(fixedCapPct),
      dailyTargetPct: Value(dailyTargetPct),
      milestoneMultiple: Value(milestoneMultiple),
      goalMultiple: Value(goalMultiple),
      investedBaseCents: Value(investedBaseCents),
      investedAnchorYear: investedAnchorYear == null && nullToAbsent
          ? const Value.absent()
          : Value(investedAnchorYear),
      investedAnchorMonth: investedAnchorMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(investedAnchorMonth),
    );
  }

  factory SettingsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingsTableData(
      id: serializer.fromJson<int>(json['id']),
      payday: serializer.fromJson<int>(json['payday']),
      reminderDaysBefore: serializer.fromJson<int>(json['reminderDaysBefore']),
      defaultIncomeCents: serializer.fromJson<int>(json['defaultIncomeCents']),
      onboardingDone: serializer.fromJson<bool>(json['onboardingDone']),
      savingsTargetPct: serializer.fromJson<double>(json['savingsTargetPct']),
      fixedCapPct: serializer.fromJson<double>(json['fixedCapPct']),
      dailyTargetPct: serializer.fromJson<double>(json['dailyTargetPct']),
      milestoneMultiple: serializer.fromJson<int>(json['milestoneMultiple']),
      goalMultiple: serializer.fromJson<int>(json['goalMultiple']),
      investedBaseCents: serializer.fromJson<int>(json['investedBaseCents']),
      investedAnchorYear: serializer.fromJson<int?>(json['investedAnchorYear']),
      investedAnchorMonth: serializer.fromJson<int?>(
        json['investedAnchorMonth'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'payday': serializer.toJson<int>(payday),
      'reminderDaysBefore': serializer.toJson<int>(reminderDaysBefore),
      'defaultIncomeCents': serializer.toJson<int>(defaultIncomeCents),
      'onboardingDone': serializer.toJson<bool>(onboardingDone),
      'savingsTargetPct': serializer.toJson<double>(savingsTargetPct),
      'fixedCapPct': serializer.toJson<double>(fixedCapPct),
      'dailyTargetPct': serializer.toJson<double>(dailyTargetPct),
      'milestoneMultiple': serializer.toJson<int>(milestoneMultiple),
      'goalMultiple': serializer.toJson<int>(goalMultiple),
      'investedBaseCents': serializer.toJson<int>(investedBaseCents),
      'investedAnchorYear': serializer.toJson<int?>(investedAnchorYear),
      'investedAnchorMonth': serializer.toJson<int?>(investedAnchorMonth),
    };
  }

  SettingsTableData copyWith({
    int? id,
    int? payday,
    int? reminderDaysBefore,
    int? defaultIncomeCents,
    bool? onboardingDone,
    double? savingsTargetPct,
    double? fixedCapPct,
    double? dailyTargetPct,
    int? milestoneMultiple,
    int? goalMultiple,
    int? investedBaseCents,
    Value<int?> investedAnchorYear = const Value.absent(),
    Value<int?> investedAnchorMonth = const Value.absent(),
  }) => SettingsTableData(
    id: id ?? this.id,
    payday: payday ?? this.payday,
    reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
    defaultIncomeCents: defaultIncomeCents ?? this.defaultIncomeCents,
    onboardingDone: onboardingDone ?? this.onboardingDone,
    savingsTargetPct: savingsTargetPct ?? this.savingsTargetPct,
    fixedCapPct: fixedCapPct ?? this.fixedCapPct,
    dailyTargetPct: dailyTargetPct ?? this.dailyTargetPct,
    milestoneMultiple: milestoneMultiple ?? this.milestoneMultiple,
    goalMultiple: goalMultiple ?? this.goalMultiple,
    investedBaseCents: investedBaseCents ?? this.investedBaseCents,
    investedAnchorYear: investedAnchorYear.present
        ? investedAnchorYear.value
        : this.investedAnchorYear,
    investedAnchorMonth: investedAnchorMonth.present
        ? investedAnchorMonth.value
        : this.investedAnchorMonth,
  );
  SettingsTableData copyWithCompanion(SettingsTableCompanion data) {
    return SettingsTableData(
      id: data.id.present ? data.id.value : this.id,
      payday: data.payday.present ? data.payday.value : this.payday,
      reminderDaysBefore: data.reminderDaysBefore.present
          ? data.reminderDaysBefore.value
          : this.reminderDaysBefore,
      defaultIncomeCents: data.defaultIncomeCents.present
          ? data.defaultIncomeCents.value
          : this.defaultIncomeCents,
      onboardingDone: data.onboardingDone.present
          ? data.onboardingDone.value
          : this.onboardingDone,
      savingsTargetPct: data.savingsTargetPct.present
          ? data.savingsTargetPct.value
          : this.savingsTargetPct,
      fixedCapPct: data.fixedCapPct.present
          ? data.fixedCapPct.value
          : this.fixedCapPct,
      dailyTargetPct: data.dailyTargetPct.present
          ? data.dailyTargetPct.value
          : this.dailyTargetPct,
      milestoneMultiple: data.milestoneMultiple.present
          ? data.milestoneMultiple.value
          : this.milestoneMultiple,
      goalMultiple: data.goalMultiple.present
          ? data.goalMultiple.value
          : this.goalMultiple,
      investedBaseCents: data.investedBaseCents.present
          ? data.investedBaseCents.value
          : this.investedBaseCents,
      investedAnchorYear: data.investedAnchorYear.present
          ? data.investedAnchorYear.value
          : this.investedAnchorYear,
      investedAnchorMonth: data.investedAnchorMonth.present
          ? data.investedAnchorMonth.value
          : this.investedAnchorMonth,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingsTableData(')
          ..write('id: $id, ')
          ..write('payday: $payday, ')
          ..write('reminderDaysBefore: $reminderDaysBefore, ')
          ..write('defaultIncomeCents: $defaultIncomeCents, ')
          ..write('onboardingDone: $onboardingDone, ')
          ..write('savingsTargetPct: $savingsTargetPct, ')
          ..write('fixedCapPct: $fixedCapPct, ')
          ..write('dailyTargetPct: $dailyTargetPct, ')
          ..write('milestoneMultiple: $milestoneMultiple, ')
          ..write('goalMultiple: $goalMultiple, ')
          ..write('investedBaseCents: $investedBaseCents, ')
          ..write('investedAnchorYear: $investedAnchorYear, ')
          ..write('investedAnchorMonth: $investedAnchorMonth')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    payday,
    reminderDaysBefore,
    defaultIncomeCents,
    onboardingDone,
    savingsTargetPct,
    fixedCapPct,
    dailyTargetPct,
    milestoneMultiple,
    goalMultiple,
    investedBaseCents,
    investedAnchorYear,
    investedAnchorMonth,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingsTableData &&
          other.id == this.id &&
          other.payday == this.payday &&
          other.reminderDaysBefore == this.reminderDaysBefore &&
          other.defaultIncomeCents == this.defaultIncomeCents &&
          other.onboardingDone == this.onboardingDone &&
          other.savingsTargetPct == this.savingsTargetPct &&
          other.fixedCapPct == this.fixedCapPct &&
          other.dailyTargetPct == this.dailyTargetPct &&
          other.milestoneMultiple == this.milestoneMultiple &&
          other.goalMultiple == this.goalMultiple &&
          other.investedBaseCents == this.investedBaseCents &&
          other.investedAnchorYear == this.investedAnchorYear &&
          other.investedAnchorMonth == this.investedAnchorMonth);
}

class SettingsTableCompanion extends UpdateCompanion<SettingsTableData> {
  final Value<int> id;
  final Value<int> payday;
  final Value<int> reminderDaysBefore;
  final Value<int> defaultIncomeCents;
  final Value<bool> onboardingDone;
  final Value<double> savingsTargetPct;
  final Value<double> fixedCapPct;
  final Value<double> dailyTargetPct;
  final Value<int> milestoneMultiple;
  final Value<int> goalMultiple;
  final Value<int> investedBaseCents;
  final Value<int?> investedAnchorYear;
  final Value<int?> investedAnchorMonth;
  const SettingsTableCompanion({
    this.id = const Value.absent(),
    this.payday = const Value.absent(),
    this.reminderDaysBefore = const Value.absent(),
    this.defaultIncomeCents = const Value.absent(),
    this.onboardingDone = const Value.absent(),
    this.savingsTargetPct = const Value.absent(),
    this.fixedCapPct = const Value.absent(),
    this.dailyTargetPct = const Value.absent(),
    this.milestoneMultiple = const Value.absent(),
    this.goalMultiple = const Value.absent(),
    this.investedBaseCents = const Value.absent(),
    this.investedAnchorYear = const Value.absent(),
    this.investedAnchorMonth = const Value.absent(),
  });
  SettingsTableCompanion.insert({
    this.id = const Value.absent(),
    this.payday = const Value.absent(),
    this.reminderDaysBefore = const Value.absent(),
    this.defaultIncomeCents = const Value.absent(),
    this.onboardingDone = const Value.absent(),
    this.savingsTargetPct = const Value.absent(),
    this.fixedCapPct = const Value.absent(),
    this.dailyTargetPct = const Value.absent(),
    this.milestoneMultiple = const Value.absent(),
    this.goalMultiple = const Value.absent(),
    this.investedBaseCents = const Value.absent(),
    this.investedAnchorYear = const Value.absent(),
    this.investedAnchorMonth = const Value.absent(),
  });
  static Insertable<SettingsTableData> custom({
    Expression<int>? id,
    Expression<int>? payday,
    Expression<int>? reminderDaysBefore,
    Expression<int>? defaultIncomeCents,
    Expression<bool>? onboardingDone,
    Expression<double>? savingsTargetPct,
    Expression<double>? fixedCapPct,
    Expression<double>? dailyTargetPct,
    Expression<int>? milestoneMultiple,
    Expression<int>? goalMultiple,
    Expression<int>? investedBaseCents,
    Expression<int>? investedAnchorYear,
    Expression<int>? investedAnchorMonth,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payday != null) 'payday': payday,
      if (reminderDaysBefore != null)
        'reminder_days_before': reminderDaysBefore,
      if (defaultIncomeCents != null)
        'default_income_cents': defaultIncomeCents,
      if (onboardingDone != null) 'onboarding_done': onboardingDone,
      if (savingsTargetPct != null) 'savings_target_pct': savingsTargetPct,
      if (fixedCapPct != null) 'fixed_cap_pct': fixedCapPct,
      if (dailyTargetPct != null) 'daily_target_pct': dailyTargetPct,
      if (milestoneMultiple != null) 'milestone_multiple': milestoneMultiple,
      if (goalMultiple != null) 'goal_multiple': goalMultiple,
      if (investedBaseCents != null) 'invested_base_cents': investedBaseCents,
      if (investedAnchorYear != null)
        'invested_anchor_year': investedAnchorYear,
      if (investedAnchorMonth != null)
        'invested_anchor_month': investedAnchorMonth,
    });
  }

  SettingsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? payday,
    Value<int>? reminderDaysBefore,
    Value<int>? defaultIncomeCents,
    Value<bool>? onboardingDone,
    Value<double>? savingsTargetPct,
    Value<double>? fixedCapPct,
    Value<double>? dailyTargetPct,
    Value<int>? milestoneMultiple,
    Value<int>? goalMultiple,
    Value<int>? investedBaseCents,
    Value<int?>? investedAnchorYear,
    Value<int?>? investedAnchorMonth,
  }) {
    return SettingsTableCompanion(
      id: id ?? this.id,
      payday: payday ?? this.payday,
      reminderDaysBefore: reminderDaysBefore ?? this.reminderDaysBefore,
      defaultIncomeCents: defaultIncomeCents ?? this.defaultIncomeCents,
      onboardingDone: onboardingDone ?? this.onboardingDone,
      savingsTargetPct: savingsTargetPct ?? this.savingsTargetPct,
      fixedCapPct: fixedCapPct ?? this.fixedCapPct,
      dailyTargetPct: dailyTargetPct ?? this.dailyTargetPct,
      milestoneMultiple: milestoneMultiple ?? this.milestoneMultiple,
      goalMultiple: goalMultiple ?? this.goalMultiple,
      investedBaseCents: investedBaseCents ?? this.investedBaseCents,
      investedAnchorYear: investedAnchorYear ?? this.investedAnchorYear,
      investedAnchorMonth: investedAnchorMonth ?? this.investedAnchorMonth,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (payday.present) {
      map['payday'] = Variable<int>(payday.value);
    }
    if (reminderDaysBefore.present) {
      map['reminder_days_before'] = Variable<int>(reminderDaysBefore.value);
    }
    if (defaultIncomeCents.present) {
      map['default_income_cents'] = Variable<int>(defaultIncomeCents.value);
    }
    if (onboardingDone.present) {
      map['onboarding_done'] = Variable<bool>(onboardingDone.value);
    }
    if (savingsTargetPct.present) {
      map['savings_target_pct'] = Variable<double>(savingsTargetPct.value);
    }
    if (fixedCapPct.present) {
      map['fixed_cap_pct'] = Variable<double>(fixedCapPct.value);
    }
    if (dailyTargetPct.present) {
      map['daily_target_pct'] = Variable<double>(dailyTargetPct.value);
    }
    if (milestoneMultiple.present) {
      map['milestone_multiple'] = Variable<int>(milestoneMultiple.value);
    }
    if (goalMultiple.present) {
      map['goal_multiple'] = Variable<int>(goalMultiple.value);
    }
    if (investedBaseCents.present) {
      map['invested_base_cents'] = Variable<int>(investedBaseCents.value);
    }
    if (investedAnchorYear.present) {
      map['invested_anchor_year'] = Variable<int>(investedAnchorYear.value);
    }
    if (investedAnchorMonth.present) {
      map['invested_anchor_month'] = Variable<int>(investedAnchorMonth.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('payday: $payday, ')
          ..write('reminderDaysBefore: $reminderDaysBefore, ')
          ..write('defaultIncomeCents: $defaultIncomeCents, ')
          ..write('onboardingDone: $onboardingDone, ')
          ..write('savingsTargetPct: $savingsTargetPct, ')
          ..write('fixedCapPct: $fixedCapPct, ')
          ..write('dailyTargetPct: $dailyTargetPct, ')
          ..write('milestoneMultiple: $milestoneMultiple, ')
          ..write('goalMultiple: $goalMultiple, ')
          ..write('investedBaseCents: $investedBaseCents, ')
          ..write('investedAnchorYear: $investedAnchorYear, ')
          ..write('investedAnchorMonth: $investedAnchorMonth')
          ..write(')'))
        .toString();
  }
}

class $CreditCardsTableTable extends CreditCardsTable
    with TableInfo<$CreditCardsTableTable, CreditCardsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CreditCardsTableTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _closingDayMeta = const VerificationMeta(
    'closingDay',
  );
  @override
  late final GeneratedColumn<int> closingDay = GeneratedColumn<int>(
    'closing_day',
    aliasedName,
    false,
    check: () => ComparableExpr(closingDay).isBetweenValues(1, 31),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDayMeta = const VerificationMeta('dueDay');
  @override
  late final GeneratedColumn<int> dueDay = GeneratedColumn<int>(
    'due_day',
    aliasedName,
    false,
    check: () => ComparableExpr(dueDay).isBetweenValues(1, 31),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, closingDay, dueDay];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'credit_cards_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CreditCardsTableData> instance, {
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
    if (data.containsKey('closing_day')) {
      context.handle(
        _closingDayMeta,
        closingDay.isAcceptableOrUnknown(data['closing_day']!, _closingDayMeta),
      );
    } else if (isInserting) {
      context.missing(_closingDayMeta);
    }
    if (data.containsKey('due_day')) {
      context.handle(
        _dueDayMeta,
        dueDay.isAcceptableOrUnknown(data['due_day']!, _dueDayMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDayMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CreditCardsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CreditCardsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      closingDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}closing_day'],
      )!,
      dueDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_day'],
      )!,
    );
  }

  @override
  $CreditCardsTableTable createAlias(String alias) {
    return $CreditCardsTableTable(attachedDatabase, alias);
  }
}

class CreditCardsTableData extends DataClass
    implements Insertable<CreditCardsTableData> {
  final int id;
  final String name;
  final int closingDay;
  final int dueDay;
  const CreditCardsTableData({
    required this.id,
    required this.name,
    required this.closingDay,
    required this.dueDay,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['closing_day'] = Variable<int>(closingDay);
    map['due_day'] = Variable<int>(dueDay);
    return map;
  }

  CreditCardsTableCompanion toCompanion(bool nullToAbsent) {
    return CreditCardsTableCompanion(
      id: Value(id),
      name: Value(name),
      closingDay: Value(closingDay),
      dueDay: Value(dueDay),
    );
  }

  factory CreditCardsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CreditCardsTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      closingDay: serializer.fromJson<int>(json['closingDay']),
      dueDay: serializer.fromJson<int>(json['dueDay']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'closingDay': serializer.toJson<int>(closingDay),
      'dueDay': serializer.toJson<int>(dueDay),
    };
  }

  CreditCardsTableData copyWith({
    int? id,
    String? name,
    int? closingDay,
    int? dueDay,
  }) => CreditCardsTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    closingDay: closingDay ?? this.closingDay,
    dueDay: dueDay ?? this.dueDay,
  );
  CreditCardsTableData copyWithCompanion(CreditCardsTableCompanion data) {
    return CreditCardsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      closingDay: data.closingDay.present
          ? data.closingDay.value
          : this.closingDay,
      dueDay: data.dueDay.present ? data.dueDay.value : this.dueDay,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CreditCardsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('closingDay: $closingDay, ')
          ..write('dueDay: $dueDay')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, closingDay, dueDay);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreditCardsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.closingDay == this.closingDay &&
          other.dueDay == this.dueDay);
}

class CreditCardsTableCompanion extends UpdateCompanion<CreditCardsTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> closingDay;
  final Value<int> dueDay;
  const CreditCardsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.closingDay = const Value.absent(),
    this.dueDay = const Value.absent(),
  });
  CreditCardsTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int closingDay,
    required int dueDay,
  }) : name = Value(name),
       closingDay = Value(closingDay),
       dueDay = Value(dueDay);
  static Insertable<CreditCardsTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? closingDay,
    Expression<int>? dueDay,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (closingDay != null) 'closing_day': closingDay,
      if (dueDay != null) 'due_day': dueDay,
    });
  }

  CreditCardsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? closingDay,
    Value<int>? dueDay,
  }) {
    return CreditCardsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      closingDay: closingDay ?? this.closingDay,
      dueDay: dueDay ?? this.dueDay,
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
    if (closingDay.present) {
      map['closing_day'] = Variable<int>(closingDay.value);
    }
    if (dueDay.present) {
      map['due_day'] = Variable<int>(dueDay.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CreditCardsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('closingDay: $closingDay, ')
          ..write('dueDay: $dueDay')
          ..write(')'))
        .toString();
  }
}

class $AccountsTableTable extends AccountsTable
    with TableInfo<$AccountsTableTable, AccountsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AccountsTableTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accounts_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AccountsTableData> instance, {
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AccountsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AccountsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $AccountsTableTable createAlias(String alias) {
    return $AccountsTableTable(attachedDatabase, alias);
  }
}

class AccountsTableData extends DataClass
    implements Insertable<AccountsTableData> {
  final int id;
  final String name;
  const AccountsTableData({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  AccountsTableCompanion toCompanion(bool nullToAbsent) {
    return AccountsTableCompanion(id: Value(id), name: Value(name));
  }

  factory AccountsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AccountsTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  AccountsTableData copyWith({int? id, String? name}) =>
      AccountsTableData(id: id ?? this.id, name: name ?? this.name);
  AccountsTableData copyWithCompanion(AccountsTableCompanion data) {
    return AccountsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AccountsTableData(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AccountsTableData &&
          other.id == this.id &&
          other.name == this.name);
}

class AccountsTableCompanion extends UpdateCompanion<AccountsTableData> {
  final Value<int> id;
  final Value<String> name;
  const AccountsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  AccountsTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<AccountsTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  AccountsTableCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return AccountsTableCompanion(id: id ?? this.id, name: name ?? this.name);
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AccountsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTableTable extends CategoriesTable
    with TableInfo<$CategoriesTableTable, CategoriesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTableTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoriesTableData> instance, {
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoriesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoriesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
    );
  }

  @override
  $CategoriesTableTable createAlias(String alias) {
    return $CategoriesTableTable(attachedDatabase, alias);
  }
}

class CategoriesTableData extends DataClass
    implements Insertable<CategoriesTableData> {
  final int id;
  final String name;
  const CategoriesTableData({required this.id, required this.name});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    return map;
  }

  CategoriesTableCompanion toCompanion(bool nullToAbsent) {
    return CategoriesTableCompanion(id: Value(id), name: Value(name));
  }

  factory CategoriesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoriesTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
    };
  }

  CategoriesTableData copyWith({int? id, String? name}) =>
      CategoriesTableData(id: id ?? this.id, name: name ?? this.name);
  CategoriesTableData copyWithCompanion(CategoriesTableCompanion data) {
    return CategoriesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesTableData(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoriesTableData &&
          other.id == this.id &&
          other.name == this.name);
}

class CategoriesTableCompanion extends UpdateCompanion<CategoriesTableData> {
  final Value<int> id;
  final Value<String> name;
  const CategoriesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
  });
  CategoriesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
  }) : name = Value(name);
  static Insertable<CategoriesTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
    });
  }

  CategoriesTableCompanion copyWith({Value<int>? id, Value<String>? name}) {
    return CategoriesTableCompanion(id: id ?? this.id, name: name ?? this.name);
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name')
          ..write(')'))
        .toString();
  }
}

class $PersonsTableTable extends PersonsTable
    with TableInfo<$PersonsTableTable, PersonsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonsTableTable(this.attachedDatabase, [this._alias]);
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
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 50,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSelfMeta = const VerificationMeta('isSelf');
  @override
  late final GeneratedColumn<bool> isSelf = GeneratedColumn<bool>(
    'is_self',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_self" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, isSelf];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'persons_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PersonsTableData> instance, {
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
    if (data.containsKey('is_self')) {
      context.handle(
        _isSelfMeta,
        isSelf.isAcceptableOrUnknown(data['is_self']!, _isSelfMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PersonsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isSelf: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_self'],
      )!,
    );
  }

  @override
  $PersonsTableTable createAlias(String alias) {
    return $PersonsTableTable(attachedDatabase, alias);
  }
}

class PersonsTableData extends DataClass
    implements Insertable<PersonsTableData> {
  final int id;
  final String name;
  final bool isSelf;
  const PersonsTableData({
    required this.id,
    required this.name,
    required this.isSelf,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['is_self'] = Variable<bool>(isSelf);
    return map;
  }

  PersonsTableCompanion toCompanion(bool nullToAbsent) {
    return PersonsTableCompanion(
      id: Value(id),
      name: Value(name),
      isSelf: Value(isSelf),
    );
  }

  factory PersonsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonsTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isSelf: serializer.fromJson<bool>(json['isSelf']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'isSelf': serializer.toJson<bool>(isSelf),
    };
  }

  PersonsTableData copyWith({int? id, String? name, bool? isSelf}) =>
      PersonsTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        isSelf: isSelf ?? this.isSelf,
      );
  PersonsTableData copyWithCompanion(PersonsTableCompanion data) {
    return PersonsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isSelf: data.isSelf.present ? data.isSelf.value : this.isSelf,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isSelf: $isSelf')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, isSelf);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.isSelf == this.isSelf);
}

class PersonsTableCompanion extends UpdateCompanion<PersonsTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> isSelf;
  const PersonsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isSelf = const Value.absent(),
  });
  PersonsTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.isSelf = const Value.absent(),
  }) : name = Value(name);
  static Insertable<PersonsTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? isSelf,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isSelf != null) 'is_self': isSelf,
    });
  }

  PersonsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<bool>? isSelf,
  }) {
    return PersonsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isSelf: isSelf ?? this.isSelf,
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
    if (isSelf.present) {
      map['is_self'] = Variable<bool>(isSelf.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isSelf: $isSelf')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTableTable extends TransactionsTable
    with TableInfo<$TransactionsTableTable, TransactionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<int> sourceType = GeneratedColumn<int>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories_table (id)',
    ),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<int> personId = GeneratedColumn<int>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES persons_table (id)',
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
  static const VerificationMeta _installmentCountMeta = const VerificationMeta(
    'installmentCount',
  );
  @override
  late final GeneratedColumn<int> installmentCount = GeneratedColumn<int>(
    'installment_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _isSavingsMeta = const VerificationMeta(
    'isSavings',
  );
  @override
  late final GeneratedColumn<bool> isSavings = GeneratedColumn<bool>(
    'is_savings',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_savings" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _savingsCountsToGoalMeta =
      const VerificationMeta('savingsCountsToGoal');
  @override
  late final GeneratedColumn<bool> savingsCountsToGoal = GeneratedColumn<bool>(
    'savings_counts_to_goal',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("savings_counts_to_goal" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    amountCents,
    sourceType,
    sourceId,
    categoryId,
    description,
    personId,
    date,
    installmentCount,
    isSavings,
    savingsCountsToGoal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<TransactionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('installment_count')) {
      context.handle(
        _installmentCountMeta,
        installmentCount.isAcceptableOrUnknown(
          data['installment_count']!,
          _installmentCountMeta,
        ),
      );
    }
    if (data.containsKey('is_savings')) {
      context.handle(
        _isSavingsMeta,
        isSavings.isAcceptableOrUnknown(data['is_savings']!, _isSavingsMeta),
      );
    }
    if (data.containsKey('savings_counts_to_goal')) {
      context.handle(
        _savingsCountsToGoalMeta,
        savingsCountsToGoal.isAcceptableOrUnknown(
          data['savings_counts_to_goal']!,
          _savingsCountsToGoalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TransactionsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TransactionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_type'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}person_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      installmentCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}installment_count'],
      )!,
      isSavings: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_savings'],
      )!,
      savingsCountsToGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}savings_counts_to_goal'],
      )!,
    );
  }

  @override
  $TransactionsTableTable createAlias(String alias) {
    return $TransactionsTableTable(attachedDatabase, alias);
  }
}

class TransactionsTableData extends DataClass
    implements Insertable<TransactionsTableData> {
  final int id;
  final int amountCents;
  final int sourceType;
  final int sourceId;
  final int categoryId;
  final String description;
  final int personId;
  final DateTime date;
  final int installmentCount;
  final bool isSavings;

  /// Só relevante quando isSavings: aporte soma no pote das metas (default
  /// true). Migração marca lançamentos existentes como contando.
  final bool savingsCountsToGoal;
  const TransactionsTableData({
    required this.id,
    required this.amountCents,
    required this.sourceType,
    required this.sourceId,
    required this.categoryId,
    required this.description,
    required this.personId,
    required this.date,
    required this.installmentCount,
    required this.isSavings,
    required this.savingsCountsToGoal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['amount_cents'] = Variable<int>(amountCents);
    map['source_type'] = Variable<int>(sourceType);
    map['source_id'] = Variable<int>(sourceId);
    map['category_id'] = Variable<int>(categoryId);
    map['description'] = Variable<String>(description);
    map['person_id'] = Variable<int>(personId);
    map['date'] = Variable<DateTime>(date);
    map['installment_count'] = Variable<int>(installmentCount);
    map['is_savings'] = Variable<bool>(isSavings);
    map['savings_counts_to_goal'] = Variable<bool>(savingsCountsToGoal);
    return map;
  }

  TransactionsTableCompanion toCompanion(bool nullToAbsent) {
    return TransactionsTableCompanion(
      id: Value(id),
      amountCents: Value(amountCents),
      sourceType: Value(sourceType),
      sourceId: Value(sourceId),
      categoryId: Value(categoryId),
      description: Value(description),
      personId: Value(personId),
      date: Value(date),
      installmentCount: Value(installmentCount),
      isSavings: Value(isSavings),
      savingsCountsToGoal: Value(savingsCountsToGoal),
    );
  }

  factory TransactionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TransactionsTableData(
      id: serializer.fromJson<int>(json['id']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      sourceType: serializer.fromJson<int>(json['sourceType']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      description: serializer.fromJson<String>(json['description']),
      personId: serializer.fromJson<int>(json['personId']),
      date: serializer.fromJson<DateTime>(json['date']),
      installmentCount: serializer.fromJson<int>(json['installmentCount']),
      isSavings: serializer.fromJson<bool>(json['isSavings']),
      savingsCountsToGoal: serializer.fromJson<bool>(
        json['savingsCountsToGoal'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'amountCents': serializer.toJson<int>(amountCents),
      'sourceType': serializer.toJson<int>(sourceType),
      'sourceId': serializer.toJson<int>(sourceId),
      'categoryId': serializer.toJson<int>(categoryId),
      'description': serializer.toJson<String>(description),
      'personId': serializer.toJson<int>(personId),
      'date': serializer.toJson<DateTime>(date),
      'installmentCount': serializer.toJson<int>(installmentCount),
      'isSavings': serializer.toJson<bool>(isSavings),
      'savingsCountsToGoal': serializer.toJson<bool>(savingsCountsToGoal),
    };
  }

  TransactionsTableData copyWith({
    int? id,
    int? amountCents,
    int? sourceType,
    int? sourceId,
    int? categoryId,
    String? description,
    int? personId,
    DateTime? date,
    int? installmentCount,
    bool? isSavings,
    bool? savingsCountsToGoal,
  }) => TransactionsTableData(
    id: id ?? this.id,
    amountCents: amountCents ?? this.amountCents,
    sourceType: sourceType ?? this.sourceType,
    sourceId: sourceId ?? this.sourceId,
    categoryId: categoryId ?? this.categoryId,
    description: description ?? this.description,
    personId: personId ?? this.personId,
    date: date ?? this.date,
    installmentCount: installmentCount ?? this.installmentCount,
    isSavings: isSavings ?? this.isSavings,
    savingsCountsToGoal: savingsCountsToGoal ?? this.savingsCountsToGoal,
  );
  TransactionsTableData copyWithCompanion(TransactionsTableCompanion data) {
    return TransactionsTableData(
      id: data.id.present ? data.id.value : this.id,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      description: data.description.present
          ? data.description.value
          : this.description,
      personId: data.personId.present ? data.personId.value : this.personId,
      date: data.date.present ? data.date.value : this.date,
      installmentCount: data.installmentCount.present
          ? data.installmentCount.value
          : this.installmentCount,
      isSavings: data.isSavings.present ? data.isSavings.value : this.isSavings,
      savingsCountsToGoal: data.savingsCountsToGoal.present
          ? data.savingsCountsToGoal.value
          : this.savingsCountsToGoal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsTableData(')
          ..write('id: $id, ')
          ..write('amountCents: $amountCents, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('categoryId: $categoryId, ')
          ..write('description: $description, ')
          ..write('personId: $personId, ')
          ..write('date: $date, ')
          ..write('installmentCount: $installmentCount, ')
          ..write('isSavings: $isSavings, ')
          ..write('savingsCountsToGoal: $savingsCountsToGoal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    amountCents,
    sourceType,
    sourceId,
    categoryId,
    description,
    personId,
    date,
    installmentCount,
    isSavings,
    savingsCountsToGoal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TransactionsTableData &&
          other.id == this.id &&
          other.amountCents == this.amountCents &&
          other.sourceType == this.sourceType &&
          other.sourceId == this.sourceId &&
          other.categoryId == this.categoryId &&
          other.description == this.description &&
          other.personId == this.personId &&
          other.date == this.date &&
          other.installmentCount == this.installmentCount &&
          other.isSavings == this.isSavings &&
          other.savingsCountsToGoal == this.savingsCountsToGoal);
}

class TransactionsTableCompanion
    extends UpdateCompanion<TransactionsTableData> {
  final Value<int> id;
  final Value<int> amountCents;
  final Value<int> sourceType;
  final Value<int> sourceId;
  final Value<int> categoryId;
  final Value<String> description;
  final Value<int> personId;
  final Value<DateTime> date;
  final Value<int> installmentCount;
  final Value<bool> isSavings;
  final Value<bool> savingsCountsToGoal;
  const TransactionsTableCompanion({
    this.id = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.description = const Value.absent(),
    this.personId = const Value.absent(),
    this.date = const Value.absent(),
    this.installmentCount = const Value.absent(),
    this.isSavings = const Value.absent(),
    this.savingsCountsToGoal = const Value.absent(),
  });
  TransactionsTableCompanion.insert({
    this.id = const Value.absent(),
    required int amountCents,
    required int sourceType,
    required int sourceId,
    required int categoryId,
    this.description = const Value.absent(),
    required int personId,
    required DateTime date,
    this.installmentCount = const Value.absent(),
    this.isSavings = const Value.absent(),
    this.savingsCountsToGoal = const Value.absent(),
  }) : amountCents = Value(amountCents),
       sourceType = Value(sourceType),
       sourceId = Value(sourceId),
       categoryId = Value(categoryId),
       personId = Value(personId),
       date = Value(date);
  static Insertable<TransactionsTableData> custom({
    Expression<int>? id,
    Expression<int>? amountCents,
    Expression<int>? sourceType,
    Expression<int>? sourceId,
    Expression<int>? categoryId,
    Expression<String>? description,
    Expression<int>? personId,
    Expression<DateTime>? date,
    Expression<int>? installmentCount,
    Expression<bool>? isSavings,
    Expression<bool>? savingsCountsToGoal,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (amountCents != null) 'amount_cents': amountCents,
      if (sourceType != null) 'source_type': sourceType,
      if (sourceId != null) 'source_id': sourceId,
      if (categoryId != null) 'category_id': categoryId,
      if (description != null) 'description': description,
      if (personId != null) 'person_id': personId,
      if (date != null) 'date': date,
      if (installmentCount != null) 'installment_count': installmentCount,
      if (isSavings != null) 'is_savings': isSavings,
      if (savingsCountsToGoal != null)
        'savings_counts_to_goal': savingsCountsToGoal,
    });
  }

  TransactionsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? amountCents,
    Value<int>? sourceType,
    Value<int>? sourceId,
    Value<int>? categoryId,
    Value<String>? description,
    Value<int>? personId,
    Value<DateTime>? date,
    Value<int>? installmentCount,
    Value<bool>? isSavings,
    Value<bool>? savingsCountsToGoal,
  }) {
    return TransactionsTableCompanion(
      id: id ?? this.id,
      amountCents: amountCents ?? this.amountCents,
      sourceType: sourceType ?? this.sourceType,
      sourceId: sourceId ?? this.sourceId,
      categoryId: categoryId ?? this.categoryId,
      description: description ?? this.description,
      personId: personId ?? this.personId,
      date: date ?? this.date,
      installmentCount: installmentCount ?? this.installmentCount,
      isSavings: isSavings ?? this.isSavings,
      savingsCountsToGoal: savingsCountsToGoal ?? this.savingsCountsToGoal,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<int>(sourceType.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<int>(personId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (installmentCount.present) {
      map['installment_count'] = Variable<int>(installmentCount.value);
    }
    if (isSavings.present) {
      map['is_savings'] = Variable<bool>(isSavings.value);
    }
    if (savingsCountsToGoal.present) {
      map['savings_counts_to_goal'] = Variable<bool>(savingsCountsToGoal.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsTableCompanion(')
          ..write('id: $id, ')
          ..write('amountCents: $amountCents, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('categoryId: $categoryId, ')
          ..write('description: $description, ')
          ..write('personId: $personId, ')
          ..write('date: $date, ')
          ..write('installmentCount: $installmentCount, ')
          ..write('isSavings: $isSavings, ')
          ..write('savingsCountsToGoal: $savingsCountsToGoal')
          ..write(')'))
        .toString();
  }
}

class $InvoiceOverridesTableTable extends InvoiceOverridesTable
    with TableInfo<$InvoiceOverridesTableTable, InvoiceOverridesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvoiceOverridesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<int> cardId = GeneratedColumn<int>(
    'card_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES credit_cards_table (id)',
    ),
  );
  static const VerificationMeta _cycleYearMeta = const VerificationMeta(
    'cycleYear',
  );
  @override
  late final GeneratedColumn<int> cycleYear = GeneratedColumn<int>(
    'cycle_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleMonthMeta = const VerificationMeta(
    'cycleMonth',
  );
  @override
  late final GeneratedColumn<int> cycleMonth = GeneratedColumn<int>(
    'cycle_month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalCentsMeta = const VerificationMeta(
    'totalCents',
  );
  @override
  late final GeneratedColumn<int> totalCents = GeneratedColumn<int>(
    'total_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    cardId,
    cycleYear,
    cycleMonth,
    totalCents,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'invoice_overrides_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<InvoiceOverridesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('card_id')) {
      context.handle(
        _cardIdMeta,
        cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('cycle_year')) {
      context.handle(
        _cycleYearMeta,
        cycleYear.isAcceptableOrUnknown(data['cycle_year']!, _cycleYearMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleYearMeta);
    }
    if (data.containsKey('cycle_month')) {
      context.handle(
        _cycleMonthMeta,
        cycleMonth.isAcceptableOrUnknown(data['cycle_month']!, _cycleMonthMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMonthMeta);
    }
    if (data.containsKey('total_cents')) {
      context.handle(
        _totalCentsMeta,
        totalCents.isAcceptableOrUnknown(data['total_cents']!, _totalCentsMeta),
      );
    } else if (isInserting) {
      context.missing(_totalCentsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cardId, cycleYear, cycleMonth};
  @override
  InvoiceOverridesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InvoiceOverridesTableData(
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}card_id'],
      )!,
      cycleYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_year'],
      )!,
      cycleMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_month'],
      )!,
      totalCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_cents'],
      )!,
    );
  }

  @override
  $InvoiceOverridesTableTable createAlias(String alias) {
    return $InvoiceOverridesTableTable(attachedDatabase, alias);
  }
}

class InvoiceOverridesTableData extends DataClass
    implements Insertable<InvoiceOverridesTableData> {
  final int cardId;
  final int cycleYear;
  final int cycleMonth;
  final int totalCents;
  const InvoiceOverridesTableData({
    required this.cardId,
    required this.cycleYear,
    required this.cycleMonth,
    required this.totalCents,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['card_id'] = Variable<int>(cardId);
    map['cycle_year'] = Variable<int>(cycleYear);
    map['cycle_month'] = Variable<int>(cycleMonth);
    map['total_cents'] = Variable<int>(totalCents);
    return map;
  }

  InvoiceOverridesTableCompanion toCompanion(bool nullToAbsent) {
    return InvoiceOverridesTableCompanion(
      cardId: Value(cardId),
      cycleYear: Value(cycleYear),
      cycleMonth: Value(cycleMonth),
      totalCents: Value(totalCents),
    );
  }

  factory InvoiceOverridesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InvoiceOverridesTableData(
      cardId: serializer.fromJson<int>(json['cardId']),
      cycleYear: serializer.fromJson<int>(json['cycleYear']),
      cycleMonth: serializer.fromJson<int>(json['cycleMonth']),
      totalCents: serializer.fromJson<int>(json['totalCents']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cardId': serializer.toJson<int>(cardId),
      'cycleYear': serializer.toJson<int>(cycleYear),
      'cycleMonth': serializer.toJson<int>(cycleMonth),
      'totalCents': serializer.toJson<int>(totalCents),
    };
  }

  InvoiceOverridesTableData copyWith({
    int? cardId,
    int? cycleYear,
    int? cycleMonth,
    int? totalCents,
  }) => InvoiceOverridesTableData(
    cardId: cardId ?? this.cardId,
    cycleYear: cycleYear ?? this.cycleYear,
    cycleMonth: cycleMonth ?? this.cycleMonth,
    totalCents: totalCents ?? this.totalCents,
  );
  InvoiceOverridesTableData copyWithCompanion(
    InvoiceOverridesTableCompanion data,
  ) {
    return InvoiceOverridesTableData(
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      cycleYear: data.cycleYear.present ? data.cycleYear.value : this.cycleYear,
      cycleMonth: data.cycleMonth.present
          ? data.cycleMonth.value
          : this.cycleMonth,
      totalCents: data.totalCents.present
          ? data.totalCents.value
          : this.totalCents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InvoiceOverridesTableData(')
          ..write('cardId: $cardId, ')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth, ')
          ..write('totalCents: $totalCents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cardId, cycleYear, cycleMonth, totalCents);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InvoiceOverridesTableData &&
          other.cardId == this.cardId &&
          other.cycleYear == this.cycleYear &&
          other.cycleMonth == this.cycleMonth &&
          other.totalCents == this.totalCents);
}

class InvoiceOverridesTableCompanion
    extends UpdateCompanion<InvoiceOverridesTableData> {
  final Value<int> cardId;
  final Value<int> cycleYear;
  final Value<int> cycleMonth;
  final Value<int> totalCents;
  final Value<int> rowid;
  const InvoiceOverridesTableCompanion({
    this.cardId = const Value.absent(),
    this.cycleYear = const Value.absent(),
    this.cycleMonth = const Value.absent(),
    this.totalCents = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InvoiceOverridesTableCompanion.insert({
    required int cardId,
    required int cycleYear,
    required int cycleMonth,
    required int totalCents,
    this.rowid = const Value.absent(),
  }) : cardId = Value(cardId),
       cycleYear = Value(cycleYear),
       cycleMonth = Value(cycleMonth),
       totalCents = Value(totalCents);
  static Insertable<InvoiceOverridesTableData> custom({
    Expression<int>? cardId,
    Expression<int>? cycleYear,
    Expression<int>? cycleMonth,
    Expression<int>? totalCents,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cardId != null) 'card_id': cardId,
      if (cycleYear != null) 'cycle_year': cycleYear,
      if (cycleMonth != null) 'cycle_month': cycleMonth,
      if (totalCents != null) 'total_cents': totalCents,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InvoiceOverridesTableCompanion copyWith({
    Value<int>? cardId,
    Value<int>? cycleYear,
    Value<int>? cycleMonth,
    Value<int>? totalCents,
    Value<int>? rowid,
  }) {
    return InvoiceOverridesTableCompanion(
      cardId: cardId ?? this.cardId,
      cycleYear: cycleYear ?? this.cycleYear,
      cycleMonth: cycleMonth ?? this.cycleMonth,
      totalCents: totalCents ?? this.totalCents,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cardId.present) {
      map['card_id'] = Variable<int>(cardId.value);
    }
    if (cycleYear.present) {
      map['cycle_year'] = Variable<int>(cycleYear.value);
    }
    if (cycleMonth.present) {
      map['cycle_month'] = Variable<int>(cycleMonth.value);
    }
    if (totalCents.present) {
      map['total_cents'] = Variable<int>(totalCents.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvoiceOverridesTableCompanion(')
          ..write('cardId: $cardId, ')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth, ')
          ..write('totalCents: $totalCents, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecurringTemplatesTableTable extends RecurringTemplatesTable
    with TableInfo<$RecurringTemplatesTableTable, RecurringTemplatesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecurringTemplatesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories_table (id)',
    ),
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<int> sourceType = GeneratedColumn<int>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultAmountCentsMeta =
      const VerificationMeta('defaultAmountCents');
  @override
  late final GeneratedColumn<int> defaultAmountCents = GeneratedColumn<int>(
    'default_amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDayMeta = const VerificationMeta('dueDay');
  @override
  late final GeneratedColumn<int> dueDay = GeneratedColumn<int>(
    'due_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<int> personId = GeneratedColumn<int>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES persons_table (id)',
    ),
  );
  static const VerificationMeta _startYearMeta = const VerificationMeta(
    'startYear',
  );
  @override
  late final GeneratedColumn<int> startYear = GeneratedColumn<int>(
    'start_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMonthMeta = const VerificationMeta(
    'startMonth',
  );
  @override
  late final GeneratedColumn<int> startMonth = GeneratedColumn<int>(
    'start_month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endYearMeta = const VerificationMeta(
    'endYear',
  );
  @override
  late final GeneratedColumn<int> endYear = GeneratedColumn<int>(
    'end_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endMonthMeta = const VerificationMeta(
    'endMonth',
  );
  @override
  late final GeneratedColumn<int> endMonth = GeneratedColumn<int>(
    'end_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSavingsMeta = const VerificationMeta(
    'isSavings',
  );
  @override
  late final GeneratedColumn<bool> isSavings = GeneratedColumn<bool>(
    'is_savings',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_savings" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _savingsCountsToGoalMeta =
      const VerificationMeta('savingsCountsToGoal');
  @override
  late final GeneratedColumn<bool> savingsCountsToGoal = GeneratedColumn<bool>(
    'savings_counts_to_goal',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("savings_counts_to_goal" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    description,
    categoryId,
    sourceType,
    sourceId,
    defaultAmountCents,
    dueDay,
    personId,
    startYear,
    startMonth,
    endYear,
    endMonth,
    isSavings,
    savingsCountsToGoal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurring_templates_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecurringTemplatesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('default_amount_cents')) {
      context.handle(
        _defaultAmountCentsMeta,
        defaultAmountCents.isAcceptableOrUnknown(
          data['default_amount_cents']!,
          _defaultAmountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultAmountCentsMeta);
    }
    if (data.containsKey('due_day')) {
      context.handle(
        _dueDayMeta,
        dueDay.isAcceptableOrUnknown(data['due_day']!, _dueDayMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDayMeta);
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('start_year')) {
      context.handle(
        _startYearMeta,
        startYear.isAcceptableOrUnknown(data['start_year']!, _startYearMeta),
      );
    } else if (isInserting) {
      context.missing(_startYearMeta);
    }
    if (data.containsKey('start_month')) {
      context.handle(
        _startMonthMeta,
        startMonth.isAcceptableOrUnknown(data['start_month']!, _startMonthMeta),
      );
    } else if (isInserting) {
      context.missing(_startMonthMeta);
    }
    if (data.containsKey('end_year')) {
      context.handle(
        _endYearMeta,
        endYear.isAcceptableOrUnknown(data['end_year']!, _endYearMeta),
      );
    }
    if (data.containsKey('end_month')) {
      context.handle(
        _endMonthMeta,
        endMonth.isAcceptableOrUnknown(data['end_month']!, _endMonthMeta),
      );
    }
    if (data.containsKey('is_savings')) {
      context.handle(
        _isSavingsMeta,
        isSavings.isAcceptableOrUnknown(data['is_savings']!, _isSavingsMeta),
      );
    }
    if (data.containsKey('savings_counts_to_goal')) {
      context.handle(
        _savingsCountsToGoalMeta,
        savingsCountsToGoal.isAcceptableOrUnknown(
          data['savings_counts_to_goal']!,
          _savingsCountsToGoalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecurringTemplatesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecurringTemplatesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_type'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
      defaultAmountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_amount_cents'],
      )!,
      dueDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_day'],
      )!,
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}person_id'],
      )!,
      startYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_year'],
      )!,
      startMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_month'],
      )!,
      endYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_year'],
      ),
      endMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_month'],
      ),
      isSavings: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_savings'],
      )!,
      savingsCountsToGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}savings_counts_to_goal'],
      )!,
    );
  }

  @override
  $RecurringTemplatesTableTable createAlias(String alias) {
    return $RecurringTemplatesTableTable(attachedDatabase, alias);
  }
}

class RecurringTemplatesTableData extends DataClass
    implements Insertable<RecurringTemplatesTableData> {
  final int id;
  final String description;
  final int categoryId;
  final int sourceType;
  final int sourceId;
  final int defaultAmountCents;
  final int dueDay;
  final int personId;
  final int startYear;
  final int startMonth;
  final int? endYear;
  final int? endMonth;
  final bool isSavings;

  /// Só relevante quando isSavings: aporte soma no pote das metas (default
  /// true). Migração marca recorrentes existentes como contando.
  final bool savingsCountsToGoal;
  const RecurringTemplatesTableData({
    required this.id,
    required this.description,
    required this.categoryId,
    required this.sourceType,
    required this.sourceId,
    required this.defaultAmountCents,
    required this.dueDay,
    required this.personId,
    required this.startYear,
    required this.startMonth,
    this.endYear,
    this.endMonth,
    required this.isSavings,
    required this.savingsCountsToGoal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['description'] = Variable<String>(description);
    map['category_id'] = Variable<int>(categoryId);
    map['source_type'] = Variable<int>(sourceType);
    map['source_id'] = Variable<int>(sourceId);
    map['default_amount_cents'] = Variable<int>(defaultAmountCents);
    map['due_day'] = Variable<int>(dueDay);
    map['person_id'] = Variable<int>(personId);
    map['start_year'] = Variable<int>(startYear);
    map['start_month'] = Variable<int>(startMonth);
    if (!nullToAbsent || endYear != null) {
      map['end_year'] = Variable<int>(endYear);
    }
    if (!nullToAbsent || endMonth != null) {
      map['end_month'] = Variable<int>(endMonth);
    }
    map['is_savings'] = Variable<bool>(isSavings);
    map['savings_counts_to_goal'] = Variable<bool>(savingsCountsToGoal);
    return map;
  }

  RecurringTemplatesTableCompanion toCompanion(bool nullToAbsent) {
    return RecurringTemplatesTableCompanion(
      id: Value(id),
      description: Value(description),
      categoryId: Value(categoryId),
      sourceType: Value(sourceType),
      sourceId: Value(sourceId),
      defaultAmountCents: Value(defaultAmountCents),
      dueDay: Value(dueDay),
      personId: Value(personId),
      startYear: Value(startYear),
      startMonth: Value(startMonth),
      endYear: endYear == null && nullToAbsent
          ? const Value.absent()
          : Value(endYear),
      endMonth: endMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(endMonth),
      isSavings: Value(isSavings),
      savingsCountsToGoal: Value(savingsCountsToGoal),
    );
  }

  factory RecurringTemplatesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecurringTemplatesTableData(
      id: serializer.fromJson<int>(json['id']),
      description: serializer.fromJson<String>(json['description']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      sourceType: serializer.fromJson<int>(json['sourceType']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
      defaultAmountCents: serializer.fromJson<int>(json['defaultAmountCents']),
      dueDay: serializer.fromJson<int>(json['dueDay']),
      personId: serializer.fromJson<int>(json['personId']),
      startYear: serializer.fromJson<int>(json['startYear']),
      startMonth: serializer.fromJson<int>(json['startMonth']),
      endYear: serializer.fromJson<int?>(json['endYear']),
      endMonth: serializer.fromJson<int?>(json['endMonth']),
      isSavings: serializer.fromJson<bool>(json['isSavings']),
      savingsCountsToGoal: serializer.fromJson<bool>(
        json['savingsCountsToGoal'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'description': serializer.toJson<String>(description),
      'categoryId': serializer.toJson<int>(categoryId),
      'sourceType': serializer.toJson<int>(sourceType),
      'sourceId': serializer.toJson<int>(sourceId),
      'defaultAmountCents': serializer.toJson<int>(defaultAmountCents),
      'dueDay': serializer.toJson<int>(dueDay),
      'personId': serializer.toJson<int>(personId),
      'startYear': serializer.toJson<int>(startYear),
      'startMonth': serializer.toJson<int>(startMonth),
      'endYear': serializer.toJson<int?>(endYear),
      'endMonth': serializer.toJson<int?>(endMonth),
      'isSavings': serializer.toJson<bool>(isSavings),
      'savingsCountsToGoal': serializer.toJson<bool>(savingsCountsToGoal),
    };
  }

  RecurringTemplatesTableData copyWith({
    int? id,
    String? description,
    int? categoryId,
    int? sourceType,
    int? sourceId,
    int? defaultAmountCents,
    int? dueDay,
    int? personId,
    int? startYear,
    int? startMonth,
    Value<int?> endYear = const Value.absent(),
    Value<int?> endMonth = const Value.absent(),
    bool? isSavings,
    bool? savingsCountsToGoal,
  }) => RecurringTemplatesTableData(
    id: id ?? this.id,
    description: description ?? this.description,
    categoryId: categoryId ?? this.categoryId,
    sourceType: sourceType ?? this.sourceType,
    sourceId: sourceId ?? this.sourceId,
    defaultAmountCents: defaultAmountCents ?? this.defaultAmountCents,
    dueDay: dueDay ?? this.dueDay,
    personId: personId ?? this.personId,
    startYear: startYear ?? this.startYear,
    startMonth: startMonth ?? this.startMonth,
    endYear: endYear.present ? endYear.value : this.endYear,
    endMonth: endMonth.present ? endMonth.value : this.endMonth,
    isSavings: isSavings ?? this.isSavings,
    savingsCountsToGoal: savingsCountsToGoal ?? this.savingsCountsToGoal,
  );
  RecurringTemplatesTableData copyWithCompanion(
    RecurringTemplatesTableCompanion data,
  ) {
    return RecurringTemplatesTableData(
      id: data.id.present ? data.id.value : this.id,
      description: data.description.present
          ? data.description.value
          : this.description,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      defaultAmountCents: data.defaultAmountCents.present
          ? data.defaultAmountCents.value
          : this.defaultAmountCents,
      dueDay: data.dueDay.present ? data.dueDay.value : this.dueDay,
      personId: data.personId.present ? data.personId.value : this.personId,
      startYear: data.startYear.present ? data.startYear.value : this.startYear,
      startMonth: data.startMonth.present
          ? data.startMonth.value
          : this.startMonth,
      endYear: data.endYear.present ? data.endYear.value : this.endYear,
      endMonth: data.endMonth.present ? data.endMonth.value : this.endMonth,
      isSavings: data.isSavings.present ? data.isSavings.value : this.isSavings,
      savingsCountsToGoal: data.savingsCountsToGoal.present
          ? data.savingsCountsToGoal.value
          : this.savingsCountsToGoal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecurringTemplatesTableData(')
          ..write('id: $id, ')
          ..write('description: $description, ')
          ..write('categoryId: $categoryId, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('defaultAmountCents: $defaultAmountCents, ')
          ..write('dueDay: $dueDay, ')
          ..write('personId: $personId, ')
          ..write('startYear: $startYear, ')
          ..write('startMonth: $startMonth, ')
          ..write('endYear: $endYear, ')
          ..write('endMonth: $endMonth, ')
          ..write('isSavings: $isSavings, ')
          ..write('savingsCountsToGoal: $savingsCountsToGoal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    description,
    categoryId,
    sourceType,
    sourceId,
    defaultAmountCents,
    dueDay,
    personId,
    startYear,
    startMonth,
    endYear,
    endMonth,
    isSavings,
    savingsCountsToGoal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecurringTemplatesTableData &&
          other.id == this.id &&
          other.description == this.description &&
          other.categoryId == this.categoryId &&
          other.sourceType == this.sourceType &&
          other.sourceId == this.sourceId &&
          other.defaultAmountCents == this.defaultAmountCents &&
          other.dueDay == this.dueDay &&
          other.personId == this.personId &&
          other.startYear == this.startYear &&
          other.startMonth == this.startMonth &&
          other.endYear == this.endYear &&
          other.endMonth == this.endMonth &&
          other.isSavings == this.isSavings &&
          other.savingsCountsToGoal == this.savingsCountsToGoal);
}

class RecurringTemplatesTableCompanion
    extends UpdateCompanion<RecurringTemplatesTableData> {
  final Value<int> id;
  final Value<String> description;
  final Value<int> categoryId;
  final Value<int> sourceType;
  final Value<int> sourceId;
  final Value<int> defaultAmountCents;
  final Value<int> dueDay;
  final Value<int> personId;
  final Value<int> startYear;
  final Value<int> startMonth;
  final Value<int?> endYear;
  final Value<int?> endMonth;
  final Value<bool> isSavings;
  final Value<bool> savingsCountsToGoal;
  const RecurringTemplatesTableCompanion({
    this.id = const Value.absent(),
    this.description = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.defaultAmountCents = const Value.absent(),
    this.dueDay = const Value.absent(),
    this.personId = const Value.absent(),
    this.startYear = const Value.absent(),
    this.startMonth = const Value.absent(),
    this.endYear = const Value.absent(),
    this.endMonth = const Value.absent(),
    this.isSavings = const Value.absent(),
    this.savingsCountsToGoal = const Value.absent(),
  });
  RecurringTemplatesTableCompanion.insert({
    this.id = const Value.absent(),
    required String description,
    required int categoryId,
    required int sourceType,
    required int sourceId,
    required int defaultAmountCents,
    required int dueDay,
    required int personId,
    required int startYear,
    required int startMonth,
    this.endYear = const Value.absent(),
    this.endMonth = const Value.absent(),
    this.isSavings = const Value.absent(),
    this.savingsCountsToGoal = const Value.absent(),
  }) : description = Value(description),
       categoryId = Value(categoryId),
       sourceType = Value(sourceType),
       sourceId = Value(sourceId),
       defaultAmountCents = Value(defaultAmountCents),
       dueDay = Value(dueDay),
       personId = Value(personId),
       startYear = Value(startYear),
       startMonth = Value(startMonth);
  static Insertable<RecurringTemplatesTableData> custom({
    Expression<int>? id,
    Expression<String>? description,
    Expression<int>? categoryId,
    Expression<int>? sourceType,
    Expression<int>? sourceId,
    Expression<int>? defaultAmountCents,
    Expression<int>? dueDay,
    Expression<int>? personId,
    Expression<int>? startYear,
    Expression<int>? startMonth,
    Expression<int>? endYear,
    Expression<int>? endMonth,
    Expression<bool>? isSavings,
    Expression<bool>? savingsCountsToGoal,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (description != null) 'description': description,
      if (categoryId != null) 'category_id': categoryId,
      if (sourceType != null) 'source_type': sourceType,
      if (sourceId != null) 'source_id': sourceId,
      if (defaultAmountCents != null)
        'default_amount_cents': defaultAmountCents,
      if (dueDay != null) 'due_day': dueDay,
      if (personId != null) 'person_id': personId,
      if (startYear != null) 'start_year': startYear,
      if (startMonth != null) 'start_month': startMonth,
      if (endYear != null) 'end_year': endYear,
      if (endMonth != null) 'end_month': endMonth,
      if (isSavings != null) 'is_savings': isSavings,
      if (savingsCountsToGoal != null)
        'savings_counts_to_goal': savingsCountsToGoal,
    });
  }

  RecurringTemplatesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? description,
    Value<int>? categoryId,
    Value<int>? sourceType,
    Value<int>? sourceId,
    Value<int>? defaultAmountCents,
    Value<int>? dueDay,
    Value<int>? personId,
    Value<int>? startYear,
    Value<int>? startMonth,
    Value<int?>? endYear,
    Value<int?>? endMonth,
    Value<bool>? isSavings,
    Value<bool>? savingsCountsToGoal,
  }) {
    return RecurringTemplatesTableCompanion(
      id: id ?? this.id,
      description: description ?? this.description,
      categoryId: categoryId ?? this.categoryId,
      sourceType: sourceType ?? this.sourceType,
      sourceId: sourceId ?? this.sourceId,
      defaultAmountCents: defaultAmountCents ?? this.defaultAmountCents,
      dueDay: dueDay ?? this.dueDay,
      personId: personId ?? this.personId,
      startYear: startYear ?? this.startYear,
      startMonth: startMonth ?? this.startMonth,
      endYear: endYear ?? this.endYear,
      endMonth: endMonth ?? this.endMonth,
      isSavings: isSavings ?? this.isSavings,
      savingsCountsToGoal: savingsCountsToGoal ?? this.savingsCountsToGoal,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<int>(sourceType.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    if (defaultAmountCents.present) {
      map['default_amount_cents'] = Variable<int>(defaultAmountCents.value);
    }
    if (dueDay.present) {
      map['due_day'] = Variable<int>(dueDay.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<int>(personId.value);
    }
    if (startYear.present) {
      map['start_year'] = Variable<int>(startYear.value);
    }
    if (startMonth.present) {
      map['start_month'] = Variable<int>(startMonth.value);
    }
    if (endYear.present) {
      map['end_year'] = Variable<int>(endYear.value);
    }
    if (endMonth.present) {
      map['end_month'] = Variable<int>(endMonth.value);
    }
    if (isSavings.present) {
      map['is_savings'] = Variable<bool>(isSavings.value);
    }
    if (savingsCountsToGoal.present) {
      map['savings_counts_to_goal'] = Variable<bool>(savingsCountsToGoal.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurringTemplatesTableCompanion(')
          ..write('id: $id, ')
          ..write('description: $description, ')
          ..write('categoryId: $categoryId, ')
          ..write('sourceType: $sourceType, ')
          ..write('sourceId: $sourceId, ')
          ..write('defaultAmountCents: $defaultAmountCents, ')
          ..write('dueDay: $dueDay, ')
          ..write('personId: $personId, ')
          ..write('startYear: $startYear, ')
          ..write('startMonth: $startMonth, ')
          ..write('endYear: $endYear, ')
          ..write('endMonth: $endMonth, ')
          ..write('isSavings: $isSavings, ')
          ..write('savingsCountsToGoal: $savingsCountsToGoal')
          ..write(')'))
        .toString();
  }
}

class $RecurringOverridesTableTable extends RecurringOverridesTable
    with TableInfo<$RecurringOverridesTableTable, RecurringOverridesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecurringOverridesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _templateIdMeta = const VerificationMeta(
    'templateId',
  );
  @override
  late final GeneratedColumn<int> templateId = GeneratedColumn<int>(
    'template_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recurring_templates_table (id)',
    ),
  );
  static const VerificationMeta _cycleYearMeta = const VerificationMeta(
    'cycleYear',
  );
  @override
  late final GeneratedColumn<int> cycleYear = GeneratedColumn<int>(
    'cycle_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleMonthMeta = const VerificationMeta(
    'cycleMonth',
  );
  @override
  late final GeneratedColumn<int> cycleMonth = GeneratedColumn<int>(
    'cycle_month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    templateId,
    cycleYear,
    cycleMonth,
    amountCents,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recurring_overrides_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecurringOverridesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('template_id')) {
      context.handle(
        _templateIdMeta,
        templateId.isAcceptableOrUnknown(data['template_id']!, _templateIdMeta),
      );
    } else if (isInserting) {
      context.missing(_templateIdMeta);
    }
    if (data.containsKey('cycle_year')) {
      context.handle(
        _cycleYearMeta,
        cycleYear.isAcceptableOrUnknown(data['cycle_year']!, _cycleYearMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleYearMeta);
    }
    if (data.containsKey('cycle_month')) {
      context.handle(
        _cycleMonthMeta,
        cycleMonth.isAcceptableOrUnknown(data['cycle_month']!, _cycleMonthMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMonthMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {templateId, cycleYear, cycleMonth};
  @override
  RecurringOverridesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecurringOverridesTableData(
      templateId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}template_id'],
      )!,
      cycleYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_year'],
      )!,
      cycleMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_month'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
    );
  }

  @override
  $RecurringOverridesTableTable createAlias(String alias) {
    return $RecurringOverridesTableTable(attachedDatabase, alias);
  }
}

class RecurringOverridesTableData extends DataClass
    implements Insertable<RecurringOverridesTableData> {
  final int templateId;
  final int cycleYear;
  final int cycleMonth;
  final int amountCents;
  const RecurringOverridesTableData({
    required this.templateId,
    required this.cycleYear,
    required this.cycleMonth,
    required this.amountCents,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['template_id'] = Variable<int>(templateId);
    map['cycle_year'] = Variable<int>(cycleYear);
    map['cycle_month'] = Variable<int>(cycleMonth);
    map['amount_cents'] = Variable<int>(amountCents);
    return map;
  }

  RecurringOverridesTableCompanion toCompanion(bool nullToAbsent) {
    return RecurringOverridesTableCompanion(
      templateId: Value(templateId),
      cycleYear: Value(cycleYear),
      cycleMonth: Value(cycleMonth),
      amountCents: Value(amountCents),
    );
  }

  factory RecurringOverridesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecurringOverridesTableData(
      templateId: serializer.fromJson<int>(json['templateId']),
      cycleYear: serializer.fromJson<int>(json['cycleYear']),
      cycleMonth: serializer.fromJson<int>(json['cycleMonth']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'templateId': serializer.toJson<int>(templateId),
      'cycleYear': serializer.toJson<int>(cycleYear),
      'cycleMonth': serializer.toJson<int>(cycleMonth),
      'amountCents': serializer.toJson<int>(amountCents),
    };
  }

  RecurringOverridesTableData copyWith({
    int? templateId,
    int? cycleYear,
    int? cycleMonth,
    int? amountCents,
  }) => RecurringOverridesTableData(
    templateId: templateId ?? this.templateId,
    cycleYear: cycleYear ?? this.cycleYear,
    cycleMonth: cycleMonth ?? this.cycleMonth,
    amountCents: amountCents ?? this.amountCents,
  );
  RecurringOverridesTableData copyWithCompanion(
    RecurringOverridesTableCompanion data,
  ) {
    return RecurringOverridesTableData(
      templateId: data.templateId.present
          ? data.templateId.value
          : this.templateId,
      cycleYear: data.cycleYear.present ? data.cycleYear.value : this.cycleYear,
      cycleMonth: data.cycleMonth.present
          ? data.cycleMonth.value
          : this.cycleMonth,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecurringOverridesTableData(')
          ..write('templateId: $templateId, ')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth, ')
          ..write('amountCents: $amountCents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(templateId, cycleYear, cycleMonth, amountCents);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecurringOverridesTableData &&
          other.templateId == this.templateId &&
          other.cycleYear == this.cycleYear &&
          other.cycleMonth == this.cycleMonth &&
          other.amountCents == this.amountCents);
}

class RecurringOverridesTableCompanion
    extends UpdateCompanion<RecurringOverridesTableData> {
  final Value<int> templateId;
  final Value<int> cycleYear;
  final Value<int> cycleMonth;
  final Value<int> amountCents;
  final Value<int> rowid;
  const RecurringOverridesTableCompanion({
    this.templateId = const Value.absent(),
    this.cycleYear = const Value.absent(),
    this.cycleMonth = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecurringOverridesTableCompanion.insert({
    required int templateId,
    required int cycleYear,
    required int cycleMonth,
    required int amountCents,
    this.rowid = const Value.absent(),
  }) : templateId = Value(templateId),
       cycleYear = Value(cycleYear),
       cycleMonth = Value(cycleMonth),
       amountCents = Value(amountCents);
  static Insertable<RecurringOverridesTableData> custom({
    Expression<int>? templateId,
    Expression<int>? cycleYear,
    Expression<int>? cycleMonth,
    Expression<int>? amountCents,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (templateId != null) 'template_id': templateId,
      if (cycleYear != null) 'cycle_year': cycleYear,
      if (cycleMonth != null) 'cycle_month': cycleMonth,
      if (amountCents != null) 'amount_cents': amountCents,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecurringOverridesTableCompanion copyWith({
    Value<int>? templateId,
    Value<int>? cycleYear,
    Value<int>? cycleMonth,
    Value<int>? amountCents,
    Value<int>? rowid,
  }) {
    return RecurringOverridesTableCompanion(
      templateId: templateId ?? this.templateId,
      cycleYear: cycleYear ?? this.cycleYear,
      cycleMonth: cycleMonth ?? this.cycleMonth,
      amountCents: amountCents ?? this.amountCents,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (templateId.present) {
      map['template_id'] = Variable<int>(templateId.value);
    }
    if (cycleYear.present) {
      map['cycle_year'] = Variable<int>(cycleYear.value);
    }
    if (cycleMonth.present) {
      map['cycle_month'] = Variable<int>(cycleMonth.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecurringOverridesTableCompanion(')
          ..write('templateId: $templateId, ')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth, ')
          ..write('amountCents: $amountCents, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $IncomeOverridesTableTable extends IncomeOverridesTable
    with TableInfo<$IncomeOverridesTableTable, IncomeOverridesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IncomeOverridesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cycleYearMeta = const VerificationMeta(
    'cycleYear',
  );
  @override
  late final GeneratedColumn<int> cycleYear = GeneratedColumn<int>(
    'cycle_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleMonthMeta = const VerificationMeta(
    'cycleMonth',
  );
  @override
  late final GeneratedColumn<int> cycleMonth = GeneratedColumn<int>(
    'cycle_month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [cycleYear, cycleMonth, amountCents];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'income_overrides_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<IncomeOverridesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('cycle_year')) {
      context.handle(
        _cycleYearMeta,
        cycleYear.isAcceptableOrUnknown(data['cycle_year']!, _cycleYearMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleYearMeta);
    }
    if (data.containsKey('cycle_month')) {
      context.handle(
        _cycleMonthMeta,
        cycleMonth.isAcceptableOrUnknown(data['cycle_month']!, _cycleMonthMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMonthMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cycleYear, cycleMonth};
  @override
  IncomeOverridesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IncomeOverridesTableData(
      cycleYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_year'],
      )!,
      cycleMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_month'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
    );
  }

  @override
  $IncomeOverridesTableTable createAlias(String alias) {
    return $IncomeOverridesTableTable(attachedDatabase, alias);
  }
}

class IncomeOverridesTableData extends DataClass
    implements Insertable<IncomeOverridesTableData> {
  final int cycleYear;
  final int cycleMonth;
  final int amountCents;
  const IncomeOverridesTableData({
    required this.cycleYear,
    required this.cycleMonth,
    required this.amountCents,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['cycle_year'] = Variable<int>(cycleYear);
    map['cycle_month'] = Variable<int>(cycleMonth);
    map['amount_cents'] = Variable<int>(amountCents);
    return map;
  }

  IncomeOverridesTableCompanion toCompanion(bool nullToAbsent) {
    return IncomeOverridesTableCompanion(
      cycleYear: Value(cycleYear),
      cycleMonth: Value(cycleMonth),
      amountCents: Value(amountCents),
    );
  }

  factory IncomeOverridesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IncomeOverridesTableData(
      cycleYear: serializer.fromJson<int>(json['cycleYear']),
      cycleMonth: serializer.fromJson<int>(json['cycleMonth']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cycleYear': serializer.toJson<int>(cycleYear),
      'cycleMonth': serializer.toJson<int>(cycleMonth),
      'amountCents': serializer.toJson<int>(amountCents),
    };
  }

  IncomeOverridesTableData copyWith({
    int? cycleYear,
    int? cycleMonth,
    int? amountCents,
  }) => IncomeOverridesTableData(
    cycleYear: cycleYear ?? this.cycleYear,
    cycleMonth: cycleMonth ?? this.cycleMonth,
    amountCents: amountCents ?? this.amountCents,
  );
  IncomeOverridesTableData copyWithCompanion(
    IncomeOverridesTableCompanion data,
  ) {
    return IncomeOverridesTableData(
      cycleYear: data.cycleYear.present ? data.cycleYear.value : this.cycleYear,
      cycleMonth: data.cycleMonth.present
          ? data.cycleMonth.value
          : this.cycleMonth,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IncomeOverridesTableData(')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth, ')
          ..write('amountCents: $amountCents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cycleYear, cycleMonth, amountCents);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IncomeOverridesTableData &&
          other.cycleYear == this.cycleYear &&
          other.cycleMonth == this.cycleMonth &&
          other.amountCents == this.amountCents);
}

class IncomeOverridesTableCompanion
    extends UpdateCompanion<IncomeOverridesTableData> {
  final Value<int> cycleYear;
  final Value<int> cycleMonth;
  final Value<int> amountCents;
  final Value<int> rowid;
  const IncomeOverridesTableCompanion({
    this.cycleYear = const Value.absent(),
    this.cycleMonth = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IncomeOverridesTableCompanion.insert({
    required int cycleYear,
    required int cycleMonth,
    required int amountCents,
    this.rowid = const Value.absent(),
  }) : cycleYear = Value(cycleYear),
       cycleMonth = Value(cycleMonth),
       amountCents = Value(amountCents);
  static Insertable<IncomeOverridesTableData> custom({
    Expression<int>? cycleYear,
    Expression<int>? cycleMonth,
    Expression<int>? amountCents,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cycleYear != null) 'cycle_year': cycleYear,
      if (cycleMonth != null) 'cycle_month': cycleMonth,
      if (amountCents != null) 'amount_cents': amountCents,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IncomeOverridesTableCompanion copyWith({
    Value<int>? cycleYear,
    Value<int>? cycleMonth,
    Value<int>? amountCents,
    Value<int>? rowid,
  }) {
    return IncomeOverridesTableCompanion(
      cycleYear: cycleYear ?? this.cycleYear,
      cycleMonth: cycleMonth ?? this.cycleMonth,
      amountCents: amountCents ?? this.amountCents,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cycleYear.present) {
      map['cycle_year'] = Variable<int>(cycleYear.value);
    }
    if (cycleMonth.present) {
      map['cycle_month'] = Variable<int>(cycleMonth.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IncomeOverridesTableCompanion(')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth, ')
          ..write('amountCents: $amountCents, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InvoicePaymentsTableTable extends InvoicePaymentsTable
    with TableInfo<$InvoicePaymentsTableTable, InvoicePaymentsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InvoicePaymentsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<int> cardId = GeneratedColumn<int>(
    'card_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES credit_cards_table (id)',
    ),
  );
  static const VerificationMeta _cycleYearMeta = const VerificationMeta(
    'cycleYear',
  );
  @override
  late final GeneratedColumn<int> cycleYear = GeneratedColumn<int>(
    'cycle_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleMonthMeta = const VerificationMeta(
    'cycleMonth',
  );
  @override
  late final GeneratedColumn<int> cycleMonth = GeneratedColumn<int>(
    'cycle_month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [cardId, cycleYear, cycleMonth];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'invoice_payments_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<InvoicePaymentsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('card_id')) {
      context.handle(
        _cardIdMeta,
        cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('cycle_year')) {
      context.handle(
        _cycleYearMeta,
        cycleYear.isAcceptableOrUnknown(data['cycle_year']!, _cycleYearMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleYearMeta);
    }
    if (data.containsKey('cycle_month')) {
      context.handle(
        _cycleMonthMeta,
        cycleMonth.isAcceptableOrUnknown(data['cycle_month']!, _cycleMonthMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMonthMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cardId, cycleYear, cycleMonth};
  @override
  InvoicePaymentsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InvoicePaymentsTableData(
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}card_id'],
      )!,
      cycleYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_year'],
      )!,
      cycleMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_month'],
      )!,
    );
  }

  @override
  $InvoicePaymentsTableTable createAlias(String alias) {
    return $InvoicePaymentsTableTable(attachedDatabase, alias);
  }
}

class InvoicePaymentsTableData extends DataClass
    implements Insertable<InvoicePaymentsTableData> {
  final int cardId;
  final int cycleYear;
  final int cycleMonth;
  const InvoicePaymentsTableData({
    required this.cardId,
    required this.cycleYear,
    required this.cycleMonth,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['card_id'] = Variable<int>(cardId);
    map['cycle_year'] = Variable<int>(cycleYear);
    map['cycle_month'] = Variable<int>(cycleMonth);
    return map;
  }

  InvoicePaymentsTableCompanion toCompanion(bool nullToAbsent) {
    return InvoicePaymentsTableCompanion(
      cardId: Value(cardId),
      cycleYear: Value(cycleYear),
      cycleMonth: Value(cycleMonth),
    );
  }

  factory InvoicePaymentsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InvoicePaymentsTableData(
      cardId: serializer.fromJson<int>(json['cardId']),
      cycleYear: serializer.fromJson<int>(json['cycleYear']),
      cycleMonth: serializer.fromJson<int>(json['cycleMonth']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cardId': serializer.toJson<int>(cardId),
      'cycleYear': serializer.toJson<int>(cycleYear),
      'cycleMonth': serializer.toJson<int>(cycleMonth),
    };
  }

  InvoicePaymentsTableData copyWith({
    int? cardId,
    int? cycleYear,
    int? cycleMonth,
  }) => InvoicePaymentsTableData(
    cardId: cardId ?? this.cardId,
    cycleYear: cycleYear ?? this.cycleYear,
    cycleMonth: cycleMonth ?? this.cycleMonth,
  );
  InvoicePaymentsTableData copyWithCompanion(
    InvoicePaymentsTableCompanion data,
  ) {
    return InvoicePaymentsTableData(
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      cycleYear: data.cycleYear.present ? data.cycleYear.value : this.cycleYear,
      cycleMonth: data.cycleMonth.present
          ? data.cycleMonth.value
          : this.cycleMonth,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InvoicePaymentsTableData(')
          ..write('cardId: $cardId, ')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cardId, cycleYear, cycleMonth);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InvoicePaymentsTableData &&
          other.cardId == this.cardId &&
          other.cycleYear == this.cycleYear &&
          other.cycleMonth == this.cycleMonth);
}

class InvoicePaymentsTableCompanion
    extends UpdateCompanion<InvoicePaymentsTableData> {
  final Value<int> cardId;
  final Value<int> cycleYear;
  final Value<int> cycleMonth;
  final Value<int> rowid;
  const InvoicePaymentsTableCompanion({
    this.cardId = const Value.absent(),
    this.cycleYear = const Value.absent(),
    this.cycleMonth = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InvoicePaymentsTableCompanion.insert({
    required int cardId,
    required int cycleYear,
    required int cycleMonth,
    this.rowid = const Value.absent(),
  }) : cardId = Value(cardId),
       cycleYear = Value(cycleYear),
       cycleMonth = Value(cycleMonth);
  static Insertable<InvoicePaymentsTableData> custom({
    Expression<int>? cardId,
    Expression<int>? cycleYear,
    Expression<int>? cycleMonth,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cardId != null) 'card_id': cardId,
      if (cycleYear != null) 'cycle_year': cycleYear,
      if (cycleMonth != null) 'cycle_month': cycleMonth,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InvoicePaymentsTableCompanion copyWith({
    Value<int>? cardId,
    Value<int>? cycleYear,
    Value<int>? cycleMonth,
    Value<int>? rowid,
  }) {
    return InvoicePaymentsTableCompanion(
      cardId: cardId ?? this.cardId,
      cycleYear: cycleYear ?? this.cycleYear,
      cycleMonth: cycleMonth ?? this.cycleMonth,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cardId.present) {
      map['card_id'] = Variable<int>(cardId.value);
    }
    if (cycleYear.present) {
      map['cycle_year'] = Variable<int>(cycleYear.value);
    }
    if (cycleMonth.present) {
      map['cycle_month'] = Variable<int>(cycleMonth.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InvoicePaymentsTableCompanion(')
          ..write('cardId: $cardId, ')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReceivableSettlementsTableTable extends ReceivableSettlementsTable
    with
        TableInfo<
          $ReceivableSettlementsTableTable,
          ReceivableSettlementsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReceivableSettlementsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<int> personId = GeneratedColumn<int>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES persons_table (id)',
    ),
  );
  static const VerificationMeta _cycleYearMeta = const VerificationMeta(
    'cycleYear',
  );
  @override
  late final GeneratedColumn<int> cycleYear = GeneratedColumn<int>(
    'cycle_year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleMonthMeta = const VerificationMeta(
    'cycleMonth',
  );
  @override
  late final GeneratedColumn<int> cycleMonth = GeneratedColumn<int>(
    'cycle_month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [personId, cycleYear, cycleMonth];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'receivable_settlements_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReceivableSettlementsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('cycle_year')) {
      context.handle(
        _cycleYearMeta,
        cycleYear.isAcceptableOrUnknown(data['cycle_year']!, _cycleYearMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleYearMeta);
    }
    if (data.containsKey('cycle_month')) {
      context.handle(
        _cycleMonthMeta,
        cycleMonth.isAcceptableOrUnknown(data['cycle_month']!, _cycleMonthMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleMonthMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {personId, cycleYear, cycleMonth};
  @override
  ReceivableSettlementsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReceivableSettlementsTableData(
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}person_id'],
      )!,
      cycleYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_year'],
      )!,
      cycleMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_month'],
      )!,
    );
  }

  @override
  $ReceivableSettlementsTableTable createAlias(String alias) {
    return $ReceivableSettlementsTableTable(attachedDatabase, alias);
  }
}

class ReceivableSettlementsTableData extends DataClass
    implements Insertable<ReceivableSettlementsTableData> {
  final int personId;
  final int cycleYear;
  final int cycleMonth;
  const ReceivableSettlementsTableData({
    required this.personId,
    required this.cycleYear,
    required this.cycleMonth,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['person_id'] = Variable<int>(personId);
    map['cycle_year'] = Variable<int>(cycleYear);
    map['cycle_month'] = Variable<int>(cycleMonth);
    return map;
  }

  ReceivableSettlementsTableCompanion toCompanion(bool nullToAbsent) {
    return ReceivableSettlementsTableCompanion(
      personId: Value(personId),
      cycleYear: Value(cycleYear),
      cycleMonth: Value(cycleMonth),
    );
  }

  factory ReceivableSettlementsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReceivableSettlementsTableData(
      personId: serializer.fromJson<int>(json['personId']),
      cycleYear: serializer.fromJson<int>(json['cycleYear']),
      cycleMonth: serializer.fromJson<int>(json['cycleMonth']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'personId': serializer.toJson<int>(personId),
      'cycleYear': serializer.toJson<int>(cycleYear),
      'cycleMonth': serializer.toJson<int>(cycleMonth),
    };
  }

  ReceivableSettlementsTableData copyWith({
    int? personId,
    int? cycleYear,
    int? cycleMonth,
  }) => ReceivableSettlementsTableData(
    personId: personId ?? this.personId,
    cycleYear: cycleYear ?? this.cycleYear,
    cycleMonth: cycleMonth ?? this.cycleMonth,
  );
  ReceivableSettlementsTableData copyWithCompanion(
    ReceivableSettlementsTableCompanion data,
  ) {
    return ReceivableSettlementsTableData(
      personId: data.personId.present ? data.personId.value : this.personId,
      cycleYear: data.cycleYear.present ? data.cycleYear.value : this.cycleYear,
      cycleMonth: data.cycleMonth.present
          ? data.cycleMonth.value
          : this.cycleMonth,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReceivableSettlementsTableData(')
          ..write('personId: $personId, ')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(personId, cycleYear, cycleMonth);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReceivableSettlementsTableData &&
          other.personId == this.personId &&
          other.cycleYear == this.cycleYear &&
          other.cycleMonth == this.cycleMonth);
}

class ReceivableSettlementsTableCompanion
    extends UpdateCompanion<ReceivableSettlementsTableData> {
  final Value<int> personId;
  final Value<int> cycleYear;
  final Value<int> cycleMonth;
  final Value<int> rowid;
  const ReceivableSettlementsTableCompanion({
    this.personId = const Value.absent(),
    this.cycleYear = const Value.absent(),
    this.cycleMonth = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReceivableSettlementsTableCompanion.insert({
    required int personId,
    required int cycleYear,
    required int cycleMonth,
    this.rowid = const Value.absent(),
  }) : personId = Value(personId),
       cycleYear = Value(cycleYear),
       cycleMonth = Value(cycleMonth);
  static Insertable<ReceivableSettlementsTableData> custom({
    Expression<int>? personId,
    Expression<int>? cycleYear,
    Expression<int>? cycleMonth,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (personId != null) 'person_id': personId,
      if (cycleYear != null) 'cycle_year': cycleYear,
      if (cycleMonth != null) 'cycle_month': cycleMonth,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReceivableSettlementsTableCompanion copyWith({
    Value<int>? personId,
    Value<int>? cycleYear,
    Value<int>? cycleMonth,
    Value<int>? rowid,
  }) {
    return ReceivableSettlementsTableCompanion(
      personId: personId ?? this.personId,
      cycleYear: cycleYear ?? this.cycleYear,
      cycleMonth: cycleMonth ?? this.cycleMonth,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (personId.present) {
      map['person_id'] = Variable<int>(personId.value);
    }
    if (cycleYear.present) {
      map['cycle_year'] = Variable<int>(cycleYear.value);
    }
    if (cycleMonth.present) {
      map['cycle_month'] = Variable<int>(cycleMonth.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReceivableSettlementsTableCompanion(')
          ..write('personId: $personId, ')
          ..write('cycleYear: $cycleYear, ')
          ..write('cycleMonth: $cycleMonth, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OverdueItemsTableTable extends OverdueItemsTable
    with TableInfo<$OverdueItemsTableTable, OverdueItemsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OverdueItemsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<int> personId = GeneratedColumn<int>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES persons_table (id)',
    ),
  );
  static const VerificationMeta _receivedAtMeta = const VerificationMeta(
    'receivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> receivedAt = GeneratedColumn<DateTime>(
    'received_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    description,
    amountCents,
    personId,
    receivedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'overdue_items_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<OverdueItemsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('received_at')) {
      context.handle(
        _receivedAtMeta,
        receivedAt.isAcceptableOrUnknown(data['received_at']!, _receivedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OverdueItemsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OverdueItemsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}person_id'],
      )!,
      receivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}received_at'],
      ),
    );
  }

  @override
  $OverdueItemsTableTable createAlias(String alias) {
    return $OverdueItemsTableTable(attachedDatabase, alias);
  }
}

class OverdueItemsTableData extends DataClass
    implements Insertable<OverdueItemsTableData> {
  final int id;
  final String description;
  final int amountCents;
  final int personId;
  final DateTime? receivedAt;
  const OverdueItemsTableData({
    required this.id,
    required this.description,
    required this.amountCents,
    required this.personId,
    this.receivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['description'] = Variable<String>(description);
    map['amount_cents'] = Variable<int>(amountCents);
    map['person_id'] = Variable<int>(personId);
    if (!nullToAbsent || receivedAt != null) {
      map['received_at'] = Variable<DateTime>(receivedAt);
    }
    return map;
  }

  OverdueItemsTableCompanion toCompanion(bool nullToAbsent) {
    return OverdueItemsTableCompanion(
      id: Value(id),
      description: Value(description),
      amountCents: Value(amountCents),
      personId: Value(personId),
      receivedAt: receivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(receivedAt),
    );
  }

  factory OverdueItemsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OverdueItemsTableData(
      id: serializer.fromJson<int>(json['id']),
      description: serializer.fromJson<String>(json['description']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      personId: serializer.fromJson<int>(json['personId']),
      receivedAt: serializer.fromJson<DateTime?>(json['receivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'description': serializer.toJson<String>(description),
      'amountCents': serializer.toJson<int>(amountCents),
      'personId': serializer.toJson<int>(personId),
      'receivedAt': serializer.toJson<DateTime?>(receivedAt),
    };
  }

  OverdueItemsTableData copyWith({
    int? id,
    String? description,
    int? amountCents,
    int? personId,
    Value<DateTime?> receivedAt = const Value.absent(),
  }) => OverdueItemsTableData(
    id: id ?? this.id,
    description: description ?? this.description,
    amountCents: amountCents ?? this.amountCents,
    personId: personId ?? this.personId,
    receivedAt: receivedAt.present ? receivedAt.value : this.receivedAt,
  );
  OverdueItemsTableData copyWithCompanion(OverdueItemsTableCompanion data) {
    return OverdueItemsTableData(
      id: data.id.present ? data.id.value : this.id,
      description: data.description.present
          ? data.description.value
          : this.description,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      personId: data.personId.present ? data.personId.value : this.personId,
      receivedAt: data.receivedAt.present
          ? data.receivedAt.value
          : this.receivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OverdueItemsTableData(')
          ..write('id: $id, ')
          ..write('description: $description, ')
          ..write('amountCents: $amountCents, ')
          ..write('personId: $personId, ')
          ..write('receivedAt: $receivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, description, amountCents, personId, receivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OverdueItemsTableData &&
          other.id == this.id &&
          other.description == this.description &&
          other.amountCents == this.amountCents &&
          other.personId == this.personId &&
          other.receivedAt == this.receivedAt);
}

class OverdueItemsTableCompanion
    extends UpdateCompanion<OverdueItemsTableData> {
  final Value<int> id;
  final Value<String> description;
  final Value<int> amountCents;
  final Value<int> personId;
  final Value<DateTime?> receivedAt;
  const OverdueItemsTableCompanion({
    this.id = const Value.absent(),
    this.description = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.personId = const Value.absent(),
    this.receivedAt = const Value.absent(),
  });
  OverdueItemsTableCompanion.insert({
    this.id = const Value.absent(),
    required String description,
    required int amountCents,
    required int personId,
    this.receivedAt = const Value.absent(),
  }) : description = Value(description),
       amountCents = Value(amountCents),
       personId = Value(personId);
  static Insertable<OverdueItemsTableData> custom({
    Expression<int>? id,
    Expression<String>? description,
    Expression<int>? amountCents,
    Expression<int>? personId,
    Expression<DateTime>? receivedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (description != null) 'description': description,
      if (amountCents != null) 'amount_cents': amountCents,
      if (personId != null) 'person_id': personId,
      if (receivedAt != null) 'received_at': receivedAt,
    });
  }

  OverdueItemsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? description,
    Value<int>? amountCents,
    Value<int>? personId,
    Value<DateTime?>? receivedAt,
  }) {
    return OverdueItemsTableCompanion(
      id: id ?? this.id,
      description: description ?? this.description,
      amountCents: amountCents ?? this.amountCents,
      personId: personId ?? this.personId,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<int>(personId.value);
    }
    if (receivedAt.present) {
      map['received_at'] = Variable<DateTime>(receivedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OverdueItemsTableCompanion(')
          ..write('id: $id, ')
          ..write('description: $description, ')
          ..write('amountCents: $amountCents, ')
          ..write('personId: $personId, ')
          ..write('receivedAt: $receivedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SettingsTableTable settingsTable = $SettingsTableTable(this);
  late final $CreditCardsTableTable creditCardsTable = $CreditCardsTableTable(
    this,
  );
  late final $AccountsTableTable accountsTable = $AccountsTableTable(this);
  late final $CategoriesTableTable categoriesTable = $CategoriesTableTable(
    this,
  );
  late final $PersonsTableTable personsTable = $PersonsTableTable(this);
  late final $TransactionsTableTable transactionsTable =
      $TransactionsTableTable(this);
  late final $InvoiceOverridesTableTable invoiceOverridesTable =
      $InvoiceOverridesTableTable(this);
  late final $RecurringTemplatesTableTable recurringTemplatesTable =
      $RecurringTemplatesTableTable(this);
  late final $RecurringOverridesTableTable recurringOverridesTable =
      $RecurringOverridesTableTable(this);
  late final $IncomeOverridesTableTable incomeOverridesTable =
      $IncomeOverridesTableTable(this);
  late final $InvoicePaymentsTableTable invoicePaymentsTable =
      $InvoicePaymentsTableTable(this);
  late final $ReceivableSettlementsTableTable receivableSettlementsTable =
      $ReceivableSettlementsTableTable(this);
  late final $OverdueItemsTableTable overdueItemsTable =
      $OverdueItemsTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    settingsTable,
    creditCardsTable,
    accountsTable,
    categoriesTable,
    personsTable,
    transactionsTable,
    invoiceOverridesTable,
    recurringTemplatesTable,
    recurringOverridesTable,
    incomeOverridesTable,
    invoicePaymentsTable,
    receivableSettlementsTable,
    overdueItemsTable,
  ];
}

typedef $$SettingsTableTableCreateCompanionBuilder =
    SettingsTableCompanion Function({
      Value<int> id,
      Value<int> payday,
      Value<int> reminderDaysBefore,
      Value<int> defaultIncomeCents,
      Value<bool> onboardingDone,
      Value<double> savingsTargetPct,
      Value<double> fixedCapPct,
      Value<double> dailyTargetPct,
      Value<int> milestoneMultiple,
      Value<int> goalMultiple,
      Value<int> investedBaseCents,
      Value<int?> investedAnchorYear,
      Value<int?> investedAnchorMonth,
    });
typedef $$SettingsTableTableUpdateCompanionBuilder =
    SettingsTableCompanion Function({
      Value<int> id,
      Value<int> payday,
      Value<int> reminderDaysBefore,
      Value<int> defaultIncomeCents,
      Value<bool> onboardingDone,
      Value<double> savingsTargetPct,
      Value<double> fixedCapPct,
      Value<double> dailyTargetPct,
      Value<int> milestoneMultiple,
      Value<int> goalMultiple,
      Value<int> investedBaseCents,
      Value<int?> investedAnchorYear,
      Value<int?> investedAnchorMonth,
    });

class $$SettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableFilterComposer({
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

  ColumnFilters<int> get payday => $composableBuilder(
    column: $table.payday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderDaysBefore => $composableBuilder(
    column: $table.reminderDaysBefore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultIncomeCents => $composableBuilder(
    column: $table.defaultIncomeCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get savingsTargetPct => $composableBuilder(
    column: $table.savingsTargetPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fixedCapPct => $composableBuilder(
    column: $table.fixedCapPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dailyTargetPct => $composableBuilder(
    column: $table.dailyTargetPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get milestoneMultiple => $composableBuilder(
    column: $table.milestoneMultiple,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get goalMultiple => $composableBuilder(
    column: $table.goalMultiple,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get investedBaseCents => $composableBuilder(
    column: $table.investedBaseCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get investedAnchorYear => $composableBuilder(
    column: $table.investedAnchorYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get investedAnchorMonth => $composableBuilder(
    column: $table.investedAnchorMonth,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableOrderingComposer({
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

  ColumnOrderings<int> get payday => $composableBuilder(
    column: $table.payday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderDaysBefore => $composableBuilder(
    column: $table.reminderDaysBefore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultIncomeCents => $composableBuilder(
    column: $table.defaultIncomeCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get savingsTargetPct => $composableBuilder(
    column: $table.savingsTargetPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fixedCapPct => $composableBuilder(
    column: $table.fixedCapPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dailyTargetPct => $composableBuilder(
    column: $table.dailyTargetPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get milestoneMultiple => $composableBuilder(
    column: $table.milestoneMultiple,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get goalMultiple => $composableBuilder(
    column: $table.goalMultiple,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get investedBaseCents => $composableBuilder(
    column: $table.investedBaseCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get investedAnchorYear => $composableBuilder(
    column: $table.investedAnchorYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get investedAnchorMonth => $composableBuilder(
    column: $table.investedAnchorMonth,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTableTable> {
  $$SettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get payday =>
      $composableBuilder(column: $table.payday, builder: (column) => column);

  GeneratedColumn<int> get reminderDaysBefore => $composableBuilder(
    column: $table.reminderDaysBefore,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultIncomeCents => $composableBuilder(
    column: $table.defaultIncomeCents,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get onboardingDone => $composableBuilder(
    column: $table.onboardingDone,
    builder: (column) => column,
  );

  GeneratedColumn<double> get savingsTargetPct => $composableBuilder(
    column: $table.savingsTargetPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fixedCapPct => $composableBuilder(
    column: $table.fixedCapPct,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dailyTargetPct => $composableBuilder(
    column: $table.dailyTargetPct,
    builder: (column) => column,
  );

  GeneratedColumn<int> get milestoneMultiple => $composableBuilder(
    column: $table.milestoneMultiple,
    builder: (column) => column,
  );

  GeneratedColumn<int> get goalMultiple => $composableBuilder(
    column: $table.goalMultiple,
    builder: (column) => column,
  );

  GeneratedColumn<int> get investedBaseCents => $composableBuilder(
    column: $table.investedBaseCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get investedAnchorYear => $composableBuilder(
    column: $table.investedAnchorYear,
    builder: (column) => column,
  );

  GeneratedColumn<int> get investedAnchorMonth => $composableBuilder(
    column: $table.investedAnchorMonth,
    builder: (column) => column,
  );
}

class $$SettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTableTable,
          SettingsTableData,
          $$SettingsTableTableFilterComposer,
          $$SettingsTableTableOrderingComposer,
          $$SettingsTableTableAnnotationComposer,
          $$SettingsTableTableCreateCompanionBuilder,
          $$SettingsTableTableUpdateCompanionBuilder,
          (
            SettingsTableData,
            BaseReferences<
              _$AppDatabase,
              $SettingsTableTable,
              SettingsTableData
            >,
          ),
          SettingsTableData,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableTableManager(_$AppDatabase db, $SettingsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> payday = const Value.absent(),
                Value<int> reminderDaysBefore = const Value.absent(),
                Value<int> defaultIncomeCents = const Value.absent(),
                Value<bool> onboardingDone = const Value.absent(),
                Value<double> savingsTargetPct = const Value.absent(),
                Value<double> fixedCapPct = const Value.absent(),
                Value<double> dailyTargetPct = const Value.absent(),
                Value<int> milestoneMultiple = const Value.absent(),
                Value<int> goalMultiple = const Value.absent(),
                Value<int> investedBaseCents = const Value.absent(),
                Value<int?> investedAnchorYear = const Value.absent(),
                Value<int?> investedAnchorMonth = const Value.absent(),
              }) => SettingsTableCompanion(
                id: id,
                payday: payday,
                reminderDaysBefore: reminderDaysBefore,
                defaultIncomeCents: defaultIncomeCents,
                onboardingDone: onboardingDone,
                savingsTargetPct: savingsTargetPct,
                fixedCapPct: fixedCapPct,
                dailyTargetPct: dailyTargetPct,
                milestoneMultiple: milestoneMultiple,
                goalMultiple: goalMultiple,
                investedBaseCents: investedBaseCents,
                investedAnchorYear: investedAnchorYear,
                investedAnchorMonth: investedAnchorMonth,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> payday = const Value.absent(),
                Value<int> reminderDaysBefore = const Value.absent(),
                Value<int> defaultIncomeCents = const Value.absent(),
                Value<bool> onboardingDone = const Value.absent(),
                Value<double> savingsTargetPct = const Value.absent(),
                Value<double> fixedCapPct = const Value.absent(),
                Value<double> dailyTargetPct = const Value.absent(),
                Value<int> milestoneMultiple = const Value.absent(),
                Value<int> goalMultiple = const Value.absent(),
                Value<int> investedBaseCents = const Value.absent(),
                Value<int?> investedAnchorYear = const Value.absent(),
                Value<int?> investedAnchorMonth = const Value.absent(),
              }) => SettingsTableCompanion.insert(
                id: id,
                payday: payday,
                reminderDaysBefore: reminderDaysBefore,
                defaultIncomeCents: defaultIncomeCents,
                onboardingDone: onboardingDone,
                savingsTargetPct: savingsTargetPct,
                fixedCapPct: fixedCapPct,
                dailyTargetPct: dailyTargetPct,
                milestoneMultiple: milestoneMultiple,
                goalMultiple: goalMultiple,
                investedBaseCents: investedBaseCents,
                investedAnchorYear: investedAnchorYear,
                investedAnchorMonth: investedAnchorMonth,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTableTable,
      SettingsTableData,
      $$SettingsTableTableFilterComposer,
      $$SettingsTableTableOrderingComposer,
      $$SettingsTableTableAnnotationComposer,
      $$SettingsTableTableCreateCompanionBuilder,
      $$SettingsTableTableUpdateCompanionBuilder,
      (
        SettingsTableData,
        BaseReferences<_$AppDatabase, $SettingsTableTable, SettingsTableData>,
      ),
      SettingsTableData,
      PrefetchHooks Function()
    >;
typedef $$CreditCardsTableTableCreateCompanionBuilder =
    CreditCardsTableCompanion Function({
      Value<int> id,
      required String name,
      required int closingDay,
      required int dueDay,
    });
typedef $$CreditCardsTableTableUpdateCompanionBuilder =
    CreditCardsTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> closingDay,
      Value<int> dueDay,
    });

final class $$CreditCardsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CreditCardsTableTable,
          CreditCardsTableData
        > {
  $$CreditCardsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $InvoiceOverridesTableTable,
    List<InvoiceOverridesTableData>
  >
  _invoiceOverridesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.invoiceOverridesTable,
        aliasName: $_aliasNameGenerator(
          db.creditCardsTable.id,
          db.invoiceOverridesTable.cardId,
        ),
      );

  $$InvoiceOverridesTableTableProcessedTableManager
  get invoiceOverridesTableRefs {
    final manager = $$InvoiceOverridesTableTableTableManager(
      $_db,
      $_db.invoiceOverridesTable,
    ).filter((f) => f.cardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _invoiceOverridesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $InvoicePaymentsTableTable,
    List<InvoicePaymentsTableData>
  >
  _invoicePaymentsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.invoicePaymentsTable,
        aliasName: $_aliasNameGenerator(
          db.creditCardsTable.id,
          db.invoicePaymentsTable.cardId,
        ),
      );

  $$InvoicePaymentsTableTableProcessedTableManager
  get invoicePaymentsTableRefs {
    final manager = $$InvoicePaymentsTableTableTableManager(
      $_db,
      $_db.invoicePaymentsTable,
    ).filter((f) => f.cardId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _invoicePaymentsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CreditCardsTableTableFilterComposer
    extends Composer<_$AppDatabase, $CreditCardsTableTable> {
  $$CreditCardsTableTableFilterComposer({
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

  ColumnFilters<int> get closingDay => $composableBuilder(
    column: $table.closingDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueDay => $composableBuilder(
    column: $table.dueDay,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> invoiceOverridesTableRefs(
    Expression<bool> Function($$InvoiceOverridesTableTableFilterComposer f) f,
  ) {
    final $$InvoiceOverridesTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.invoiceOverridesTable,
          getReferencedColumn: (t) => t.cardId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InvoiceOverridesTableTableFilterComposer(
                $db: $db,
                $table: $db.invoiceOverridesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> invoicePaymentsTableRefs(
    Expression<bool> Function($$InvoicePaymentsTableTableFilterComposer f) f,
  ) {
    final $$InvoicePaymentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.invoicePaymentsTable,
      getReferencedColumn: (t) => t.cardId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InvoicePaymentsTableTableFilterComposer(
            $db: $db,
            $table: $db.invoicePaymentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CreditCardsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CreditCardsTableTable> {
  $$CreditCardsTableTableOrderingComposer({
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

  ColumnOrderings<int> get closingDay => $composableBuilder(
    column: $table.closingDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueDay => $composableBuilder(
    column: $table.dueDay,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CreditCardsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CreditCardsTableTable> {
  $$CreditCardsTableTableAnnotationComposer({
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

  GeneratedColumn<int> get closingDay => $composableBuilder(
    column: $table.closingDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dueDay =>
      $composableBuilder(column: $table.dueDay, builder: (column) => column);

  Expression<T> invoiceOverridesTableRefs<T extends Object>(
    Expression<T> Function($$InvoiceOverridesTableTableAnnotationComposer a) f,
  ) {
    final $$InvoiceOverridesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.invoiceOverridesTable,
          getReferencedColumn: (t) => t.cardId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InvoiceOverridesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.invoiceOverridesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> invoicePaymentsTableRefs<T extends Object>(
    Expression<T> Function($$InvoicePaymentsTableTableAnnotationComposer a) f,
  ) {
    final $$InvoicePaymentsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.invoicePaymentsTable,
          getReferencedColumn: (t) => t.cardId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$InvoicePaymentsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.invoicePaymentsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CreditCardsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CreditCardsTableTable,
          CreditCardsTableData,
          $$CreditCardsTableTableFilterComposer,
          $$CreditCardsTableTableOrderingComposer,
          $$CreditCardsTableTableAnnotationComposer,
          $$CreditCardsTableTableCreateCompanionBuilder,
          $$CreditCardsTableTableUpdateCompanionBuilder,
          (CreditCardsTableData, $$CreditCardsTableTableReferences),
          CreditCardsTableData,
          PrefetchHooks Function({
            bool invoiceOverridesTableRefs,
            bool invoicePaymentsTableRefs,
          })
        > {
  $$CreditCardsTableTableTableManager(
    _$AppDatabase db,
    $CreditCardsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CreditCardsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CreditCardsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CreditCardsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> closingDay = const Value.absent(),
                Value<int> dueDay = const Value.absent(),
              }) => CreditCardsTableCompanion(
                id: id,
                name: name,
                closingDay: closingDay,
                dueDay: dueDay,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int closingDay,
                required int dueDay,
              }) => CreditCardsTableCompanion.insert(
                id: id,
                name: name,
                closingDay: closingDay,
                dueDay: dueDay,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CreditCardsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                invoiceOverridesTableRefs = false,
                invoicePaymentsTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (invoiceOverridesTableRefs) db.invoiceOverridesTable,
                    if (invoicePaymentsTableRefs) db.invoicePaymentsTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (invoiceOverridesTableRefs)
                        await $_getPrefetchedData<
                          CreditCardsTableData,
                          $CreditCardsTableTable,
                          InvoiceOverridesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$CreditCardsTableTableReferences
                              ._invoiceOverridesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CreditCardsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).invoiceOverridesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cardId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (invoicePaymentsTableRefs)
                        await $_getPrefetchedData<
                          CreditCardsTableData,
                          $CreditCardsTableTable,
                          InvoicePaymentsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$CreditCardsTableTableReferences
                              ._invoicePaymentsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CreditCardsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).invoicePaymentsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.cardId == item.id,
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

typedef $$CreditCardsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CreditCardsTableTable,
      CreditCardsTableData,
      $$CreditCardsTableTableFilterComposer,
      $$CreditCardsTableTableOrderingComposer,
      $$CreditCardsTableTableAnnotationComposer,
      $$CreditCardsTableTableCreateCompanionBuilder,
      $$CreditCardsTableTableUpdateCompanionBuilder,
      (CreditCardsTableData, $$CreditCardsTableTableReferences),
      CreditCardsTableData,
      PrefetchHooks Function({
        bool invoiceOverridesTableRefs,
        bool invoicePaymentsTableRefs,
      })
    >;
typedef $$AccountsTableTableCreateCompanionBuilder =
    AccountsTableCompanion Function({Value<int> id, required String name});
typedef $$AccountsTableTableUpdateCompanionBuilder =
    AccountsTableCompanion Function({Value<int> id, Value<String> name});

class $$AccountsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AccountsTableTable> {
  $$AccountsTableTableFilterComposer({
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
}

class $$AccountsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AccountsTableTable> {
  $$AccountsTableTableOrderingComposer({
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
}

class $$AccountsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AccountsTableTable> {
  $$AccountsTableTableAnnotationComposer({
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
}

class $$AccountsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AccountsTableTable,
          AccountsTableData,
          $$AccountsTableTableFilterComposer,
          $$AccountsTableTableOrderingComposer,
          $$AccountsTableTableAnnotationComposer,
          $$AccountsTableTableCreateCompanionBuilder,
          $$AccountsTableTableUpdateCompanionBuilder,
          (
            AccountsTableData,
            BaseReferences<
              _$AppDatabase,
              $AccountsTableTable,
              AccountsTableData
            >,
          ),
          AccountsTableData,
          PrefetchHooks Function()
        > {
  $$AccountsTableTableTableManager(_$AppDatabase db, $AccountsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AccountsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AccountsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AccountsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => AccountsTableCompanion(id: id, name: name),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String name}) =>
                  AccountsTableCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AccountsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AccountsTableTable,
      AccountsTableData,
      $$AccountsTableTableFilterComposer,
      $$AccountsTableTableOrderingComposer,
      $$AccountsTableTableAnnotationComposer,
      $$AccountsTableTableCreateCompanionBuilder,
      $$AccountsTableTableUpdateCompanionBuilder,
      (
        AccountsTableData,
        BaseReferences<_$AppDatabase, $AccountsTableTable, AccountsTableData>,
      ),
      AccountsTableData,
      PrefetchHooks Function()
    >;
typedef $$CategoriesTableTableCreateCompanionBuilder =
    CategoriesTableCompanion Function({Value<int> id, required String name});
typedef $$CategoriesTableTableUpdateCompanionBuilder =
    CategoriesTableCompanion Function({Value<int> id, Value<String> name});

final class $$CategoriesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CategoriesTableTable,
          CategoriesTableData
        > {
  $$CategoriesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $TransactionsTableTable,
    List<TransactionsTableData>
  >
  _transactionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transactionsTable,
        aliasName: $_aliasNameGenerator(
          db.categoriesTable.id,
          db.transactionsTable.categoryId,
        ),
      );

  $$TransactionsTableTableProcessedTableManager get transactionsTableRefs {
    final manager = $$TransactionsTableTableTableManager(
      $_db,
      $_db.transactionsTable,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transactionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $RecurringTemplatesTableTable,
    List<RecurringTemplatesTableData>
  >
  _recurringTemplatesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recurringTemplatesTable,
        aliasName: $_aliasNameGenerator(
          db.categoriesTable.id,
          db.recurringTemplatesTable.categoryId,
        ),
      );

  $$RecurringTemplatesTableTableProcessedTableManager
  get recurringTemplatesTableRefs {
    final manager = $$RecurringTemplatesTableTableTableManager(
      $_db,
      $_db.recurringTemplatesTable,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recurringTemplatesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTableTable> {
  $$CategoriesTableTableFilterComposer({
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

  Expression<bool> transactionsTableRefs(
    Expression<bool> Function($$TransactionsTableTableFilterComposer f) f,
  ) {
    final $$TransactionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactionsTable,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableTableFilterComposer(
            $db: $db,
            $table: $db.transactionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recurringTemplatesTableRefs(
    Expression<bool> Function($$RecurringTemplatesTableTableFilterComposer f) f,
  ) {
    final $$RecurringTemplatesTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recurringTemplatesTable,
          getReferencedColumn: (t) => t.categoryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecurringTemplatesTableTableFilterComposer(
                $db: $db,
                $table: $db.recurringTemplatesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CategoriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTableTable> {
  $$CategoriesTableTableOrderingComposer({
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
}

class $$CategoriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTableTable> {
  $$CategoriesTableTableAnnotationComposer({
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

  Expression<T> transactionsTableRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionsTable,
          getReferencedColumn: (t) => t.categoryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> recurringTemplatesTableRefs<T extends Object>(
    Expression<T> Function($$RecurringTemplatesTableTableAnnotationComposer a)
    f,
  ) {
    final $$RecurringTemplatesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recurringTemplatesTable,
          getReferencedColumn: (t) => t.categoryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecurringTemplatesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.recurringTemplatesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CategoriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTableTable,
          CategoriesTableData,
          $$CategoriesTableTableFilterComposer,
          $$CategoriesTableTableOrderingComposer,
          $$CategoriesTableTableAnnotationComposer,
          $$CategoriesTableTableCreateCompanionBuilder,
          $$CategoriesTableTableUpdateCompanionBuilder,
          (CategoriesTableData, $$CategoriesTableTableReferences),
          CategoriesTableData,
          PrefetchHooks Function({
            bool transactionsTableRefs,
            bool recurringTemplatesTableRefs,
          })
        > {
  $$CategoriesTableTableTableManager(
    _$AppDatabase db,
    $CategoriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
              }) => CategoriesTableCompanion(id: id, name: name),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String name}) =>
                  CategoriesTableCompanion.insert(id: id, name: name),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoriesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transactionsTableRefs = false,
                recurringTemplatesTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionsTableRefs) db.transactionsTable,
                    if (recurringTemplatesTableRefs) db.recurringTemplatesTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionsTableRefs)
                        await $_getPrefetchedData<
                          CategoriesTableData,
                          $CategoriesTableTable,
                          TransactionsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableTableReferences
                              ._transactionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.categoryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (recurringTemplatesTableRefs)
                        await $_getPrefetchedData<
                          CategoriesTableData,
                          $CategoriesTableTable,
                          RecurringTemplatesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableTableReferences
                              ._recurringTemplatesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).recurringTemplatesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.categoryId == item.id,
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

typedef $$CategoriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTableTable,
      CategoriesTableData,
      $$CategoriesTableTableFilterComposer,
      $$CategoriesTableTableOrderingComposer,
      $$CategoriesTableTableAnnotationComposer,
      $$CategoriesTableTableCreateCompanionBuilder,
      $$CategoriesTableTableUpdateCompanionBuilder,
      (CategoriesTableData, $$CategoriesTableTableReferences),
      CategoriesTableData,
      PrefetchHooks Function({
        bool transactionsTableRefs,
        bool recurringTemplatesTableRefs,
      })
    >;
typedef $$PersonsTableTableCreateCompanionBuilder =
    PersonsTableCompanion Function({
      Value<int> id,
      required String name,
      Value<bool> isSelf,
    });
typedef $$PersonsTableTableUpdateCompanionBuilder =
    PersonsTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<bool> isSelf,
    });

final class $$PersonsTableTableReferences
    extends
        BaseReferences<_$AppDatabase, $PersonsTableTable, PersonsTableData> {
  $$PersonsTableTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $TransactionsTableTable,
    List<TransactionsTableData>
  >
  _transactionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.transactionsTable,
        aliasName: $_aliasNameGenerator(
          db.personsTable.id,
          db.transactionsTable.personId,
        ),
      );

  $$TransactionsTableTableProcessedTableManager get transactionsTableRefs {
    final manager = $$TransactionsTableTableTableManager(
      $_db,
      $_db.transactionsTable,
    ).filter((f) => f.personId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _transactionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $RecurringTemplatesTableTable,
    List<RecurringTemplatesTableData>
  >
  _recurringTemplatesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recurringTemplatesTable,
        aliasName: $_aliasNameGenerator(
          db.personsTable.id,
          db.recurringTemplatesTable.personId,
        ),
      );

  $$RecurringTemplatesTableTableProcessedTableManager
  get recurringTemplatesTableRefs {
    final manager = $$RecurringTemplatesTableTableTableManager(
      $_db,
      $_db.recurringTemplatesTable,
    ).filter((f) => f.personId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recurringTemplatesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ReceivableSettlementsTableTable,
    List<ReceivableSettlementsTableData>
  >
  _receivableSettlementsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.receivableSettlementsTable,
        aliasName: $_aliasNameGenerator(
          db.personsTable.id,
          db.receivableSettlementsTable.personId,
        ),
      );

  $$ReceivableSettlementsTableTableProcessedTableManager
  get receivableSettlementsTableRefs {
    final manager = $$ReceivableSettlementsTableTableTableManager(
      $_db,
      $_db.receivableSettlementsTable,
    ).filter((f) => f.personId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _receivableSettlementsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $OverdueItemsTableTable,
    List<OverdueItemsTableData>
  >
  _overdueItemsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.overdueItemsTable,
        aliasName: $_aliasNameGenerator(
          db.personsTable.id,
          db.overdueItemsTable.personId,
        ),
      );

  $$OverdueItemsTableTableProcessedTableManager get overdueItemsTableRefs {
    final manager = $$OverdueItemsTableTableTableManager(
      $_db,
      $_db.overdueItemsTable,
    ).filter((f) => f.personId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _overdueItemsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PersonsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PersonsTableTable> {
  $$PersonsTableTableFilterComposer({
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

  ColumnFilters<bool> get isSelf => $composableBuilder(
    column: $table.isSelf,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionsTableRefs(
    Expression<bool> Function($$TransactionsTableTableFilterComposer f) f,
  ) {
    final $$TransactionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactionsTable,
      getReferencedColumn: (t) => t.personId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableTableFilterComposer(
            $db: $db,
            $table: $db.transactionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recurringTemplatesTableRefs(
    Expression<bool> Function($$RecurringTemplatesTableTableFilterComposer f) f,
  ) {
    final $$RecurringTemplatesTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recurringTemplatesTable,
          getReferencedColumn: (t) => t.personId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecurringTemplatesTableTableFilterComposer(
                $db: $db,
                $table: $db.recurringTemplatesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> receivableSettlementsTableRefs(
    Expression<bool> Function($$ReceivableSettlementsTableTableFilterComposer f)
    f,
  ) {
    final $$ReceivableSettlementsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.receivableSettlementsTable,
          getReferencedColumn: (t) => t.personId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReceivableSettlementsTableTableFilterComposer(
                $db: $db,
                $table: $db.receivableSettlementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> overdueItemsTableRefs(
    Expression<bool> Function($$OverdueItemsTableTableFilterComposer f) f,
  ) {
    final $$OverdueItemsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.overdueItemsTable,
      getReferencedColumn: (t) => t.personId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OverdueItemsTableTableFilterComposer(
            $db: $db,
            $table: $db.overdueItemsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PersonsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PersonsTableTable> {
  $$PersonsTableTableOrderingComposer({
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

  ColumnOrderings<bool> get isSelf => $composableBuilder(
    column: $table.isSelf,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PersonsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PersonsTableTable> {
  $$PersonsTableTableAnnotationComposer({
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

  GeneratedColumn<bool> get isSelf =>
      $composableBuilder(column: $table.isSelf, builder: (column) => column);

  Expression<T> transactionsTableRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.transactionsTable,
          getReferencedColumn: (t) => t.personId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TransactionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.transactionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> recurringTemplatesTableRefs<T extends Object>(
    Expression<T> Function($$RecurringTemplatesTableTableAnnotationComposer a)
    f,
  ) {
    final $$RecurringTemplatesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recurringTemplatesTable,
          getReferencedColumn: (t) => t.personId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecurringTemplatesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.recurringTemplatesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> receivableSettlementsTableRefs<T extends Object>(
    Expression<T> Function(
      $$ReceivableSettlementsTableTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ReceivableSettlementsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.receivableSettlementsTable,
          getReferencedColumn: (t) => t.personId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReceivableSettlementsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.receivableSettlementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> overdueItemsTableRefs<T extends Object>(
    Expression<T> Function($$OverdueItemsTableTableAnnotationComposer a) f,
  ) {
    final $$OverdueItemsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.overdueItemsTable,
          getReferencedColumn: (t) => t.personId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$OverdueItemsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.overdueItemsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PersonsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PersonsTableTable,
          PersonsTableData,
          $$PersonsTableTableFilterComposer,
          $$PersonsTableTableOrderingComposer,
          $$PersonsTableTableAnnotationComposer,
          $$PersonsTableTableCreateCompanionBuilder,
          $$PersonsTableTableUpdateCompanionBuilder,
          (PersonsTableData, $$PersonsTableTableReferences),
          PersonsTableData,
          PrefetchHooks Function({
            bool transactionsTableRefs,
            bool recurringTemplatesTableRefs,
            bool receivableSettlementsTableRefs,
            bool overdueItemsTableRefs,
          })
        > {
  $$PersonsTableTableTableManager(_$AppDatabase db, $PersonsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PersonsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PersonsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PersonsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isSelf = const Value.absent(),
              }) => PersonsTableCompanion(id: id, name: name, isSelf: isSelf),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<bool> isSelf = const Value.absent(),
              }) => PersonsTableCompanion.insert(
                id: id,
                name: name,
                isSelf: isSelf,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PersonsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                transactionsTableRefs = false,
                recurringTemplatesTableRefs = false,
                receivableSettlementsTableRefs = false,
                overdueItemsTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (transactionsTableRefs) db.transactionsTable,
                    if (recurringTemplatesTableRefs) db.recurringTemplatesTable,
                    if (receivableSettlementsTableRefs)
                      db.receivableSettlementsTable,
                    if (overdueItemsTableRefs) db.overdueItemsTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (transactionsTableRefs)
                        await $_getPrefetchedData<
                          PersonsTableData,
                          $PersonsTableTable,
                          TransactionsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$PersonsTableTableReferences
                              ._transactionsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PersonsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).transactionsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.personId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (recurringTemplatesTableRefs)
                        await $_getPrefetchedData<
                          PersonsTableData,
                          $PersonsTableTable,
                          RecurringTemplatesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$PersonsTableTableReferences
                              ._recurringTemplatesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PersonsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).recurringTemplatesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.personId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (receivableSettlementsTableRefs)
                        await $_getPrefetchedData<
                          PersonsTableData,
                          $PersonsTableTable,
                          ReceivableSettlementsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$PersonsTableTableReferences
                              ._receivableSettlementsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PersonsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).receivableSettlementsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.personId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (overdueItemsTableRefs)
                        await $_getPrefetchedData<
                          PersonsTableData,
                          $PersonsTableTable,
                          OverdueItemsTableData
                        >(
                          currentTable: table,
                          referencedTable: $$PersonsTableTableReferences
                              ._overdueItemsTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PersonsTableTableReferences(
                                db,
                                table,
                                p0,
                              ).overdueItemsTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.personId == item.id,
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

typedef $$PersonsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PersonsTableTable,
      PersonsTableData,
      $$PersonsTableTableFilterComposer,
      $$PersonsTableTableOrderingComposer,
      $$PersonsTableTableAnnotationComposer,
      $$PersonsTableTableCreateCompanionBuilder,
      $$PersonsTableTableUpdateCompanionBuilder,
      (PersonsTableData, $$PersonsTableTableReferences),
      PersonsTableData,
      PrefetchHooks Function({
        bool transactionsTableRefs,
        bool recurringTemplatesTableRefs,
        bool receivableSettlementsTableRefs,
        bool overdueItemsTableRefs,
      })
    >;
typedef $$TransactionsTableTableCreateCompanionBuilder =
    TransactionsTableCompanion Function({
      Value<int> id,
      required int amountCents,
      required int sourceType,
      required int sourceId,
      required int categoryId,
      Value<String> description,
      required int personId,
      required DateTime date,
      Value<int> installmentCount,
      Value<bool> isSavings,
      Value<bool> savingsCountsToGoal,
    });
typedef $$TransactionsTableTableUpdateCompanionBuilder =
    TransactionsTableCompanion Function({
      Value<int> id,
      Value<int> amountCents,
      Value<int> sourceType,
      Value<int> sourceId,
      Value<int> categoryId,
      Value<String> description,
      Value<int> personId,
      Value<DateTime> date,
      Value<int> installmentCount,
      Value<bool> isSavings,
      Value<bool> savingsCountsToGoal,
    });

final class $$TransactionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TransactionsTableTable,
          TransactionsTableData
        > {
  $$TransactionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CategoriesTableTable _categoryIdTable(_$AppDatabase db) =>
      db.categoriesTable.createAlias(
        $_aliasNameGenerator(
          db.transactionsTable.categoryId,
          db.categoriesTable.id,
        ),
      );

  $$CategoriesTableTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableTableManager(
      $_db,
      $_db.categoriesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PersonsTableTable _personIdTable(_$AppDatabase db) =>
      db.personsTable.createAlias(
        $_aliasNameGenerator(db.transactionsTable.personId, db.personsTable.id),
      );

  $$PersonsTableTableProcessedTableManager get personId {
    final $_column = $_itemColumn<int>('person_id')!;

    final manager = $$PersonsTableTableTableManager(
      $_db,
      $_db.personsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_personIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TransactionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTableTable> {
  $$TransactionsTableTableFilterComposer({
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

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get installmentCount => $composableBuilder(
    column: $table.installmentCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSavings => $composableBuilder(
    column: $table.isSavings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get savingsCountsToGoal => $composableBuilder(
    column: $table.savingsCountsToGoal,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableTableFilterComposer get categoryId {
    final $$CategoriesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categoriesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableTableFilterComposer(
            $db: $db,
            $table: $db.categoriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PersonsTableTableFilterComposer get personId {
    final $$PersonsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableFilterComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTableTable> {
  $$TransactionsTableTableOrderingComposer({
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

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get installmentCount => $composableBuilder(
    column: $table.installmentCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSavings => $composableBuilder(
    column: $table.isSavings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get savingsCountsToGoal => $composableBuilder(
    column: $table.savingsCountsToGoal,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableTableOrderingComposer get categoryId {
    final $$CategoriesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categoriesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableTableOrderingComposer(
            $db: $db,
            $table: $db.categoriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PersonsTableTableOrderingComposer get personId {
    final $$PersonsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableOrderingComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTableTable> {
  $$TransactionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceId =>
      $composableBuilder(column: $table.sourceId, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get installmentCount => $composableBuilder(
    column: $table.installmentCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSavings =>
      $composableBuilder(column: $table.isSavings, builder: (column) => column);

  GeneratedColumn<bool> get savingsCountsToGoal => $composableBuilder(
    column: $table.savingsCountsToGoal,
    builder: (column) => column,
  );

  $$CategoriesTableTableAnnotationComposer get categoryId {
    final $$CategoriesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categoriesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.categoriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PersonsTableTableAnnotationComposer get personId {
    final $$PersonsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTableTable,
          TransactionsTableData,
          $$TransactionsTableTableFilterComposer,
          $$TransactionsTableTableOrderingComposer,
          $$TransactionsTableTableAnnotationComposer,
          $$TransactionsTableTableCreateCompanionBuilder,
          $$TransactionsTableTableUpdateCompanionBuilder,
          (TransactionsTableData, $$TransactionsTableTableReferences),
          TransactionsTableData,
          PrefetchHooks Function({bool categoryId, bool personId})
        > {
  $$TransactionsTableTableTableManager(
    _$AppDatabase db,
    $TransactionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<int> sourceType = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> personId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> installmentCount = const Value.absent(),
                Value<bool> isSavings = const Value.absent(),
                Value<bool> savingsCountsToGoal = const Value.absent(),
              }) => TransactionsTableCompanion(
                id: id,
                amountCents: amountCents,
                sourceType: sourceType,
                sourceId: sourceId,
                categoryId: categoryId,
                description: description,
                personId: personId,
                date: date,
                installmentCount: installmentCount,
                isSavings: isSavings,
                savingsCountsToGoal: savingsCountsToGoal,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int amountCents,
                required int sourceType,
                required int sourceId,
                required int categoryId,
                Value<String> description = const Value.absent(),
                required int personId,
                required DateTime date,
                Value<int> installmentCount = const Value.absent(),
                Value<bool> isSavings = const Value.absent(),
                Value<bool> savingsCountsToGoal = const Value.absent(),
              }) => TransactionsTableCompanion.insert(
                id: id,
                amountCents: amountCents,
                sourceType: sourceType,
                sourceId: sourceId,
                categoryId: categoryId,
                description: description,
                personId: personId,
                date: date,
                installmentCount: installmentCount,
                isSavings: isSavings,
                savingsCountsToGoal: savingsCountsToGoal,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TransactionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false, personId = false}) {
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
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable:
                                    $$TransactionsTableTableReferences
                                        ._categoryIdTable(db),
                                referencedColumn:
                                    $$TransactionsTableTableReferences
                                        ._categoryIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (personId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.personId,
                                referencedTable:
                                    $$TransactionsTableTableReferences
                                        ._personIdTable(db),
                                referencedColumn:
                                    $$TransactionsTableTableReferences
                                        ._personIdTable(db)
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

typedef $$TransactionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTableTable,
      TransactionsTableData,
      $$TransactionsTableTableFilterComposer,
      $$TransactionsTableTableOrderingComposer,
      $$TransactionsTableTableAnnotationComposer,
      $$TransactionsTableTableCreateCompanionBuilder,
      $$TransactionsTableTableUpdateCompanionBuilder,
      (TransactionsTableData, $$TransactionsTableTableReferences),
      TransactionsTableData,
      PrefetchHooks Function({bool categoryId, bool personId})
    >;
typedef $$InvoiceOverridesTableTableCreateCompanionBuilder =
    InvoiceOverridesTableCompanion Function({
      required int cardId,
      required int cycleYear,
      required int cycleMonth,
      required int totalCents,
      Value<int> rowid,
    });
typedef $$InvoiceOverridesTableTableUpdateCompanionBuilder =
    InvoiceOverridesTableCompanion Function({
      Value<int> cardId,
      Value<int> cycleYear,
      Value<int> cycleMonth,
      Value<int> totalCents,
      Value<int> rowid,
    });

final class $$InvoiceOverridesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InvoiceOverridesTableTable,
          InvoiceOverridesTableData
        > {
  $$InvoiceOverridesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CreditCardsTableTable _cardIdTable(_$AppDatabase db) =>
      db.creditCardsTable.createAlias(
        $_aliasNameGenerator(
          db.invoiceOverridesTable.cardId,
          db.creditCardsTable.id,
        ),
      );

  $$CreditCardsTableTableProcessedTableManager get cardId {
    final $_column = $_itemColumn<int>('card_id')!;

    final manager = $$CreditCardsTableTableTableManager(
      $_db,
      $_db.creditCardsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InvoiceOverridesTableTableFilterComposer
    extends Composer<_$AppDatabase, $InvoiceOverridesTableTable> {
  $$InvoiceOverridesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get cycleYear => $composableBuilder(
    column: $table.cycleYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalCents => $composableBuilder(
    column: $table.totalCents,
    builder: (column) => ColumnFilters(column),
  );

  $$CreditCardsTableTableFilterComposer get cardId {
    final $$CreditCardsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.creditCardsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CreditCardsTableTableFilterComposer(
            $db: $db,
            $table: $db.creditCardsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvoiceOverridesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InvoiceOverridesTableTable> {
  $$InvoiceOverridesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get cycleYear => $composableBuilder(
    column: $table.cycleYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalCents => $composableBuilder(
    column: $table.totalCents,
    builder: (column) => ColumnOrderings(column),
  );

  $$CreditCardsTableTableOrderingComposer get cardId {
    final $$CreditCardsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.creditCardsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CreditCardsTableTableOrderingComposer(
            $db: $db,
            $table: $db.creditCardsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvoiceOverridesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvoiceOverridesTableTable> {
  $$InvoiceOverridesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get cycleYear =>
      $composableBuilder(column: $table.cycleYear, builder: (column) => column);

  GeneratedColumn<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalCents => $composableBuilder(
    column: $table.totalCents,
    builder: (column) => column,
  );

  $$CreditCardsTableTableAnnotationComposer get cardId {
    final $$CreditCardsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.creditCardsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CreditCardsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.creditCardsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvoiceOverridesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InvoiceOverridesTableTable,
          InvoiceOverridesTableData,
          $$InvoiceOverridesTableTableFilterComposer,
          $$InvoiceOverridesTableTableOrderingComposer,
          $$InvoiceOverridesTableTableAnnotationComposer,
          $$InvoiceOverridesTableTableCreateCompanionBuilder,
          $$InvoiceOverridesTableTableUpdateCompanionBuilder,
          (InvoiceOverridesTableData, $$InvoiceOverridesTableTableReferences),
          InvoiceOverridesTableData,
          PrefetchHooks Function({bool cardId})
        > {
  $$InvoiceOverridesTableTableTableManager(
    _$AppDatabase db,
    $InvoiceOverridesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvoiceOverridesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$InvoiceOverridesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InvoiceOverridesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> cardId = const Value.absent(),
                Value<int> cycleYear = const Value.absent(),
                Value<int> cycleMonth = const Value.absent(),
                Value<int> totalCents = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InvoiceOverridesTableCompanion(
                cardId: cardId,
                cycleYear: cycleYear,
                cycleMonth: cycleMonth,
                totalCents: totalCents,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int cardId,
                required int cycleYear,
                required int cycleMonth,
                required int totalCents,
                Value<int> rowid = const Value.absent(),
              }) => InvoiceOverridesTableCompanion.insert(
                cardId: cardId,
                cycleYear: cycleYear,
                cycleMonth: cycleMonth,
                totalCents: totalCents,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$InvoiceOverridesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cardId = false}) {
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
                    if (cardId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cardId,
                                referencedTable:
                                    $$InvoiceOverridesTableTableReferences
                                        ._cardIdTable(db),
                                referencedColumn:
                                    $$InvoiceOverridesTableTableReferences
                                        ._cardIdTable(db)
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

typedef $$InvoiceOverridesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InvoiceOverridesTableTable,
      InvoiceOverridesTableData,
      $$InvoiceOverridesTableTableFilterComposer,
      $$InvoiceOverridesTableTableOrderingComposer,
      $$InvoiceOverridesTableTableAnnotationComposer,
      $$InvoiceOverridesTableTableCreateCompanionBuilder,
      $$InvoiceOverridesTableTableUpdateCompanionBuilder,
      (InvoiceOverridesTableData, $$InvoiceOverridesTableTableReferences),
      InvoiceOverridesTableData,
      PrefetchHooks Function({bool cardId})
    >;
typedef $$RecurringTemplatesTableTableCreateCompanionBuilder =
    RecurringTemplatesTableCompanion Function({
      Value<int> id,
      required String description,
      required int categoryId,
      required int sourceType,
      required int sourceId,
      required int defaultAmountCents,
      required int dueDay,
      required int personId,
      required int startYear,
      required int startMonth,
      Value<int?> endYear,
      Value<int?> endMonth,
      Value<bool> isSavings,
      Value<bool> savingsCountsToGoal,
    });
typedef $$RecurringTemplatesTableTableUpdateCompanionBuilder =
    RecurringTemplatesTableCompanion Function({
      Value<int> id,
      Value<String> description,
      Value<int> categoryId,
      Value<int> sourceType,
      Value<int> sourceId,
      Value<int> defaultAmountCents,
      Value<int> dueDay,
      Value<int> personId,
      Value<int> startYear,
      Value<int> startMonth,
      Value<int?> endYear,
      Value<int?> endMonth,
      Value<bool> isSavings,
      Value<bool> savingsCountsToGoal,
    });

final class $$RecurringTemplatesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RecurringTemplatesTableTable,
          RecurringTemplatesTableData
        > {
  $$RecurringTemplatesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CategoriesTableTable _categoryIdTable(_$AppDatabase db) =>
      db.categoriesTable.createAlias(
        $_aliasNameGenerator(
          db.recurringTemplatesTable.categoryId,
          db.categoriesTable.id,
        ),
      );

  $$CategoriesTableTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableTableManager(
      $_db,
      $_db.categoriesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PersonsTableTable _personIdTable(_$AppDatabase db) =>
      db.personsTable.createAlias(
        $_aliasNameGenerator(
          db.recurringTemplatesTable.personId,
          db.personsTable.id,
        ),
      );

  $$PersonsTableTableProcessedTableManager get personId {
    final $_column = $_itemColumn<int>('person_id')!;

    final manager = $$PersonsTableTableTableManager(
      $_db,
      $_db.personsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_personIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $RecurringOverridesTableTable,
    List<RecurringOverridesTableData>
  >
  _recurringOverridesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recurringOverridesTable,
        aliasName: $_aliasNameGenerator(
          db.recurringTemplatesTable.id,
          db.recurringOverridesTable.templateId,
        ),
      );

  $$RecurringOverridesTableTableProcessedTableManager
  get recurringOverridesTableRefs {
    final manager = $$RecurringOverridesTableTableTableManager(
      $_db,
      $_db.recurringOverridesTable,
    ).filter((f) => f.templateId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recurringOverridesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RecurringTemplatesTableTableFilterComposer
    extends Composer<_$AppDatabase, $RecurringTemplatesTableTable> {
  $$RecurringTemplatesTableTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultAmountCents => $composableBuilder(
    column: $table.defaultAmountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueDay => $composableBuilder(
    column: $table.dueDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startYear => $composableBuilder(
    column: $table.startYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMonth => $composableBuilder(
    column: $table.startMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endYear => $composableBuilder(
    column: $table.endYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMonth => $composableBuilder(
    column: $table.endMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSavings => $composableBuilder(
    column: $table.isSavings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get savingsCountsToGoal => $composableBuilder(
    column: $table.savingsCountsToGoal,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableTableFilterComposer get categoryId {
    final $$CategoriesTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categoriesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableTableFilterComposer(
            $db: $db,
            $table: $db.categoriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PersonsTableTableFilterComposer get personId {
    final $$PersonsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableFilterComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> recurringOverridesTableRefs(
    Expression<bool> Function($$RecurringOverridesTableTableFilterComposer f) f,
  ) {
    final $$RecurringOverridesTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recurringOverridesTable,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecurringOverridesTableTableFilterComposer(
                $db: $db,
                $table: $db.recurringOverridesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RecurringTemplatesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RecurringTemplatesTableTable> {
  $$RecurringTemplatesTableTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sourceId => $composableBuilder(
    column: $table.sourceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultAmountCents => $composableBuilder(
    column: $table.defaultAmountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueDay => $composableBuilder(
    column: $table.dueDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startYear => $composableBuilder(
    column: $table.startYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMonth => $composableBuilder(
    column: $table.startMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endYear => $composableBuilder(
    column: $table.endYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMonth => $composableBuilder(
    column: $table.endMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSavings => $composableBuilder(
    column: $table.isSavings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get savingsCountsToGoal => $composableBuilder(
    column: $table.savingsCountsToGoal,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableTableOrderingComposer get categoryId {
    final $$CategoriesTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categoriesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableTableOrderingComposer(
            $db: $db,
            $table: $db.categoriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PersonsTableTableOrderingComposer get personId {
    final $$PersonsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableOrderingComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecurringTemplatesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecurringTemplatesTableTable> {
  $$RecurringTemplatesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sourceId =>
      $composableBuilder(column: $table.sourceId, builder: (column) => column);

  GeneratedColumn<int> get defaultAmountCents => $composableBuilder(
    column: $table.defaultAmountCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dueDay =>
      $composableBuilder(column: $table.dueDay, builder: (column) => column);

  GeneratedColumn<int> get startYear =>
      $composableBuilder(column: $table.startYear, builder: (column) => column);

  GeneratedColumn<int> get startMonth => $composableBuilder(
    column: $table.startMonth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endYear =>
      $composableBuilder(column: $table.endYear, builder: (column) => column);

  GeneratedColumn<int> get endMonth =>
      $composableBuilder(column: $table.endMonth, builder: (column) => column);

  GeneratedColumn<bool> get isSavings =>
      $composableBuilder(column: $table.isSavings, builder: (column) => column);

  GeneratedColumn<bool> get savingsCountsToGoal => $composableBuilder(
    column: $table.savingsCountsToGoal,
    builder: (column) => column,
  );

  $$CategoriesTableTableAnnotationComposer get categoryId {
    final $$CategoriesTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categoriesTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableTableAnnotationComposer(
            $db: $db,
            $table: $db.categoriesTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PersonsTableTableAnnotationComposer get personId {
    final $$PersonsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> recurringOverridesTableRefs<T extends Object>(
    Expression<T> Function($$RecurringOverridesTableTableAnnotationComposer a)
    f,
  ) {
    final $$RecurringOverridesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recurringOverridesTable,
          getReferencedColumn: (t) => t.templateId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecurringOverridesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.recurringOverridesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RecurringTemplatesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecurringTemplatesTableTable,
          RecurringTemplatesTableData,
          $$RecurringTemplatesTableTableFilterComposer,
          $$RecurringTemplatesTableTableOrderingComposer,
          $$RecurringTemplatesTableTableAnnotationComposer,
          $$RecurringTemplatesTableTableCreateCompanionBuilder,
          $$RecurringTemplatesTableTableUpdateCompanionBuilder,
          (
            RecurringTemplatesTableData,
            $$RecurringTemplatesTableTableReferences,
          ),
          RecurringTemplatesTableData,
          PrefetchHooks Function({
            bool categoryId,
            bool personId,
            bool recurringOverridesTableRefs,
          })
        > {
  $$RecurringTemplatesTableTableTableManager(
    _$AppDatabase db,
    $RecurringTemplatesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecurringTemplatesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$RecurringTemplatesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RecurringTemplatesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<int> sourceType = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
                Value<int> defaultAmountCents = const Value.absent(),
                Value<int> dueDay = const Value.absent(),
                Value<int> personId = const Value.absent(),
                Value<int> startYear = const Value.absent(),
                Value<int> startMonth = const Value.absent(),
                Value<int?> endYear = const Value.absent(),
                Value<int?> endMonth = const Value.absent(),
                Value<bool> isSavings = const Value.absent(),
                Value<bool> savingsCountsToGoal = const Value.absent(),
              }) => RecurringTemplatesTableCompanion(
                id: id,
                description: description,
                categoryId: categoryId,
                sourceType: sourceType,
                sourceId: sourceId,
                defaultAmountCents: defaultAmountCents,
                dueDay: dueDay,
                personId: personId,
                startYear: startYear,
                startMonth: startMonth,
                endYear: endYear,
                endMonth: endMonth,
                isSavings: isSavings,
                savingsCountsToGoal: savingsCountsToGoal,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String description,
                required int categoryId,
                required int sourceType,
                required int sourceId,
                required int defaultAmountCents,
                required int dueDay,
                required int personId,
                required int startYear,
                required int startMonth,
                Value<int?> endYear = const Value.absent(),
                Value<int?> endMonth = const Value.absent(),
                Value<bool> isSavings = const Value.absent(),
                Value<bool> savingsCountsToGoal = const Value.absent(),
              }) => RecurringTemplatesTableCompanion.insert(
                id: id,
                description: description,
                categoryId: categoryId,
                sourceType: sourceType,
                sourceId: sourceId,
                defaultAmountCents: defaultAmountCents,
                dueDay: dueDay,
                personId: personId,
                startYear: startYear,
                startMonth: startMonth,
                endYear: endYear,
                endMonth: endMonth,
                isSavings: isSavings,
                savingsCountsToGoal: savingsCountsToGoal,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecurringTemplatesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoryId = false,
                personId = false,
                recurringOverridesTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recurringOverridesTableRefs) db.recurringOverridesTable,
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
                        if (categoryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoryId,
                                    referencedTable:
                                        $$RecurringTemplatesTableTableReferences
                                            ._categoryIdTable(db),
                                    referencedColumn:
                                        $$RecurringTemplatesTableTableReferences
                                            ._categoryIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (personId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.personId,
                                    referencedTable:
                                        $$RecurringTemplatesTableTableReferences
                                            ._personIdTable(db),
                                    referencedColumn:
                                        $$RecurringTemplatesTableTableReferences
                                            ._personIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recurringOverridesTableRefs)
                        await $_getPrefetchedData<
                          RecurringTemplatesTableData,
                          $RecurringTemplatesTableTable,
                          RecurringOverridesTableData
                        >(
                          currentTable: table,
                          referencedTable:
                              $$RecurringTemplatesTableTableReferences
                                  ._recurringOverridesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecurringTemplatesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).recurringOverridesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.templateId == item.id,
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

typedef $$RecurringTemplatesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecurringTemplatesTableTable,
      RecurringTemplatesTableData,
      $$RecurringTemplatesTableTableFilterComposer,
      $$RecurringTemplatesTableTableOrderingComposer,
      $$RecurringTemplatesTableTableAnnotationComposer,
      $$RecurringTemplatesTableTableCreateCompanionBuilder,
      $$RecurringTemplatesTableTableUpdateCompanionBuilder,
      (RecurringTemplatesTableData, $$RecurringTemplatesTableTableReferences),
      RecurringTemplatesTableData,
      PrefetchHooks Function({
        bool categoryId,
        bool personId,
        bool recurringOverridesTableRefs,
      })
    >;
typedef $$RecurringOverridesTableTableCreateCompanionBuilder =
    RecurringOverridesTableCompanion Function({
      required int templateId,
      required int cycleYear,
      required int cycleMonth,
      required int amountCents,
      Value<int> rowid,
    });
typedef $$RecurringOverridesTableTableUpdateCompanionBuilder =
    RecurringOverridesTableCompanion Function({
      Value<int> templateId,
      Value<int> cycleYear,
      Value<int> cycleMonth,
      Value<int> amountCents,
      Value<int> rowid,
    });

final class $$RecurringOverridesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RecurringOverridesTableTable,
          RecurringOverridesTableData
        > {
  $$RecurringOverridesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RecurringTemplatesTableTable _templateIdTable(_$AppDatabase db) =>
      db.recurringTemplatesTable.createAlias(
        $_aliasNameGenerator(
          db.recurringOverridesTable.templateId,
          db.recurringTemplatesTable.id,
        ),
      );

  $$RecurringTemplatesTableTableProcessedTableManager get templateId {
    final $_column = $_itemColumn<int>('template_id')!;

    final manager = $$RecurringTemplatesTableTableTableManager(
      $_db,
      $_db.recurringTemplatesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_templateIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecurringOverridesTableTableFilterComposer
    extends Composer<_$AppDatabase, $RecurringOverridesTableTable> {
  $$RecurringOverridesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get cycleYear => $composableBuilder(
    column: $table.cycleYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  $$RecurringTemplatesTableTableFilterComposer get templateId {
    final $$RecurringTemplatesTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.templateId,
          referencedTable: $db.recurringTemplatesTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecurringTemplatesTableTableFilterComposer(
                $db: $db,
                $table: $db.recurringTemplatesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$RecurringOverridesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RecurringOverridesTableTable> {
  $$RecurringOverridesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get cycleYear => $composableBuilder(
    column: $table.cycleYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecurringTemplatesTableTableOrderingComposer get templateId {
    final $$RecurringTemplatesTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.templateId,
          referencedTable: $db.recurringTemplatesTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecurringTemplatesTableTableOrderingComposer(
                $db: $db,
                $table: $db.recurringTemplatesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$RecurringOverridesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecurringOverridesTableTable> {
  $$RecurringOverridesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get cycleYear =>
      $composableBuilder(column: $table.cycleYear, builder: (column) => column);

  GeneratedColumn<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  $$RecurringTemplatesTableTableAnnotationComposer get templateId {
    final $$RecurringTemplatesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.templateId,
          referencedTable: $db.recurringTemplatesTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecurringTemplatesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.recurringTemplatesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$RecurringOverridesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecurringOverridesTableTable,
          RecurringOverridesTableData,
          $$RecurringOverridesTableTableFilterComposer,
          $$RecurringOverridesTableTableOrderingComposer,
          $$RecurringOverridesTableTableAnnotationComposer,
          $$RecurringOverridesTableTableCreateCompanionBuilder,
          $$RecurringOverridesTableTableUpdateCompanionBuilder,
          (
            RecurringOverridesTableData,
            $$RecurringOverridesTableTableReferences,
          ),
          RecurringOverridesTableData,
          PrefetchHooks Function({bool templateId})
        > {
  $$RecurringOverridesTableTableTableManager(
    _$AppDatabase db,
    $RecurringOverridesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecurringOverridesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$RecurringOverridesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RecurringOverridesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> templateId = const Value.absent(),
                Value<int> cycleYear = const Value.absent(),
                Value<int> cycleMonth = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecurringOverridesTableCompanion(
                templateId: templateId,
                cycleYear: cycleYear,
                cycleMonth: cycleMonth,
                amountCents: amountCents,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int templateId,
                required int cycleYear,
                required int cycleMonth,
                required int amountCents,
                Value<int> rowid = const Value.absent(),
              }) => RecurringOverridesTableCompanion.insert(
                templateId: templateId,
                cycleYear: cycleYear,
                cycleMonth: cycleMonth,
                amountCents: amountCents,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecurringOverridesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({templateId = false}) {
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
                    if (templateId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.templateId,
                                referencedTable:
                                    $$RecurringOverridesTableTableReferences
                                        ._templateIdTable(db),
                                referencedColumn:
                                    $$RecurringOverridesTableTableReferences
                                        ._templateIdTable(db)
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

typedef $$RecurringOverridesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecurringOverridesTableTable,
      RecurringOverridesTableData,
      $$RecurringOverridesTableTableFilterComposer,
      $$RecurringOverridesTableTableOrderingComposer,
      $$RecurringOverridesTableTableAnnotationComposer,
      $$RecurringOverridesTableTableCreateCompanionBuilder,
      $$RecurringOverridesTableTableUpdateCompanionBuilder,
      (RecurringOverridesTableData, $$RecurringOverridesTableTableReferences),
      RecurringOverridesTableData,
      PrefetchHooks Function({bool templateId})
    >;
typedef $$IncomeOverridesTableTableCreateCompanionBuilder =
    IncomeOverridesTableCompanion Function({
      required int cycleYear,
      required int cycleMonth,
      required int amountCents,
      Value<int> rowid,
    });
typedef $$IncomeOverridesTableTableUpdateCompanionBuilder =
    IncomeOverridesTableCompanion Function({
      Value<int> cycleYear,
      Value<int> cycleMonth,
      Value<int> amountCents,
      Value<int> rowid,
    });

class $$IncomeOverridesTableTableFilterComposer
    extends Composer<_$AppDatabase, $IncomeOverridesTableTable> {
  $$IncomeOverridesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get cycleYear => $composableBuilder(
    column: $table.cycleYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );
}

class $$IncomeOverridesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $IncomeOverridesTableTable> {
  $$IncomeOverridesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get cycleYear => $composableBuilder(
    column: $table.cycleYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IncomeOverridesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $IncomeOverridesTableTable> {
  $$IncomeOverridesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get cycleYear =>
      $composableBuilder(column: $table.cycleYear, builder: (column) => column);

  GeneratedColumn<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );
}

class $$IncomeOverridesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $IncomeOverridesTableTable,
          IncomeOverridesTableData,
          $$IncomeOverridesTableTableFilterComposer,
          $$IncomeOverridesTableTableOrderingComposer,
          $$IncomeOverridesTableTableAnnotationComposer,
          $$IncomeOverridesTableTableCreateCompanionBuilder,
          $$IncomeOverridesTableTableUpdateCompanionBuilder,
          (
            IncomeOverridesTableData,
            BaseReferences<
              _$AppDatabase,
              $IncomeOverridesTableTable,
              IncomeOverridesTableData
            >,
          ),
          IncomeOverridesTableData,
          PrefetchHooks Function()
        > {
  $$IncomeOverridesTableTableTableManager(
    _$AppDatabase db,
    $IncomeOverridesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IncomeOverridesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IncomeOverridesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$IncomeOverridesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> cycleYear = const Value.absent(),
                Value<int> cycleMonth = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => IncomeOverridesTableCompanion(
                cycleYear: cycleYear,
                cycleMonth: cycleMonth,
                amountCents: amountCents,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int cycleYear,
                required int cycleMonth,
                required int amountCents,
                Value<int> rowid = const Value.absent(),
              }) => IncomeOverridesTableCompanion.insert(
                cycleYear: cycleYear,
                cycleMonth: cycleMonth,
                amountCents: amountCents,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$IncomeOverridesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $IncomeOverridesTableTable,
      IncomeOverridesTableData,
      $$IncomeOverridesTableTableFilterComposer,
      $$IncomeOverridesTableTableOrderingComposer,
      $$IncomeOverridesTableTableAnnotationComposer,
      $$IncomeOverridesTableTableCreateCompanionBuilder,
      $$IncomeOverridesTableTableUpdateCompanionBuilder,
      (
        IncomeOverridesTableData,
        BaseReferences<
          _$AppDatabase,
          $IncomeOverridesTableTable,
          IncomeOverridesTableData
        >,
      ),
      IncomeOverridesTableData,
      PrefetchHooks Function()
    >;
typedef $$InvoicePaymentsTableTableCreateCompanionBuilder =
    InvoicePaymentsTableCompanion Function({
      required int cardId,
      required int cycleYear,
      required int cycleMonth,
      Value<int> rowid,
    });
typedef $$InvoicePaymentsTableTableUpdateCompanionBuilder =
    InvoicePaymentsTableCompanion Function({
      Value<int> cardId,
      Value<int> cycleYear,
      Value<int> cycleMonth,
      Value<int> rowid,
    });

final class $$InvoicePaymentsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $InvoicePaymentsTableTable,
          InvoicePaymentsTableData
        > {
  $$InvoicePaymentsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CreditCardsTableTable _cardIdTable(_$AppDatabase db) =>
      db.creditCardsTable.createAlias(
        $_aliasNameGenerator(
          db.invoicePaymentsTable.cardId,
          db.creditCardsTable.id,
        ),
      );

  $$CreditCardsTableTableProcessedTableManager get cardId {
    final $_column = $_itemColumn<int>('card_id')!;

    final manager = $$CreditCardsTableTableTableManager(
      $_db,
      $_db.creditCardsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$InvoicePaymentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $InvoicePaymentsTableTable> {
  $$InvoicePaymentsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get cycleYear => $composableBuilder(
    column: $table.cycleYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => ColumnFilters(column),
  );

  $$CreditCardsTableTableFilterComposer get cardId {
    final $$CreditCardsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.creditCardsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CreditCardsTableTableFilterComposer(
            $db: $db,
            $table: $db.creditCardsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvoicePaymentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $InvoicePaymentsTableTable> {
  $$InvoicePaymentsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get cycleYear => $composableBuilder(
    column: $table.cycleYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => ColumnOrderings(column),
  );

  $$CreditCardsTableTableOrderingComposer get cardId {
    final $$CreditCardsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.creditCardsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CreditCardsTableTableOrderingComposer(
            $db: $db,
            $table: $db.creditCardsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvoicePaymentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $InvoicePaymentsTableTable> {
  $$InvoicePaymentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get cycleYear =>
      $composableBuilder(column: $table.cycleYear, builder: (column) => column);

  GeneratedColumn<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => column,
  );

  $$CreditCardsTableTableAnnotationComposer get cardId {
    final $$CreditCardsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cardId,
      referencedTable: $db.creditCardsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CreditCardsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.creditCardsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InvoicePaymentsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InvoicePaymentsTableTable,
          InvoicePaymentsTableData,
          $$InvoicePaymentsTableTableFilterComposer,
          $$InvoicePaymentsTableTableOrderingComposer,
          $$InvoicePaymentsTableTableAnnotationComposer,
          $$InvoicePaymentsTableTableCreateCompanionBuilder,
          $$InvoicePaymentsTableTableUpdateCompanionBuilder,
          (InvoicePaymentsTableData, $$InvoicePaymentsTableTableReferences),
          InvoicePaymentsTableData,
          PrefetchHooks Function({bool cardId})
        > {
  $$InvoicePaymentsTableTableTableManager(
    _$AppDatabase db,
    $InvoicePaymentsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InvoicePaymentsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InvoicePaymentsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$InvoicePaymentsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> cardId = const Value.absent(),
                Value<int> cycleYear = const Value.absent(),
                Value<int> cycleMonth = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InvoicePaymentsTableCompanion(
                cardId: cardId,
                cycleYear: cycleYear,
                cycleMonth: cycleMonth,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int cardId,
                required int cycleYear,
                required int cycleMonth,
                Value<int> rowid = const Value.absent(),
              }) => InvoicePaymentsTableCompanion.insert(
                cardId: cardId,
                cycleYear: cycleYear,
                cycleMonth: cycleMonth,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$InvoicePaymentsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cardId = false}) {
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
                    if (cardId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.cardId,
                                referencedTable:
                                    $$InvoicePaymentsTableTableReferences
                                        ._cardIdTable(db),
                                referencedColumn:
                                    $$InvoicePaymentsTableTableReferences
                                        ._cardIdTable(db)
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

typedef $$InvoicePaymentsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InvoicePaymentsTableTable,
      InvoicePaymentsTableData,
      $$InvoicePaymentsTableTableFilterComposer,
      $$InvoicePaymentsTableTableOrderingComposer,
      $$InvoicePaymentsTableTableAnnotationComposer,
      $$InvoicePaymentsTableTableCreateCompanionBuilder,
      $$InvoicePaymentsTableTableUpdateCompanionBuilder,
      (InvoicePaymentsTableData, $$InvoicePaymentsTableTableReferences),
      InvoicePaymentsTableData,
      PrefetchHooks Function({bool cardId})
    >;
typedef $$ReceivableSettlementsTableTableCreateCompanionBuilder =
    ReceivableSettlementsTableCompanion Function({
      required int personId,
      required int cycleYear,
      required int cycleMonth,
      Value<int> rowid,
    });
typedef $$ReceivableSettlementsTableTableUpdateCompanionBuilder =
    ReceivableSettlementsTableCompanion Function({
      Value<int> personId,
      Value<int> cycleYear,
      Value<int> cycleMonth,
      Value<int> rowid,
    });

final class $$ReceivableSettlementsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ReceivableSettlementsTableTable,
          ReceivableSettlementsTableData
        > {
  $$ReceivableSettlementsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PersonsTableTable _personIdTable(_$AppDatabase db) =>
      db.personsTable.createAlias(
        $_aliasNameGenerator(
          db.receivableSettlementsTable.personId,
          db.personsTable.id,
        ),
      );

  $$PersonsTableTableProcessedTableManager get personId {
    final $_column = $_itemColumn<int>('person_id')!;

    final manager = $$PersonsTableTableTableManager(
      $_db,
      $_db.personsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_personIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReceivableSettlementsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ReceivableSettlementsTableTable> {
  $$ReceivableSettlementsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get cycleYear => $composableBuilder(
    column: $table.cycleYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => ColumnFilters(column),
  );

  $$PersonsTableTableFilterComposer get personId {
    final $$PersonsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableFilterComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReceivableSettlementsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ReceivableSettlementsTableTable> {
  $$ReceivableSettlementsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get cycleYear => $composableBuilder(
    column: $table.cycleYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => ColumnOrderings(column),
  );

  $$PersonsTableTableOrderingComposer get personId {
    final $$PersonsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableOrderingComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReceivableSettlementsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReceivableSettlementsTableTable> {
  $$ReceivableSettlementsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get cycleYear =>
      $composableBuilder(column: $table.cycleYear, builder: (column) => column);

  GeneratedColumn<int> get cycleMonth => $composableBuilder(
    column: $table.cycleMonth,
    builder: (column) => column,
  );

  $$PersonsTableTableAnnotationComposer get personId {
    final $$PersonsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReceivableSettlementsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReceivableSettlementsTableTable,
          ReceivableSettlementsTableData,
          $$ReceivableSettlementsTableTableFilterComposer,
          $$ReceivableSettlementsTableTableOrderingComposer,
          $$ReceivableSettlementsTableTableAnnotationComposer,
          $$ReceivableSettlementsTableTableCreateCompanionBuilder,
          $$ReceivableSettlementsTableTableUpdateCompanionBuilder,
          (
            ReceivableSettlementsTableData,
            $$ReceivableSettlementsTableTableReferences,
          ),
          ReceivableSettlementsTableData,
          PrefetchHooks Function({bool personId})
        > {
  $$ReceivableSettlementsTableTableTableManager(
    _$AppDatabase db,
    $ReceivableSettlementsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReceivableSettlementsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ReceivableSettlementsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ReceivableSettlementsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> personId = const Value.absent(),
                Value<int> cycleYear = const Value.absent(),
                Value<int> cycleMonth = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReceivableSettlementsTableCompanion(
                personId: personId,
                cycleYear: cycleYear,
                cycleMonth: cycleMonth,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int personId,
                required int cycleYear,
                required int cycleMonth,
                Value<int> rowid = const Value.absent(),
              }) => ReceivableSettlementsTableCompanion.insert(
                personId: personId,
                cycleYear: cycleYear,
                cycleMonth: cycleMonth,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ReceivableSettlementsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({personId = false}) {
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
                    if (personId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.personId,
                                referencedTable:
                                    $$ReceivableSettlementsTableTableReferences
                                        ._personIdTable(db),
                                referencedColumn:
                                    $$ReceivableSettlementsTableTableReferences
                                        ._personIdTable(db)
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

typedef $$ReceivableSettlementsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReceivableSettlementsTableTable,
      ReceivableSettlementsTableData,
      $$ReceivableSettlementsTableTableFilterComposer,
      $$ReceivableSettlementsTableTableOrderingComposer,
      $$ReceivableSettlementsTableTableAnnotationComposer,
      $$ReceivableSettlementsTableTableCreateCompanionBuilder,
      $$ReceivableSettlementsTableTableUpdateCompanionBuilder,
      (
        ReceivableSettlementsTableData,
        $$ReceivableSettlementsTableTableReferences,
      ),
      ReceivableSettlementsTableData,
      PrefetchHooks Function({bool personId})
    >;
typedef $$OverdueItemsTableTableCreateCompanionBuilder =
    OverdueItemsTableCompanion Function({
      Value<int> id,
      required String description,
      required int amountCents,
      required int personId,
      Value<DateTime?> receivedAt,
    });
typedef $$OverdueItemsTableTableUpdateCompanionBuilder =
    OverdueItemsTableCompanion Function({
      Value<int> id,
      Value<String> description,
      Value<int> amountCents,
      Value<int> personId,
      Value<DateTime?> receivedAt,
    });

final class $$OverdueItemsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $OverdueItemsTableTable,
          OverdueItemsTableData
        > {
  $$OverdueItemsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PersonsTableTable _personIdTable(_$AppDatabase db) =>
      db.personsTable.createAlias(
        $_aliasNameGenerator(db.overdueItemsTable.personId, db.personsTable.id),
      );

  $$PersonsTableTableProcessedTableManager get personId {
    final $_column = $_itemColumn<int>('person_id')!;

    final manager = $$PersonsTableTableTableManager(
      $_db,
      $_db.personsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_personIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OverdueItemsTableTableFilterComposer
    extends Composer<_$AppDatabase, $OverdueItemsTableTable> {
  $$OverdueItemsTableTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PersonsTableTableFilterComposer get personId {
    final $$PersonsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableFilterComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OverdueItemsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $OverdueItemsTableTable> {
  $$OverdueItemsTableTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PersonsTableTableOrderingComposer get personId {
    final $$PersonsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableOrderingComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OverdueItemsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $OverdueItemsTableTable> {
  $$OverdueItemsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get receivedAt => $composableBuilder(
    column: $table.receivedAt,
    builder: (column) => column,
  );

  $$PersonsTableTableAnnotationComposer get personId {
    final $$PersonsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.personId,
      referencedTable: $db.personsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.personsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OverdueItemsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OverdueItemsTableTable,
          OverdueItemsTableData,
          $$OverdueItemsTableTableFilterComposer,
          $$OverdueItemsTableTableOrderingComposer,
          $$OverdueItemsTableTableAnnotationComposer,
          $$OverdueItemsTableTableCreateCompanionBuilder,
          $$OverdueItemsTableTableUpdateCompanionBuilder,
          (OverdueItemsTableData, $$OverdueItemsTableTableReferences),
          OverdueItemsTableData,
          PrefetchHooks Function({bool personId})
        > {
  $$OverdueItemsTableTableTableManager(
    _$AppDatabase db,
    $OverdueItemsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OverdueItemsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OverdueItemsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OverdueItemsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<int> personId = const Value.absent(),
                Value<DateTime?> receivedAt = const Value.absent(),
              }) => OverdueItemsTableCompanion(
                id: id,
                description: description,
                amountCents: amountCents,
                personId: personId,
                receivedAt: receivedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String description,
                required int amountCents,
                required int personId,
                Value<DateTime?> receivedAt = const Value.absent(),
              }) => OverdueItemsTableCompanion.insert(
                id: id,
                description: description,
                amountCents: amountCents,
                personId: personId,
                receivedAt: receivedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$OverdueItemsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({personId = false}) {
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
                    if (personId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.personId,
                                referencedTable:
                                    $$OverdueItemsTableTableReferences
                                        ._personIdTable(db),
                                referencedColumn:
                                    $$OverdueItemsTableTableReferences
                                        ._personIdTable(db)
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

typedef $$OverdueItemsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OverdueItemsTableTable,
      OverdueItemsTableData,
      $$OverdueItemsTableTableFilterComposer,
      $$OverdueItemsTableTableOrderingComposer,
      $$OverdueItemsTableTableAnnotationComposer,
      $$OverdueItemsTableTableCreateCompanionBuilder,
      $$OverdueItemsTableTableUpdateCompanionBuilder,
      (OverdueItemsTableData, $$OverdueItemsTableTableReferences),
      OverdueItemsTableData,
      PrefetchHooks Function({bool personId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SettingsTableTableTableManager get settingsTable =>
      $$SettingsTableTableTableManager(_db, _db.settingsTable);
  $$CreditCardsTableTableTableManager get creditCardsTable =>
      $$CreditCardsTableTableTableManager(_db, _db.creditCardsTable);
  $$AccountsTableTableTableManager get accountsTable =>
      $$AccountsTableTableTableManager(_db, _db.accountsTable);
  $$CategoriesTableTableTableManager get categoriesTable =>
      $$CategoriesTableTableTableManager(_db, _db.categoriesTable);
  $$PersonsTableTableTableManager get personsTable =>
      $$PersonsTableTableTableManager(_db, _db.personsTable);
  $$TransactionsTableTableTableManager get transactionsTable =>
      $$TransactionsTableTableTableManager(_db, _db.transactionsTable);
  $$InvoiceOverridesTableTableTableManager get invoiceOverridesTable =>
      $$InvoiceOverridesTableTableTableManager(_db, _db.invoiceOverridesTable);
  $$RecurringTemplatesTableTableTableManager get recurringTemplatesTable =>
      $$RecurringTemplatesTableTableTableManager(
        _db,
        _db.recurringTemplatesTable,
      );
  $$RecurringOverridesTableTableTableManager get recurringOverridesTable =>
      $$RecurringOverridesTableTableTableManager(
        _db,
        _db.recurringOverridesTable,
      );
  $$IncomeOverridesTableTableTableManager get incomeOverridesTable =>
      $$IncomeOverridesTableTableTableManager(_db, _db.incomeOverridesTable);
  $$InvoicePaymentsTableTableTableManager get invoicePaymentsTable =>
      $$InvoicePaymentsTableTableTableManager(_db, _db.invoicePaymentsTable);
  $$ReceivableSettlementsTableTableTableManager
  get receivableSettlementsTable =>
      $$ReceivableSettlementsTableTableTableManager(
        _db,
        _db.receivableSettlementsTable,
      );
  $$OverdueItemsTableTableTableManager get overdueItemsTable =>
      $$OverdueItemsTableTableTableManager(_db, _db.overdueItemsTable);
}
