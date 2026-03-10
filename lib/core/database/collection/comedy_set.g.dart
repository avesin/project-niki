// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comedy_set.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetComedySetCollection on Isar {
  IsarCollection<ComedySet> get comedySets => this.collection();
}

const ComedySetSchema = CollectionSchema(
  name: r'ComedySet',
  id: -8760917577519749925,
  properties: {
    r'audienceRating': PropertySchema(
      id: 0,
      name: r'audienceRating',
      type: IsarType.int,
    ),
    r'notes': PropertySchema(
      id: 1,
      name: r'notes',
      type: IsarType.string,
    ),
    r'performDate': PropertySchema(
      id: 2,
      name: r'performDate',
      type: IsarType.dateTime,
    ),
    r'venueName': PropertySchema(
      id: 3,
      name: r'venueName',
      type: IsarType.string,
    )
  },
  estimateSize: _comedySetEstimateSize,
  serialize: _comedySetSerialize,
  deserialize: _comedySetDeserialize,
  deserializeProp: _comedySetDeserializeProp,
  idName: r'id',
  indexes: {
    r'performDate': IndexSchema(
      id: 1607895202546942256,
      name: r'performDate',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'performDate',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {
    r'bits': LinkSchema(
      id: 8178700741956158921,
      name: r'bits',
      target: r'ComedyBit',
      single: false,
    )
  },
  embeddedSchemas: {},
  getId: _comedySetGetId,
  getLinks: _comedySetGetLinks,
  attach: _comedySetAttach,
  version: '3.1.0+1',
);

int _comedySetEstimateSize(
  ComedySet object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.notes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.venueName.length * 3;
  return bytesCount;
}

void _comedySetSerialize(
  ComedySet object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeInt(offsets[0], object.audienceRating);
  writer.writeString(offsets[1], object.notes);
  writer.writeDateTime(offsets[2], object.performDate);
  writer.writeString(offsets[3], object.venueName);
}

ComedySet _comedySetDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ComedySet();
  object.audienceRating = reader.readIntOrNull(offsets[0]);
  object.id = id;
  object.notes = reader.readStringOrNull(offsets[1]);
  object.performDate = reader.readDateTime(offsets[2]);
  object.venueName = reader.readString(offsets[3]);
  return object;
}

P _comedySetDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readIntOrNull(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readDateTime(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _comedySetGetId(ComedySet object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _comedySetGetLinks(ComedySet object) {
  return [object.bits];
}

void _comedySetAttach(IsarCollection<dynamic> col, Id id, ComedySet object) {
  object.id = id;
  object.bits.attach(col, col.isar.collection<ComedyBit>(), r'bits', id);
}

extension ComedySetQueryWhereSort
    on QueryBuilder<ComedySet, ComedySet, QWhere> {
  QueryBuilder<ComedySet, ComedySet, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterWhere> anyPerformDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'performDate'),
      );
    });
  }
}

