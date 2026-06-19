// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_log.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAdvancedWorkLogCollection on Isar {
  IsarCollection<AdvancedWorkLog> get advancedWorkLogs => this.collection();
}

const AdvancedWorkLogSchema = CollectionSchema(
  name: r'AdvancedWorkLog',
  id: -7458860626175813135,
  properties: {
    r'absenceReason': PropertySchema(
      id: 0,
      name: r'absenceReason',
      type: IsarType.string,
    ),
    r'casesCount': PropertySchema(
      id: 1,
      name: r'casesCount',
      type: IsarType.long,
    ),
    r'date': PropertySchema(
      id: 2,
      name: r'date',
      type: IsarType.dateTime,
    ),
    r'googleEventId': PropertySchema(
      id: 3,
      name: r'googleEventId',
      type: IsarType.string,
    ),
    r'holidayName': PropertySchema(
      id: 4,
      name: r'holidayName',
      type: IsarType.string,
    ),
    r'hoursWorked': PropertySchema(
      id: 5,
      name: r'hoursWorked',
      type: IsarType.double,
    ),
    r'isPublicHoliday': PropertySchema(
      id: 6,
      name: r'isPublicHoliday',
      type: IsarType.bool,
    ),
    r'notes': PropertySchema(
      id: 7,
      name: r'notes',
      type: IsarType.string,
    ),
    r'shiftSettingsId': PropertySchema(
      id: 8,
      name: r'shiftSettingsId',
      type: IsarType.string,
    ),
    r'status': PropertySchema(
      id: 9,
      name: r'status',
      type: IsarType.byte,
      enumMap: _AdvancedWorkLogstatusEnumValueMap,
    ),
    r'totalEarnings': PropertySchema(
      id: 10,
      name: r'totalEarnings',
      type: IsarType.double,
    ),
    r'uuid': PropertySchema(
      id: 11,
      name: r'uuid',
      type: IsarType.string,
    )
  },
  estimateSize: _advancedWorkLogEstimateSize,
  serialize: _advancedWorkLogSerialize,
  deserialize: _advancedWorkLogDeserialize,
  deserializeProp: _advancedWorkLogDeserializeProp,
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
  getId: _advancedWorkLogGetId,
  getLinks: _advancedWorkLogGetLinks,
  attach: _advancedWorkLogAttach,
  version: '3.1.0+1',
);

int _advancedWorkLogEstimateSize(
  AdvancedWorkLog object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.absenceReason;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.googleEventId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.holidayName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.notes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.shiftSettingsId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.uuid.length * 3;
  return bytesCount;
}

void _advancedWorkLogSerialize(
  AdvancedWorkLog object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.absenceReason);
  writer.writeLong(offsets[1], object.casesCount);
  writer.writeDateTime(offsets[2], object.date);
  writer.writeString(offsets[3], object.googleEventId);
  writer.writeString(offsets[4], object.holidayName);
  writer.writeDouble(offsets[5], object.hoursWorked);
  writer.writeBool(offsets[6], object.isPublicHoliday);
  writer.writeString(offsets[7], object.notes);
  writer.writeString(offsets[8], object.shiftSettingsId);
  writer.writeByte(offsets[9], object.status.index);
  writer.writeDouble(offsets[10], object.totalEarnings);
  writer.writeString(offsets[11], object.uuid);
}

AdvancedWorkLog _advancedWorkLogDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AdvancedWorkLog();
  object.absenceReason = reader.readStringOrNull(offsets[0]);
  object.casesCount = reader.readLong(offsets[1]);
  object.date = reader.readDateTime(offsets[2]);
  object.googleEventId = reader.readStringOrNull(offsets[3]);
  object.holidayName = reader.readStringOrNull(offsets[4]);
  object.hoursWorked = reader.readDouble(offsets[5]);
  object.id = id;
  object.isPublicHoliday = reader.readBool(offsets[6]);
  object.notes = reader.readStringOrNull(offsets[7]);
  object.shiftSettingsId = reader.readStringOrNull(offsets[8]);
  object.status =
      _AdvancedWorkLogstatusValueEnumMap[reader.readByteOrNull(offsets[9])] ??
          WorkLogStatus.attended;
  object.totalEarnings = reader.readDouble(offsets[10]);
  object.uuid = reader.readString(offsets[11]);
  return object;
}

