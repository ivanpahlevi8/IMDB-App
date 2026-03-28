// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serie_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetSerieCollectionCollection on Isar {
  IsarCollection<SerieCollection> get serieCollections => this.collection();
}

const SerieCollectionSchema = CollectionSchema(
  name: r'SerieCollection',
  id: -6027744505678696998,
  properties: {
    r'averageRating': PropertySchema(
      id: 0,
      name: r'averageRating',
      type: IsarType.double,
    ),
    r'budget': PropertySchema(
      id: 1,
      name: r'budget',
      type: IsarType.long,
    ),
    r'contentRating': PropertySchema(
      id: 2,
      name: r'contentRating',
      type: IsarType.string,
    ),
    r'countriesOfOrigin': PropertySchema(
      id: 3,
      name: r'countriesOfOrigin',
      type: IsarType.stringList,
    ),
    r'description': PropertySchema(
      id: 4,
      name: r'description',
      type: IsarType.string,
    ),
    r'endYear': PropertySchema(
      id: 5,
      name: r'endYear',
      type: IsarType.long,
    ),
    r'externalLinks': PropertySchema(
      id: 6,
      name: r'externalLinks',
      type: IsarType.stringList,
    ),
    r'filmingLocations': PropertySchema(
      id: 7,
      name: r'filmingLocations',
      type: IsarType.stringList,
    ),
    r'genres': PropertySchema(
      id: 8,
      name: r'genres',
      type: IsarType.stringList,
    ),
    r'grossWorldWide': PropertySchema(
      id: 9,
      name: r'grossWorldWide',
      type: IsarType.long,
    ),
    r'interests': PropertySchema(
      id: 10,
      name: r'interests',
      type: IsarType.stringList,
    ),
    r'isAdult': PropertySchema(
      id: 11,
      name: r'isAdult',
      type: IsarType.bool,
    ),
    r'numVotes': PropertySchema(
      id: 12,
      name: r'numVotes',
      type: IsarType.long,
    ),
    r'originalTitle': PropertySchema(
      id: 13,
      name: r'originalTitle',
      type: IsarType.string,
    ),
    r'primaryImage': PropertySchema(
      id: 14,
      name: r'primaryImage',
      type: IsarType.string,
    ),
    r'primaryTitle': PropertySchema(
      id: 15,
      name: r'primaryTitle',
      type: IsarType.string,
    ),
    r'releaseDate': PropertySchema(
      id: 16,
      name: r'releaseDate',
      type: IsarType.string,
    ),
    r'runtimeMinutes': PropertySchema(
      id: 17,
      name: r'runtimeMinutes',
      type: IsarType.long,
    ),
    r'serieId': PropertySchema(
      id: 18,
      name: r'serieId',
      type: IsarType.string,
    ),
    r'spokenLanguages': PropertySchema(
      id: 19,
      name: r'spokenLanguages',
      type: IsarType.stringList,
    ),
    r'startYear': PropertySchema(
      id: 20,
      name: r'startYear',
      type: IsarType.long,
    ),
    r'type': PropertySchema(
      id: 21,
      name: r'type',
      type: IsarType.string,
    ),
    r'url': PropertySchema(
      id: 22,
      name: r'url',
      type: IsarType.string,
    )
  },
  estimateSize: _serieCollectionEstimateSize,
  serialize: _serieCollectionSerialize,
  deserialize: _serieCollectionDeserialize,
  deserializeProp: _serieCollectionDeserializeProp,
  idName: r'id',
  indexes: {
    r'serieId': IndexSchema(
      id: -3999907464227008001,
      name: r'serieId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'serieId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {
    r'productionCompanies': LinkSchema(
      id: 490410698238800182,
      name: r'productionCompanies',
      target: r'ProductionCompanyCollection',
      single: false,
    )
  },
  embeddedSchemas: {},
  getId: _serieCollectionGetId,
  getLinks: _serieCollectionGetLinks,
  attach: _serieCollectionAttach,
  version: '3.1.0+1',
);

int _serieCollectionEstimateSize(
  SerieCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.contentRating.length * 3;
  bytesCount += 3 + object.countriesOfOrigin.length * 3;
  {
    for (var i = 0; i < object.countriesOfOrigin.length; i++) {
      final value = object.countriesOfOrigin[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.description.length * 3;
  bytesCount += 3 + object.externalLinks.length * 3;
  {
    for (var i = 0; i < object.externalLinks.length; i++) {
      final value = object.externalLinks[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.filmingLocations.length * 3;
  {
    for (var i = 0; i < object.filmingLocations.length; i++) {
      final value = object.filmingLocations[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.genres.length * 3;
  {
    for (var i = 0; i < object.genres.length; i++) {
      final value = object.genres[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.interests.length * 3;
  {
    for (var i = 0; i < object.interests.length; i++) {
      final value = object.interests[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.originalTitle.length * 3;
  bytesCount += 3 + object.primaryImage.length * 3;
  bytesCount += 3 + object.primaryTitle.length * 3;
  bytesCount += 3 + object.releaseDate.length * 3;
  bytesCount += 3 + object.serieId.length * 3;
  bytesCount += 3 + object.spokenLanguages.length * 3;
  {
    for (var i = 0; i < object.spokenLanguages.length; i++) {
      final value = object.spokenLanguages[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.type.length * 3;
  bytesCount += 3 + object.url.length * 3;
  return bytesCount;
}

void _serieCollectionSerialize(
  SerieCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.averageRating);
  writer.writeLong(offsets[1], object.budget);
  writer.writeString(offsets[2], object.contentRating);
  writer.writeStringList(offsets[3], object.countriesOfOrigin);
  writer.writeString(offsets[4], object.description);
  writer.writeLong(offsets[5], object.endYear);
  writer.writeStringList(offsets[6], object.externalLinks);
  writer.writeStringList(offsets[7], object.filmingLocations);
  writer.writeStringList(offsets[8], object.genres);
  writer.writeLong(offsets[9], object.grossWorldWide);
  writer.writeStringList(offsets[10], object.interests);
  writer.writeBool(offsets[11], object.isAdult);
  writer.writeLong(offsets[12], object.numVotes);
  writer.writeString(offsets[13], object.originalTitle);
  writer.writeString(offsets[14], object.primaryImage);
  writer.writeString(offsets[15], object.primaryTitle);
  writer.writeString(offsets[16], object.releaseDate);
  writer.writeLong(offsets[17], object.runtimeMinutes);
  writer.writeString(offsets[18], object.serieId);
  writer.writeStringList(offsets[19], object.spokenLanguages);
  writer.writeLong(offsets[20], object.startYear);
  writer.writeString(offsets[21], object.type);
  writer.writeString(offsets[22], object.url);
}

SerieCollection _serieCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = SerieCollection();
  object.averageRating = reader.readDouble(offsets[0]);
  object.budget = reader.readLong(offsets[1]);
  object.contentRating = reader.readString(offsets[2]);
  object.countriesOfOrigin = reader.readStringList(offsets[3]) ?? [];
  object.description = reader.readString(offsets[4]);
  object.endYear = reader.readLong(offsets[5]);
  object.externalLinks = reader.readStringList(offsets[6]) ?? [];
  object.filmingLocations = reader.readStringList(offsets[7]) ?? [];
  object.genres = reader.readStringList(offsets[8]) ?? [];
  object.grossWorldWide = reader.readLong(offsets[9]);
  object.id = id;
  object.interests = reader.readStringList(offsets[10]) ?? [];
  object.isAdult = reader.readBool(offsets[11]);
  object.numVotes = reader.readLong(offsets[12]);
  object.originalTitle = reader.readString(offsets[13]);
  object.primaryImage = reader.readString(offsets[14]);
  object.primaryTitle = reader.readString(offsets[15]);
  object.releaseDate = reader.readString(offsets[16]);
  object.runtimeMinutes = reader.readLong(offsets[17]);
  object.serieId = reader.readString(offsets[18]);
  object.spokenLanguages = reader.readStringList(offsets[19]) ?? [];
  object.startYear = reader.readLong(offsets[20]);
  object.type = reader.readString(offsets[21]);
  object.url = reader.readString(offsets[22]);
  return object;
}

P _serieCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readStringList(offset) ?? []) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readStringList(offset) ?? []) as P;
    case 7:
      return (reader.readStringList(offset) ?? []) as P;
    case 8:
      return (reader.readStringList(offset) ?? []) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    case 10:
      return (reader.readStringList(offset) ?? []) as P;
    case 11:
      return (reader.readBool(offset)) as P;
    case 12:
      return (reader.readLong(offset)) as P;
    case 13:
      return (reader.readString(offset)) as P;
    case 14:
      return (reader.readString(offset)) as P;
    case 15:
      return (reader.readString(offset)) as P;
    case 16:
      return (reader.readString(offset)) as P;
    case 17:
      return (reader.readLong(offset)) as P;
    case 18:
      return (reader.readString(offset)) as P;
    case 19:
      return (reader.readStringList(offset) ?? []) as P;
    case 20:
      return (reader.readLong(offset)) as P;
    case 21:
      return (reader.readString(offset)) as P;
    case 22:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _serieCollectionGetId(SerieCollection object) {
  return object.id ?? Isar.autoIncrement;
}

List<IsarLinkBase<dynamic>> _serieCollectionGetLinks(SerieCollection object) {
  return [object.productionCompanies];
}

void _serieCollectionAttach(
    IsarCollection<dynamic> col, Id id, SerieCollection object) {
  object.id = id;
  object.productionCompanies.attach(
      col,
      col.isar.collection<ProductionCompanyCollection>(),
      r'productionCompanies',
      id);
}

extension SerieCollectionByIndex on IsarCollection<SerieCollection> {
  Future<SerieCollection?> getBySerieId(String serieId) {
    return getByIndex(r'serieId', [serieId]);
  }

  SerieCollection? getBySerieIdSync(String serieId) {
    return getByIndexSync(r'serieId', [serieId]);
  }

  Future<bool> deleteBySerieId(String serieId) {
    return deleteByIndex(r'serieId', [serieId]);
  }

  bool deleteBySerieIdSync(String serieId) {
    return deleteByIndexSync(r'serieId', [serieId]);
  }

  Future<List<SerieCollection?>> getAllBySerieId(List<String> serieIdValues) {
    final values = serieIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'serieId', values);
  }

  List<SerieCollection?> getAllBySerieIdSync(List<String> serieIdValues) {
    final values = serieIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'serieId', values);
  }

  Future<int> deleteAllBySerieId(List<String> serieIdValues) {
    final values = serieIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'serieId', values);
  }

  int deleteAllBySerieIdSync(List<String> serieIdValues) {
    final values = serieIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'serieId', values);
  }

  Future<Id> putBySerieId(SerieCollection object) {
    return putByIndex(r'serieId', object);
  }

  Id putBySerieIdSync(SerieCollection object, {bool saveLinks = true}) {
    return putByIndexSync(r'serieId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllBySerieId(List<SerieCollection> objects) {
    return putAllByIndex(r'serieId', objects);
  }

  List<Id> putAllBySerieIdSync(List<SerieCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'serieId', objects, saveLinks: saveLinks);
  }
}

extension SerieCollectionQueryWhereSort
    on QueryBuilder<SerieCollection, SerieCollection, QWhere> {
  QueryBuilder<SerieCollection, SerieCollection, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension SerieCollectionQueryWhere
    on QueryBuilder<SerieCollection, SerieCollection, QWhereClause> {
  QueryBuilder<SerieCollection, SerieCollection, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterWhereClause>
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

  QueryBuilder<SerieCollection, SerieCollection, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterWhereClause> idBetween(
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

  QueryBuilder<SerieCollection, SerieCollection, QAfterWhereClause>
      serieIdEqualTo(String serieId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'serieId',
        value: [serieId],
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterWhereClause>
      serieIdNotEqualTo(String serieId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'serieId',
              lower: [],
              upper: [serieId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'serieId',
              lower: [serieId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'serieId',
              lower: [serieId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'serieId',
              lower: [],
              upper: [serieId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension SerieCollectionQueryFilter
    on QueryBuilder<SerieCollection, SerieCollection, QFilterCondition> {
  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      averageRatingEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'averageRating',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      averageRatingGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'averageRating',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      averageRatingLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'averageRating',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      averageRatingBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'averageRating',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      budgetEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'budget',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      budgetGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'budget',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      budgetLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'budget',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      budgetBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'budget',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      contentRatingEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'contentRating',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      contentRatingGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'contentRating',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      contentRatingLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'contentRating',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      contentRatingBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'contentRating',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      contentRatingStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'contentRating',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      contentRatingEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'contentRating',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      contentRatingContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'contentRating',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      contentRatingMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'contentRating',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      contentRatingIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'contentRating',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      contentRatingIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'contentRating',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'countriesOfOrigin',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'countriesOfOrigin',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'countriesOfOrigin',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'countriesOfOrigin',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'countriesOfOrigin',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'countriesOfOrigin',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'countriesOfOrigin',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'countriesOfOrigin',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'countriesOfOrigin',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'countriesOfOrigin',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'countriesOfOrigin',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'countriesOfOrigin',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'countriesOfOrigin',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'countriesOfOrigin',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'countriesOfOrigin',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      countriesOfOriginLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'countriesOfOrigin',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      descriptionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      descriptionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      descriptionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      descriptionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'description',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      descriptionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      descriptionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      descriptionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      descriptionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'description',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      descriptionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      descriptionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      endYearEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endYear',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      endYearGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endYear',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      endYearLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endYear',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      endYearBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endYear',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalLinks',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'externalLinks',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'externalLinks',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'externalLinks',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'externalLinks',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'externalLinks',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'externalLinks',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'externalLinks',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalLinks',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'externalLinks',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'externalLinks',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'externalLinks',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'externalLinks',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'externalLinks',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'externalLinks',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      externalLinksLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'externalLinks',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'filmingLocations',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'filmingLocations',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'filmingLocations',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'filmingLocations',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'filmingLocations',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'filmingLocations',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'filmingLocations',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'filmingLocations',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'filmingLocations',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'filmingLocations',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'filmingLocations',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'filmingLocations',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'filmingLocations',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'filmingLocations',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'filmingLocations',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      filmingLocationsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'filmingLocations',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'genres',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'genres',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'genres',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'genres',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'genres',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'genres',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'genres',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'genres',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'genres',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'genres',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'genres',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'genres',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'genres',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'genres',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'genres',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      genresLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'genres',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      grossWorldWideEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'grossWorldWide',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      grossWorldWideGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'grossWorldWide',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      grossWorldWideLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'grossWorldWide',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      grossWorldWideBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'grossWorldWide',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      idIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'id',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      idIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'id',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      idEqualTo(Id? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      idGreaterThan(
    Id? value, {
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

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      idLessThan(
    Id? value, {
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

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      idBetween(
    Id? lower,
    Id? upper, {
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

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'interests',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'interests',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'interests',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'interests',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'interests',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'interests',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'interests',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'interests',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'interests',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'interests',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'interests',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'interests',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'interests',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'interests',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'interests',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      interestsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'interests',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      isAdultEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isAdult',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      numVotesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'numVotes',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      numVotesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'numVotes',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      numVotesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'numVotes',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      numVotesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'numVotes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      originalTitleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'originalTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      originalTitleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'originalTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      originalTitleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'originalTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      originalTitleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'originalTitle',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      originalTitleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'originalTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      originalTitleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'originalTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      originalTitleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'originalTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      originalTitleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'originalTitle',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      originalTitleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'originalTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      originalTitleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'originalTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryImageEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'primaryImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryImageGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'primaryImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryImageLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'primaryImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryImageBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'primaryImage',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryImageStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'primaryImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryImageEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'primaryImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryImageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'primaryImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryImageMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'primaryImage',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryImageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'primaryImage',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryImageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'primaryImage',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryTitleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'primaryTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryTitleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'primaryTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryTitleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'primaryTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryTitleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'primaryTitle',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryTitleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'primaryTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryTitleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'primaryTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryTitleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'primaryTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryTitleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'primaryTitle',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryTitleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'primaryTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      primaryTitleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'primaryTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      releaseDateEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'releaseDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      releaseDateGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'releaseDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      releaseDateLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'releaseDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      releaseDateBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'releaseDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      releaseDateStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'releaseDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      releaseDateEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'releaseDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      releaseDateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'releaseDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      releaseDateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'releaseDate',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      releaseDateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'releaseDate',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      releaseDateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'releaseDate',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      runtimeMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'runtimeMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      runtimeMinutesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'runtimeMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      runtimeMinutesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'runtimeMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      runtimeMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'runtimeMinutes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      serieIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'serieId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      serieIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'serieId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      serieIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'serieId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      serieIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'serieId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      serieIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'serieId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      serieIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'serieId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      serieIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'serieId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      serieIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'serieId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      serieIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'serieId',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      serieIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'serieId',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'spokenLanguages',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'spokenLanguages',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'spokenLanguages',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'spokenLanguages',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'spokenLanguages',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'spokenLanguages',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'spokenLanguages',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'spokenLanguages',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'spokenLanguages',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'spokenLanguages',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'spokenLanguages',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'spokenLanguages',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'spokenLanguages',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'spokenLanguages',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'spokenLanguages',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      spokenLanguagesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'spokenLanguages',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      startYearEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startYear',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      startYearGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startYear',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      startYearLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startYear',
        value: value,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      startYearBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startYear',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      typeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      typeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      typeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      typeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'type',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      typeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      typeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      typeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      typeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'type',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      typeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      typeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'type',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      urlEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      urlGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      urlLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      urlBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'url',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      urlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      urlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      urlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      urlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'url',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      urlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'url',
        value: '',
      ));
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      urlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'url',
        value: '',
      ));
    });
  }
}

extension SerieCollectionQueryObject
    on QueryBuilder<SerieCollection, SerieCollection, QFilterCondition> {}

extension SerieCollectionQueryLinks
    on QueryBuilder<SerieCollection, SerieCollection, QFilterCondition> {
  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      productionCompanies(FilterQuery<ProductionCompanyCollection> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'productionCompanies');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      productionCompaniesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
          r'productionCompanies', length, true, length, true);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      productionCompaniesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'productionCompanies', 0, true, 0, true);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      productionCompaniesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'productionCompanies', 0, false, 999999, true);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      productionCompaniesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'productionCompanies', 0, true, length, include);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      productionCompaniesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
          r'productionCompanies', length, include, 999999, true);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterFilterCondition>
      productionCompaniesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
          r'productionCompanies', lower, includeLower, upper, includeUpper);
    });
  }
}

extension SerieCollectionQuerySortBy
    on QueryBuilder<SerieCollection, SerieCollection, QSortBy> {
  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByAverageRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageRating', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByAverageRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageRating', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> sortByBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'budget', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByBudgetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'budget', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByContentRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'contentRating', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByContentRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'contentRating', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> sortByEndYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endYear', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByEndYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endYear', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByGrossWorldWide() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grossWorldWide', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByGrossWorldWideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grossWorldWide', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> sortByIsAdult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAdult', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByIsAdultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAdult', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByNumVotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'numVotes', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByNumVotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'numVotes', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByOriginalTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalTitle', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByOriginalTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalTitle', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByPrimaryImage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryImage', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByPrimaryImageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryImage', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByPrimaryTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryTitle', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByPrimaryTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryTitle', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByReleaseDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'releaseDate', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByReleaseDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'releaseDate', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByRuntimeMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'runtimeMinutes', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByRuntimeMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'runtimeMinutes', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> sortBySerieId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serieId', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortBySerieIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serieId', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByStartYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startYear', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByStartYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startYear', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> sortByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      sortByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> sortByUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> sortByUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.desc);
    });
  }
}

extension SerieCollectionQuerySortThenBy
    on QueryBuilder<SerieCollection, SerieCollection, QSortThenBy> {
  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByAverageRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageRating', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByAverageRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageRating', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> thenByBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'budget', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByBudgetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'budget', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByContentRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'contentRating', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByContentRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'contentRating', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> thenByEndYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endYear', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByEndYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endYear', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByGrossWorldWide() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grossWorldWide', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByGrossWorldWideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grossWorldWide', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> thenByIsAdult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAdult', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByIsAdultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAdult', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByNumVotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'numVotes', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByNumVotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'numVotes', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByOriginalTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalTitle', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByOriginalTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalTitle', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByPrimaryImage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryImage', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByPrimaryImageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryImage', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByPrimaryTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryTitle', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByPrimaryTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryTitle', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByReleaseDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'releaseDate', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByReleaseDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'releaseDate', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByRuntimeMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'runtimeMinutes', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByRuntimeMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'runtimeMinutes', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> thenBySerieId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serieId', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenBySerieIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serieId', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByStartYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startYear', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByStartYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startYear', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> thenByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy>
      thenByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> thenByUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.asc);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QAfterSortBy> thenByUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.desc);
    });
  }
}

extension SerieCollectionQueryWhereDistinct
    on QueryBuilder<SerieCollection, SerieCollection, QDistinct> {
  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByAverageRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'averageRating');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct> distinctByBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'budget');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByContentRating({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'contentRating',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByCountriesOfOrigin() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'countriesOfOrigin');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByDescription({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'description', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByEndYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endYear');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByExternalLinks() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'externalLinks');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByFilmingLocations() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'filmingLocations');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct> distinctByGenres() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'genres');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByGrossWorldWide() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'grossWorldWide');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByInterests() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'interests');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByIsAdult() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isAdult');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByNumVotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'numVotes');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByOriginalTitle({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'originalTitle',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByPrimaryImage({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'primaryImage', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByPrimaryTitle({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'primaryTitle', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByReleaseDate({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'releaseDate', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByRuntimeMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'runtimeMinutes');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct> distinctBySerieId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'serieId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctBySpokenLanguages() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'spokenLanguages');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct>
      distinctByStartYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startYear');
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct> distinctByType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'type', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SerieCollection, SerieCollection, QDistinct> distinctByUrl(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'url', caseSensitive: caseSensitive);
    });
  }
}

extension SerieCollectionQueryProperty
    on QueryBuilder<SerieCollection, SerieCollection, QQueryProperty> {
  QueryBuilder<SerieCollection, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<SerieCollection, double, QQueryOperations>
      averageRatingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'averageRating');
    });
  }

  QueryBuilder<SerieCollection, int, QQueryOperations> budgetProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'budget');
    });
  }

  QueryBuilder<SerieCollection, String, QQueryOperations>
      contentRatingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'contentRating');
    });
  }

  QueryBuilder<SerieCollection, List<String>, QQueryOperations>
      countriesOfOriginProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'countriesOfOrigin');
    });
  }

  QueryBuilder<SerieCollection, String, QQueryOperations>
      descriptionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'description');
    });
  }

  QueryBuilder<SerieCollection, int, QQueryOperations> endYearProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endYear');
    });
  }

  QueryBuilder<SerieCollection, List<String>, QQueryOperations>
      externalLinksProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'externalLinks');
    });
  }

  QueryBuilder<SerieCollection, List<String>, QQueryOperations>
      filmingLocationsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'filmingLocations');
    });
  }

  QueryBuilder<SerieCollection, List<String>, QQueryOperations>
      genresProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'genres');
    });
  }

  QueryBuilder<SerieCollection, int, QQueryOperations>
      grossWorldWideProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'grossWorldWide');
    });
  }

  QueryBuilder<SerieCollection, List<String>, QQueryOperations>
      interestsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'interests');
    });
  }

  QueryBuilder<SerieCollection, bool, QQueryOperations> isAdultProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isAdult');
    });
  }

  QueryBuilder<SerieCollection, int, QQueryOperations> numVotesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'numVotes');
    });
  }

  QueryBuilder<SerieCollection, String, QQueryOperations>
      originalTitleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'originalTitle');
    });
  }

  QueryBuilder<SerieCollection, String, QQueryOperations>
      primaryImageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'primaryImage');
    });
  }

  QueryBuilder<SerieCollection, String, QQueryOperations>
      primaryTitleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'primaryTitle');
    });
  }

  QueryBuilder<SerieCollection, String, QQueryOperations>
      releaseDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'releaseDate');
    });
  }

  QueryBuilder<SerieCollection, int, QQueryOperations>
      runtimeMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'runtimeMinutes');
    });
  }

  QueryBuilder<SerieCollection, String, QQueryOperations> serieIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'serieId');
    });
  }

  QueryBuilder<SerieCollection, List<String>, QQueryOperations>
      spokenLanguagesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'spokenLanguages');
    });
  }

  QueryBuilder<SerieCollection, int, QQueryOperations> startYearProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startYear');
    });
  }

  QueryBuilder<SerieCollection, String, QQueryOperations> typeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'type');
    });
  }

  QueryBuilder<SerieCollection, String, QQueryOperations> urlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'url');
    });
  }
}
