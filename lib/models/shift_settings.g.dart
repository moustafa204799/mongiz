// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shift_settings.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetShiftSettingsCollection on Isar {
  IsarCollection<ShiftSettings> get shiftSettings => this.collection();
}

const ShiftSettingsSchema = CollectionSchema(
  name: r'ShiftSettings',
  id: 3150338514817248566,
  properties: {
    r'baseRate': PropertySchema(
      id: 0,
      name: r'baseRate',
      type: IsarType.double,
    ),
    r'calculationMethod': PropertySchema(
      id: 1,
      name: r'calculationMethod',
      type: IsarType.byte,
      enumMap: _ShiftSettingscalculationMethodEnumValueMap,
    ),
    r'defaultHours': PropertySchema(
      id: 2,
      name: r'defaultHours',
      type: IsarType.double,
    ),
    r'placeId': PropertySchema(
      id: 3,
      name: r'placeId',
      type: IsarType.string,
    ),
    r'ratePerCase': PropertySchema(
      id: 4,
      name: r'ratePerCase',
      type: IsarType.double,
    ),
    r'scheduledDays': PropertySchema(
      id: 5,
      name: r'scheduledDays',
      type: IsarType.longList,
    ),
    r'title': PropertySchema(
      id: 6,
      name: r'title',
      type: IsarType.string,
    ),
    r'uuid': PropertySchema(
      id: 7,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _shiftSettingsEstimateSize,
  serialize: _shiftSettingsSerialize,
  deserialize: _shiftSettingsDeserialize,
  deserializeProp: _shiftSettingsDeserializeProp,
  idName: r'id',
  indexes: {
    r'uuid': IndexSchema(
      id: 2134397340427724972,
      name: r'uuid',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'uuid',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _shiftSettingsGetId,
  getLinks: _shiftSettingsGetLinks,
  attach: _shiftSettingsAttach,
  version: '3.1.0+1',
);

int _shiftSettingsEstimateSize(
  ShiftSettings object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.placeId.length * 3;
  bytesCount += 3 + object.scheduledDays.length * 8;
  bytesCount += 3 + object.title.length * 3;
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _shiftSettingsSerialize(
  ShiftSettings object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.baseRate);
  writer.writeByte(offsets[1], object.calculationMethod.index);
  writer.writeDouble(offsets[2], object.defaultHours);
  writer.writeString(offsets[3], object.placeId);
  writer.writeDouble(offsets[4], object.ratePerCase);
  writer.writeLongList(offsets[5], object.scheduledDays);
  writer.writeString(offsets[6], object.title);
  writer.writeString(offsets[7], object.uuid);
}

ShiftSettings _shiftSettingsDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ShiftSettings();
  object.baseRate = reader.readDouble(offsets[0]);
  object.calculationMethod = _ShiftSettingscalculationMethodValueEnumMap[
          reader.readByteOrNull(offsets[1])] ??
      CalculationMethod.fixed;
  object.defaultHours = reader.readDouble(offsets[2]);
  object.id = id;
  object.placeId = reader.readString(offsets[3]);
  object.ratePerCase = reader.readDouble(offsets[4]);
  object.scheduledDays = reader.readLongList(offsets[5]) ?? [];
  object.title = reader.readString(offsets[6]);
  object.uuid = reader.readString(offsets[7]);
  return object;
}

P _shiftSettingsDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (_ShiftSettingscalculationMethodValueEnumMap[
              reader.readByteOrNull(offset)] ??
          CalculationMethod.fixed) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readLongList(offset) ?? []) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _ShiftSettingscalculationMethodEnumValueMap = {
  'fixed': 0,
  'perHour': 1,
  'perCase': 2,
};
const _ShiftSettingscalculationMethodValueEnumMap = {
  0: CalculationMethod.fixed,
  1: CalculationMethod.perHour,
  2: CalculationMethod.perCase,
};

Id _shiftSettingsGetId(ShiftSettings object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _shiftSettingsGetLinks(ShiftSettings object) {
  return [];
}

void _shiftSettingsAttach(
    IsarCollection<dynamic> col, Id id, ShiftSettings object) {
  object.id = id;
}

extension ShiftSettingsByIndex on IsarCollection<ShiftSettings> {
  Future<ShiftSettings?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  ShiftSettings? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<ShiftSettings?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<ShiftSettings?> getAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'uuid', values);
  }

  Future<int> deleteAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'uuid', values);
  }

  int deleteAllByUuidSync(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'uuid', values);
  }

  Future<Id> putByUuid(ShiftSettings object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(ShiftSettings object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<ShiftSettings> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<ShiftSettings> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension ShiftSettingsQueryWhereSort
    on QueryBuilder<ShiftSettings, ShiftSettings, QWhere> {
  QueryBuilder<ShiftSettings, ShiftSettings, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ShiftSettingsQueryWhere
    on QueryBuilder<ShiftSettings, ShiftSettings, QWhereClause> {
  QueryBuilder<ShiftSettings, ShiftSettings, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterWhereClause> uuidEqualTo(
      String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterWhereClause> uuidNotEqualTo(
      String uuid) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [],
              upper: [uuid],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [uuid],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [uuid],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'uuid',
              lower: [],
              upper: [uuid],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ShiftSettingsQueryFilter
    on QueryBuilder<ShiftSettings, ShiftSettings, QFilterCondition> {
  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      baseRateEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'baseRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      baseRateGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'baseRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      baseRateLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'baseRate',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      baseRateBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'baseRate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      calculationMethodEqualTo(CalculationMethod value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'calculationMethod',
        value: value,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      calculationMethodGreaterThan(
    CalculationMethod value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'calculationMethod',
        value: value,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      calculationMethodLessThan(
    CalculationMethod value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'calculationMethod',
        value: value,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      calculationMethodBetween(
    CalculationMethod lower,
    CalculationMethod upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'calculationMethod',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      defaultHoursEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'defaultHours',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      defaultHoursGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'defaultHours',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      defaultHoursLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'defaultHours',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      defaultHoursBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'defaultHours',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      placeIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'placeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      placeIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'placeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      placeIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'placeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      placeIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'placeId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      placeIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'placeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      placeIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'placeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      placeIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'placeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      placeIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'placeId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      placeIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'placeId',
        value: '',
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      placeIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'placeId',
        value: '',
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      ratePerCaseEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ratePerCase',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      ratePerCaseGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ratePerCase',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      ratePerCaseLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ratePerCase',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      ratePerCaseBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ratePerCase',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      scheduledDaysElementEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'scheduledDays',
        value: value,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      scheduledDaysElementGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'scheduledDays',
        value: value,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      scheduledDaysElementLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'scheduledDays',
        value: value,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      scheduledDaysElementBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'scheduledDays',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      scheduledDaysLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'scheduledDays',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      scheduledDaysIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'scheduledDays',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      scheduledDaysIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'scheduledDays',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      scheduledDaysLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'scheduledDays',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      scheduledDaysLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'scheduledDays',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      scheduledDaysLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'scheduledDays',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      titleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      titleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      titleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      titleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'title',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      titleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      titleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      titleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      titleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'title',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition> uuidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      uuidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      uuidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition> uuidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uuid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      uuidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      uuidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition> uuidMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension ShiftSettingsQueryObject
    on QueryBuilder<ShiftSettings, ShiftSettings, QFilterCondition> {}

extension ShiftSettingsQueryLinks
    on QueryBuilder<ShiftSettings, ShiftSettings, QFilterCondition> {}

extension ShiftSettingsQuerySortBy
    on QueryBuilder<ShiftSettings, ShiftSettings, QSortBy> {
  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> sortByBaseRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'baseRate', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      sortByBaseRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'baseRate', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      sortByCalculationMethod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculationMethod', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      sortByCalculationMethodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculationMethod', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      sortByDefaultHours() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultHours', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      sortByDefaultHoursDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultHours', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> sortByPlaceId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'placeId', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> sortByPlaceIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'placeId', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> sortByRatePerCase() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ratePerCase', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      sortByRatePerCaseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ratePerCase', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension ShiftSettingsQuerySortThenBy
    on QueryBuilder<ShiftSettings, ShiftSettings, QSortThenBy> {
  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> thenByBaseRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'baseRate', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      thenByBaseRateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'baseRate', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      thenByCalculationMethod() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculationMethod', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      thenByCalculationMethodDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'calculationMethod', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      thenByDefaultHours() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultHours', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      thenByDefaultHoursDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'defaultHours', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> thenByPlaceId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'placeId', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> thenByPlaceIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'placeId', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> thenByRatePerCase() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ratePerCase', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy>
      thenByRatePerCaseDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ratePerCase', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QAfterSortBy> thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension ShiftSettingsQueryWhereDistinct
    on QueryBuilder<ShiftSettings, ShiftSettings, QDistinct> {
  QueryBuilder<ShiftSettings, ShiftSettings, QDistinct> distinctByBaseRate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'baseRate');
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QDistinct>
      distinctByCalculationMethod() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'calculationMethod');
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QDistinct>
      distinctByDefaultHours() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'defaultHours');
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QDistinct> distinctByPlaceId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'placeId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QDistinct>
      distinctByRatePerCase() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ratePerCase');
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QDistinct>
      distinctByScheduledDays() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'scheduledDays');
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QDistinct> distinctByTitle(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ShiftSettings, ShiftSettings, QDistinct> distinctByUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension ShiftSettingsQueryProperty
    on QueryBuilder<ShiftSettings, ShiftSettings, QQueryProperty> {
  QueryBuilder<ShiftSettings, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ShiftSettings, double, QQueryOperations> baseRateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'baseRate');
    });
  }

  QueryBuilder<ShiftSettings, CalculationMethod, QQueryOperations>
      calculationMethodProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'calculationMethod');
    });
  }

  QueryBuilder<ShiftSettings, double, QQueryOperations> defaultHoursProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'defaultHours');
    });
  }

  QueryBuilder<ShiftSettings, String, QQueryOperations> placeIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'placeId');
    });
  }

  QueryBuilder<ShiftSettings, double, QQueryOperations> ratePerCaseProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ratePerCase');
    });
  }

  QueryBuilder<ShiftSettings, List<int>, QQueryOperations>
      scheduledDaysProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'scheduledDays');
    });
  }

  QueryBuilder<ShiftSettings, String, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<ShiftSettings, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}