extension ComedySetQueryWhere
    on QueryBuilder<ComedySet, ComedySet, QWhereClause> {
  QueryBuilder<ComedySet, ComedySet, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<ComedySet, ComedySet, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterWhereClause> idBetween(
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

  QueryBuilder<ComedySet, ComedySet, QAfterWhereClause> performDateEqualTo(
      DateTime performDate) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'performDate',
        value: [performDate],
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterWhereClause> performDateNotEqualTo(
      DateTime performDate) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'performDate',
              lower: [],
              upper: [performDate],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'performDate',
              lower: [performDate],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'performDate',
              lower: [performDate],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'performDate',
              lower: [],
              upper: [performDate],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterWhereClause> performDateGreaterThan(
    DateTime performDate, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'performDate',
        lower: [performDate],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterWhereClause> performDateLessThan(
    DateTime performDate, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'performDate',
        lower: [],
        upper: [performDate],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterWhereClause> performDateBetween(
    DateTime lowerPerformDate,
    DateTime upperPerformDate, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'performDate',
        lower: [lowerPerformDate],
        includeLower: includeLower,
        upper: [upperPerformDate],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ComedySetQueryFilter
    on QueryBuilder<ComedySet, ComedySet, QFilterCondition> {
  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition>
      audienceRatingIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'audienceRating',
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition>
      audienceRatingIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'audienceRating',
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition>
      audienceRatingEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'audienceRating',
        value: value,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition>
      audienceRatingGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'audienceRating',
        value: value,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition>
      audienceRatingLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'audienceRating',
        value: value,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition>
      audienceRatingBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'audienceRating',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> idBetween(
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

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesEqualTo(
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

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesGreaterThan(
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

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesLessThan(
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

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesBetween(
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

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesStartsWith(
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

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesEndsWith(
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

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'notes',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> notesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> performDateEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'performDate',
        value: value,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition>
      performDateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'performDate',
        value: value,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> performDateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'performDate',
        value: value,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> performDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'performDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> venueNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'venueName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition>
      venueNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'venueName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> venueNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'venueName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> venueNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'venueName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> venueNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'venueName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> venueNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'venueName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> venueNameContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'venueName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> venueNameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'venueName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> venueNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'venueName',
        value: '',
      ));
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition>
      venueNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'venueName',
        value: '',
      ));
    });
  }
}

extension ComedySetQueryObject
    on QueryBuilder<ComedySet, ComedySet, QFilterCondition> {}

extension ComedySetQueryLinks
    on QueryBuilder<ComedySet, ComedySet, QFilterCondition> {
  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> bits(
      FilterQuery<ComedyBit> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'bits');
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> bitsLengthEqualTo(
      int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'bits', length, true, length, true);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> bitsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'bits', 0, true, 0, true);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> bitsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'bits', 0, false, 999999, true);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> bitsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'bits', 0, true, length, include);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition>
      bitsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'bits', length, include, 999999, true);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterFilterCondition> bitsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
          r'bits', lower, includeLower, upper, includeUpper);
    });
  }
}

extension ComedySetQuerySortBy on QueryBuilder<ComedySet, ComedySet, QSortBy> {
  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> sortByAudienceRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'audienceRating', Sort.asc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> sortByAudienceRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'audienceRating', Sort.desc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> sortByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> sortByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> sortByPerformDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'performDate', Sort.asc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> sortByPerformDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'performDate', Sort.desc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> sortByVenueName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'venueName', Sort.asc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> sortByVenueNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'venueName', Sort.desc);
    });
  }
}

extension ComedySetQuerySortThenBy
    on QueryBuilder<ComedySet, ComedySet, QSortThenBy> {
  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> thenByAudienceRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'audienceRating', Sort.asc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> thenByAudienceRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'audienceRating', Sort.desc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> thenByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> thenByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> thenByPerformDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'performDate', Sort.asc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> thenByPerformDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'performDate', Sort.desc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> thenByVenueName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'venueName', Sort.asc);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QAfterSortBy> thenByVenueNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'venueName', Sort.desc);
    });
  }
}

extension ComedySetQueryWhereDistinct
    on QueryBuilder<ComedySet, ComedySet, QDistinct> {
  QueryBuilder<ComedySet, ComedySet, QDistinct> distinctByAudienceRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'audienceRating');
    });
  }

  QueryBuilder<ComedySet, ComedySet, QDistinct> distinctByNotes(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ComedySet, ComedySet, QDistinct> distinctByPerformDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'performDate');
    });
  }

  QueryBuilder<ComedySet, ComedySet, QDistinct> distinctByVenueName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'venueName', caseSensitive: caseSensitive);
    });
  }
}

extension ComedySetQueryProperty
    on QueryBuilder<ComedySet, ComedySet, QQueryProperty> {
  QueryBuilder<ComedySet, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ComedySet, int?, QQueryOperations> audienceRatingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'audienceRating');
    });
  }

  QueryBuilder<ComedySet, String?, QQueryOperations> notesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notes');
    });
  }

  QueryBuilder<ComedySet, DateTime, QQueryOperations> performDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'performDate');
    });
  }

  QueryBuilder<ComedySet, String, QQueryOperations> venueNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'venueName');
    });
  }
}