P _advancedWorkLogDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    case 6:
      return (reader.readBool(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (_AdvancedWorkLogstatusValueEnumMap[
              reader.readByteOrNull(offset)] ??
          WorkLogStatus.attended) as P;
    case 10:
      return (reader.readDouble(offset)) as P;
    case 11:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _AdvancedWorkLogstatusEnumValueMap = {
  'attended': 0,
  'absent': 1,
  'exceptional': 2,
};
const _AdvancedWorkLogstatusValueEnumMap = {
  0: WorkLogStatus.attended,
  1: WorkLogStatus.absent,
  2: WorkLogStatus.exceptional,
};

Id _advancedWorkLogGetId(AdvancedWorkLog object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _advancedWorkLogGetLinks(AdvancedWorkLog object) {
  return [];
}

void _advancedWorkLogAttach(
    IsarCollection<dynamic> col, Id id, AdvancedWorkLog object) {
  object.id = id;
}

extension AdvancedWorkLogByIndex on IsarCollection<AdvancedWorkLog> {
  Future<AdvancedWorkLog?> getByUuid(String uuid) {
    return getByIndex(r'uuid', [uuid]);
  }

  AdvancedWorkLog? getByUuidSync(String uuid) {
    return getByIndexSync(r'uuid', [uuid]);
  }

  Future<bool> deleteByUuid(String uuid) {
    return deleteByIndex(r'uuid', [uuid]);
  }

  bool deleteByUuidSync(String uuid) {
    return deleteByIndexSync(r'uuid', [uuid]);
  }

  Future<List<AdvancedWorkLog?>> getAllByUuid(List<String> uuidValues) {
    final values = uuidValues.map((e) => [e]).toList();
    return getAllByIndex(r'uuid', values);
  }

  List<AdvancedWorkLog?> getAllByUuidSync(List<String> uuidValues) {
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

  Future<Id> putByUuid(AdvancedWorkLog object) {
    return putByIndex(r'uuid', object);
  }

  Id putByUuidSync(AdvancedWorkLog object, {bool saveLinks = true}) {
    return putByIndexSync(r'uuid', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUuid(List<AdvancedWorkLog> objects) {
    return putAllByIndex(r'uuid', objects);
  }

  List<Id> putAllByUuidSync(List<AdvancedWorkLog> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'uuid', objects, saveLinks: saveLinks);
  }
}

extension AdvancedWorkLogQueryWhereSort
    on QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QWhere> {
  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AdvancedWorkLogQueryWhere
    on QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QWhereClause> {
  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterWhereClause>
      idNotEqualTo(Id id) {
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterWhereClause> idBetween(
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterWhereClause> uuidEqualTo(
      String uuid) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'uuid',
        value: [uuid],
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterWhereClause>
      uuidNotEqualTo(String uuid) {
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

extension AdvancedWorkLogQueryFilter
    on QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QFilterCondition> {
  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'absenceReason',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'absenceReason',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'absenceReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'absenceReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'absenceReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'absenceReason',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'absenceReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'absenceReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'absenceReason',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'absenceReason',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'absenceReason',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      absenceReasonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'absenceReason',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      casesCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'casesCount',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      casesCountGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'casesCount',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      casesCountLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'casesCount',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      casesCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'casesCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      dateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      dateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      dateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      dateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'date',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'googleEventId',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'googleEventId',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'googleEventId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'googleEventId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'googleEventId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'googleEventId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'googleEventId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'googleEventId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'googleEventId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'googleEventId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'googleEventId',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      googleEventIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'googleEventId',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'holidayName',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'holidayName',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'holidayName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'holidayName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'holidayName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'holidayName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'holidayName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'holidayName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'holidayName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'holidayName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'holidayName',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      holidayNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'holidayName',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      hoursWorkedEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'hoursWorked',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      hoursWorkedGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'hoursWorked',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      hoursWorkedLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'hoursWorked',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      hoursWorkedBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'hoursWorked',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      idLessThan(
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      idBetween(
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      isPublicHolidayEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isPublicHoliday',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'notes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'notes',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      notesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'shiftSettingsId',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'shiftSettingsId',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shiftSettingsId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'shiftSettingsId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'shiftSettingsId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'shiftSettingsId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'shiftSettingsId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'shiftSettingsId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'shiftSettingsId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'shiftSettingsId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shiftSettingsId',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      shiftSettingsIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'shiftSettingsId',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      statusEqualTo(WorkLogStatus value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      statusGreaterThan(
    WorkLogStatus value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      statusLessThan(
    WorkLogStatus value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      statusBetween(
    WorkLogStatus lower,
    WorkLogStatus upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      totalEarningsEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalEarnings',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      totalEarningsGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalEarnings',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      totalEarningsLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalEarnings',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      totalEarningsBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalEarnings',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      uuidEqualTo(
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      uuidBetween(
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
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

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      uuidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uuid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      uuidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uuid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      uuidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uuid',
        value: '',
      ));
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterFilterCondition>
      uuidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uuid',
        value: '',
      ));
    });
  }
}

extension AdvancedWorkLogQueryObject
    on QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QFilterCondition> {}

extension AdvancedWorkLogQueryLinks
    on QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QFilterCondition> {}

extension AdvancedWorkLogQuerySortBy
    on QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QSortBy> {
  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByAbsenceReason() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'absenceReason', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByAbsenceReasonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'absenceReason', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByCasesCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'casesCount', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByCasesCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'casesCount', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy> sortByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByGoogleEventId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'googleEventId', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByGoogleEventIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'googleEventId', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByHolidayName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'holidayName', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByHolidayNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'holidayName', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByHoursWorked() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hoursWorked', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByHoursWorkedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hoursWorked', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByIsPublicHoliday() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isPublicHoliday', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByIsPublicHolidayDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isPublicHoliday', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy> sortByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByShiftSettingsId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shiftSettingsId', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByShiftSettingsIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shiftSettingsId', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByTotalEarnings() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEarnings', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByTotalEarningsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEarnings', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy> sortByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      sortByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension AdvancedWorkLogQuerySortThenBy
    on QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QSortThenBy> {
  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByAbsenceReason() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'absenceReason', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByAbsenceReasonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'absenceReason', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByCasesCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'casesCount', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByCasesCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'casesCount', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy> thenByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByGoogleEventId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'googleEventId', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByGoogleEventIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'googleEventId', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByHolidayName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'holidayName', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByHolidayNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'holidayName', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByHoursWorked() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hoursWorked', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByHoursWorkedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'hoursWorked', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByIsPublicHoliday() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isPublicHoliday', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByIsPublicHolidayDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isPublicHoliday', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy> thenByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByShiftSettingsId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shiftSettingsId', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByShiftSettingsIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shiftSettingsId', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByTotalEarnings() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEarnings', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByTotalEarningsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalEarnings', Sort.desc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy> thenByUuid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.asc);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QAfterSortBy>
      thenByUuidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uuid', Sort.desc);
    });
  }
}

extension AdvancedWorkLogQueryWhereDistinct
    on QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct> {
  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct>
      distinctByAbsenceReason({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'absenceReason',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct>
      distinctByCasesCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'casesCount');
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct> distinctByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'date');
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct>
      distinctByGoogleEventId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'googleEventId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct>
      distinctByHolidayName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'holidayName', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct>
      distinctByHoursWorked() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hoursWorked');
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct>
      distinctByIsPublicHoliday() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isPublicHoliday');
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct> distinctByNotes(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct>
      distinctByShiftSettingsId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'shiftSettingsId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct> distinctByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status');
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct>
      distinctByTotalEarnings() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalEarnings');
    });
  }

  QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QDistinct> distinctByUuid(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uuid', caseSensitive: caseSensitive);
    });
  }
}

extension AdvancedWorkLogQueryProperty
    on QueryBuilder<AdvancedWorkLog, AdvancedWorkLog, QQueryProperty> {
  QueryBuilder<AdvancedWorkLog, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<AdvancedWorkLog, String?, QQueryOperations>
      absenceReasonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'absenceReason');
    });
  }

  QueryBuilder<AdvancedWorkLog, int, QQueryOperations> casesCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'casesCount');
    });
  }

  QueryBuilder<AdvancedWorkLog, DateTime, QQueryOperations> dateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'date');
    });
  }

  QueryBuilder<AdvancedWorkLog, String?, QQueryOperations>
      googleEventIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'googleEventId');
    });
  }

  QueryBuilder<AdvancedWorkLog, String?, QQueryOperations>
      holidayNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'holidayName');
    });
  }

  QueryBuilder<AdvancedWorkLog, double, QQueryOperations>
      hoursWorkedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hoursWorked');
    });
  }

  QueryBuilder<AdvancedWorkLog, bool, QQueryOperations>
      isPublicHolidayProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isPublicHoliday');
    });
  }

  QueryBuilder<AdvancedWorkLog, String?, QQueryOperations> notesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notes');
    });
  }

  QueryBuilder<AdvancedWorkLog, String?, QQueryOperations>
      shiftSettingsIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'shiftSettingsId');
    });
  }

  QueryBuilder<AdvancedWorkLog, WorkLogStatus, QQueryOperations>
      statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<AdvancedWorkLog, double, QQueryOperations>
      totalEarningsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalEarnings');
    });
  }

  QueryBuilder<AdvancedWorkLog, String, QQueryOperations> uuidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uuid');
    });
  }
}
