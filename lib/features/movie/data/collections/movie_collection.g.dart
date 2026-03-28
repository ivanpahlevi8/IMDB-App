// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetMovieCollectionCollection on Isar {
  IsarCollection<MovieCollection> get movieCollections => this.collection();
}

const MovieCollectionSchema = CollectionSchema(
  name: r'MovieCollection',
  id: 8112318239146378176,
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
    r'movieInputId': PropertySchema(
      id: 12,
      name: r'movieInputId',
      type: IsarType.string,
    ),
    r'numVotes': PropertySchema(
      id: 13,
      name: r'numVotes',
      type: IsarType.long,
    ),
    r'originalTitle': PropertySchema(
      id: 14,
      name: r'originalTitle',
      type: IsarType.string,
    ),
    r'primaryImage': PropertySchema(
      id: 15,
      name: r'primaryImage',
      type: IsarType.string,
    ),
    r'primaryTitle': PropertySchema(
      id: 16,
      name: r'primaryTitle',
      type: IsarType.string,
    ),
    r'releaseDate': PropertySchema(
      id: 17,
      name: r'releaseDate',
      type: IsarType.string,
    ),
    r'runtimeMinutes': PropertySchema(
      id: 18,
      name: r'runtimeMinutes',
      type: IsarType.long,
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
  estimateSize: _movieCollectionEstimateSize,
  serialize: _movieCollectionSerialize,
  deserialize: _movieCollectionDeserialize,
  deserializeProp: _movieCollectionDeserializeProp,
  idName: r'movieId',
  indexes: {
    r'movieInputId': IndexSchema(
      id: 6338356533758212451,
      name: r'movieInputId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'movieInputId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'url': IndexSchema(
      id: -5756857009679432345,
      name: r'url',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'url',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'primaryTitle': IndexSchema(
      id: 6627436659770626929,
      name: r'primaryTitle',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'primaryTitle',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'type_primaryTitle_originalTitle': IndexSchema(
      id: 2872703472957457616,
      name: r'type_primaryTitle_originalTitle',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'type',
          type: IndexType.hash,
          caseSensitive: true,
        ),
        IndexPropertySchema(
          name: r'primaryTitle',
          type: IndexType.hash,
          caseSensitive: true,
        ),
        IndexPropertySchema(
          name: r'originalTitle',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {
    r'productionCompanyCollection': LinkSchema(
      id: -6807472992340526426,
      name: r'productionCompanyCollection',
      target: r'ProductionCompanyCollection',
      single: false,
    )
  },
  embeddedSchemas: {},
  getId: _movieCollectionGetId,
  getLinks: _movieCollectionGetLinks,
  attach: _movieCollectionAttach,
  version: '3.1.0+1',
);

int _movieCollectionEstimateSize(
  MovieCollection object,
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
  bytesCount += 3 + object.movieInputId.length * 3;
  bytesCount += 3 + object.originalTitle.length * 3;
  bytesCount += 3 + object.primaryImage.length * 3;
  bytesCount += 3 + object.primaryTitle.length * 3;
  bytesCount += 3 + object.releaseDate.length * 3;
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

void _movieCollectionSerialize(
  MovieCollection object,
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
  writer.writeString(offsets[12], object.movieInputId);
  writer.writeLong(offsets[13], object.numVotes);
  writer.writeString(offsets[14], object.originalTitle);
  writer.writeString(offsets[15], object.primaryImage);
  writer.writeString(offsets[16], object.primaryTitle);
  writer.writeString(offsets[17], object.releaseDate);
  writer.writeLong(offsets[18], object.runtimeMinutes);
  writer.writeStringList(offsets[19], object.spokenLanguages);
  writer.writeLong(offsets[20], object.startYear);
  writer.writeString(offsets[21], object.type);
  writer.writeString(offsets[22], object.url);
}

MovieCollection _movieCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = MovieCollection();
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
  object.interests = reader.readStringList(offsets[10]) ?? [];
  object.isAdult = reader.readBool(offsets[11]);
  object.movieId = id;
  object.movieInputId = reader.readString(offsets[12]);
  object.numVotes = reader.readLong(offsets[13]);
  object.originalTitle = reader.readString(offsets[14]);
  object.primaryImage = reader.readString(offsets[15]);
  object.primaryTitle = reader.readString(offsets[16]);
  object.releaseDate = reader.readString(offsets[17]);
  object.runtimeMinutes = reader.readLong(offsets[18]);
  object.spokenLanguages = reader.readStringList(offsets[19]) ?? [];
  object.startYear = reader.readLong(offsets[20]);
  object.type = reader.readString(offsets[21]);
  object.url = reader.readString(offsets[22]);
  return object;
}

P _movieCollectionDeserializeProp<P>(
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
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readLong(offset)) as P;
    case 14:
      return (reader.readString(offset)) as P;
    case 15:
      return (reader.readString(offset)) as P;
    case 16:
      return (reader.readString(offset)) as P;
    case 17:
      return (reader.readString(offset)) as P;
    case 18:
      return (reader.readLong(offset)) as P;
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

Id _movieCollectionGetId(MovieCollection object) {
  return object.movieId ?? Isar.autoIncrement;
}

List<IsarLinkBase<dynamic>> _movieCollectionGetLinks(MovieCollection object) {
  return [object.productionCompanyCollection];
}

void _movieCollectionAttach(
    IsarCollection<dynamic> col, Id id, MovieCollection object) {
  object.movieId = id;
  object.productionCompanyCollection.attach(
      col,
      col.isar.collection<ProductionCompanyCollection>(),
      r'productionCompanyCollection',
      id);
}

extension MovieCollectionByIndex on IsarCollection<MovieCollection> {
  Future<MovieCollection?> getByMovieInputId(String movieInputId) {
    return getByIndex(r'movieInputId', [movieInputId]);
  }

  MovieCollection? getByMovieInputIdSync(String movieInputId) {
    return getByIndexSync(r'movieInputId', [movieInputId]);
  }

  Future<bool> deleteByMovieInputId(String movieInputId) {
    return deleteByIndex(r'movieInputId', [movieInputId]);
  }

  bool deleteByMovieInputIdSync(String movieInputId) {
    return deleteByIndexSync(r'movieInputId', [movieInputId]);
  }

  Future<List<MovieCollection?>> getAllByMovieInputId(
      List<String> movieInputIdValues) {
    final values = movieInputIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'movieInputId', values);
  }

  List<MovieCollection?> getAllByMovieInputIdSync(
      List<String> movieInputIdValues) {
    final values = movieInputIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'movieInputId', values);
  }

  Future<int> deleteAllByMovieInputId(List<String> movieInputIdValues) {
    final values = movieInputIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'movieInputId', values);
  }

  int deleteAllByMovieInputIdSync(List<String> movieInputIdValues) {
    final values = movieInputIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'movieInputId', values);
  }

  Future<Id> putByMovieInputId(MovieCollection object) {
    return putByIndex(r'movieInputId', object);
  }

  Id putByMovieInputIdSync(MovieCollection object, {bool saveLinks = true}) {
    return putByIndexSync(r'movieInputId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByMovieInputId(List<MovieCollection> objects) {
    return putAllByIndex(r'movieInputId', objects);
  }

  List<Id> putAllByMovieInputIdSync(List<MovieCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'movieInputId', objects, saveLinks: saveLinks);
  }

  Future<MovieCollection?> getByUrl(String url) {
    return getByIndex(r'url', [url]);
  }

  MovieCollection? getByUrlSync(String url) {
    return getByIndexSync(r'url', [url]);
  }

  Future<bool> deleteByUrl(String url) {
    return deleteByIndex(r'url', [url]);
  }

  bool deleteByUrlSync(String url) {
    return deleteByIndexSync(r'url', [url]);
  }

  Future<List<MovieCollection?>> getAllByUrl(List<String> urlValues) {
    final values = urlValues.map((e) => [e]).toList();
    return getAllByIndex(r'url', values);
  }

  List<MovieCollection?> getAllByUrlSync(List<String> urlValues) {
    final values = urlValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'url', values);
  }

  Future<int> deleteAllByUrl(List<String> urlValues) {
    final values = urlValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'url', values);
  }

  int deleteAllByUrlSync(List<String> urlValues) {
    final values = urlValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'url', values);
  }

  Future<Id> putByUrl(MovieCollection object) {
    return putByIndex(r'url', object);
  }

  Id putByUrlSync(MovieCollection object, {bool saveLinks = true}) {
    return putByIndexSync(r'url', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByUrl(List<MovieCollection> objects) {
    return putAllByIndex(r'url', objects);
  }

  List<Id> putAllByUrlSync(List<MovieCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'url', objects, saveLinks: saveLinks);
  }
}

extension MovieCollectionQueryWhereSort
    on QueryBuilder<MovieCollection, MovieCollection, QWhere> {
  QueryBuilder<MovieCollection, MovieCollection, QAfterWhere> anyMovieId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension MovieCollectionQueryWhere
    on QueryBuilder<MovieCollection, MovieCollection, QWhereClause> {
  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      movieIdEqualTo(Id movieId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: movieId,
        upper: movieId,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      movieIdNotEqualTo(Id movieId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: movieId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: movieId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: movieId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: movieId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      movieIdGreaterThan(Id movieId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: movieId, includeLower: include),
      );
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      movieIdLessThan(Id movieId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: movieId, includeUpper: include),
      );
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      movieIdBetween(
    Id lowerMovieId,
    Id upperMovieId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerMovieId,
        includeLower: includeLower,
        upper: upperMovieId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      movieInputIdEqualTo(String movieInputId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'movieInputId',
        value: [movieInputId],
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      movieInputIdNotEqualTo(String movieInputId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'movieInputId',
              lower: [],
              upper: [movieInputId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'movieInputId',
              lower: [movieInputId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'movieInputId',
              lower: [movieInputId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'movieInputId',
              lower: [],
              upper: [movieInputId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause> urlEqualTo(
      String url) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'url',
        value: [url],
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      urlNotEqualTo(String url) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'url',
              lower: [],
              upper: [url],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'url',
              lower: [url],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'url',
              lower: [url],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'url',
              lower: [],
              upper: [url],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      primaryTitleEqualTo(String primaryTitle) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'primaryTitle',
        value: [primaryTitle],
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      primaryTitleNotEqualTo(String primaryTitle) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'primaryTitle',
              lower: [],
              upper: [primaryTitle],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'primaryTitle',
              lower: [primaryTitle],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'primaryTitle',
              lower: [primaryTitle],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'primaryTitle',
              lower: [],
              upper: [primaryTitle],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      typeEqualToAnyPrimaryTitleOriginalTitle(String type) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'type_primaryTitle_originalTitle',
        value: [type],
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      typeNotEqualToAnyPrimaryTitleOriginalTitle(String type) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [],
              upper: [type],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [type],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [type],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [],
              upper: [type],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      typePrimaryTitleEqualToAnyOriginalTitle(
          String type, String primaryTitle) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'type_primaryTitle_originalTitle',
        value: [type, primaryTitle],
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      typeEqualToPrimaryTitleNotEqualToAnyOriginalTitle(
          String type, String primaryTitle) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [type],
              upper: [type, primaryTitle],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [type, primaryTitle],
              includeLower: false,
              upper: [type],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [type, primaryTitle],
              includeLower: false,
              upper: [type],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [type],
              upper: [type, primaryTitle],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      typePrimaryTitleOriginalTitleEqualTo(
          String type, String primaryTitle, String originalTitle) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'type_primaryTitle_originalTitle',
        value: [type, primaryTitle, originalTitle],
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterWhereClause>
      typePrimaryTitleEqualToOriginalTitleNotEqualTo(
          String type, String primaryTitle, String originalTitle) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [type, primaryTitle],
              upper: [type, primaryTitle, originalTitle],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [type, primaryTitle, originalTitle],
              includeLower: false,
              upper: [type, primaryTitle],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [type, primaryTitle, originalTitle],
              includeLower: false,
              upper: [type, primaryTitle],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'type_primaryTitle_originalTitle',
              lower: [type, primaryTitle],
              upper: [type, primaryTitle, originalTitle],
              includeUpper: false,
            ));
      }
    });
  }
}

extension MovieCollectionQueryFilter
    on QueryBuilder<MovieCollection, MovieCollection, QFilterCondition> {
  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      budgetEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'budget',
        value: value,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      contentRatingContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'contentRating',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      contentRatingMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'contentRating',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      contentRatingIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'contentRating',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      contentRatingIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'contentRating',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      countriesOfOriginElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'countriesOfOrigin',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      countriesOfOriginElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'countriesOfOrigin',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      descriptionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'description',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      descriptionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'description',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      descriptionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      descriptionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'description',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      endYearEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endYear',
        value: value,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      externalLinksElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'externalLinks',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      externalLinksElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'externalLinks',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      externalLinksElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'externalLinks',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      externalLinksElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'externalLinks',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      filmingLocationsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'filmingLocations',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      filmingLocationsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'filmingLocations',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      genresElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'genres',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      genresElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'genres',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      genresElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'genres',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      genresElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'genres',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      grossWorldWideEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'grossWorldWide',
        value: value,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      interestsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'interests',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      interestsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'interests',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      interestsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'interests',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      interestsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'interests',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      isAdultEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isAdult',
        value: value,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'movieId',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'movieId',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieIdEqualTo(Id? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'movieId',
        value: value,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieIdGreaterThan(
    Id? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'movieId',
        value: value,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieIdLessThan(
    Id? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'movieId',
        value: value,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieIdBetween(
    Id? lower,
    Id? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'movieId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieInputIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'movieInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieInputIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'movieInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieInputIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'movieInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieInputIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'movieInputId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieInputIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'movieInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieInputIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'movieInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieInputIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'movieInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieInputIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'movieInputId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieInputIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'movieInputId',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      movieInputIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'movieInputId',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      numVotesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'numVotes',
        value: value,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      originalTitleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'originalTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      originalTitleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'originalTitle',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      originalTitleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'originalTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      originalTitleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'originalTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      primaryImageContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'primaryImage',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      primaryImageMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'primaryImage',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      primaryImageIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'primaryImage',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      primaryImageIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'primaryImage',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      primaryTitleContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'primaryTitle',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      primaryTitleMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'primaryTitle',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      primaryTitleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'primaryTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      primaryTitleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'primaryTitle',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      releaseDateContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'releaseDate',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      releaseDateMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'releaseDate',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      releaseDateIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'releaseDate',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      releaseDateIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'releaseDate',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      runtimeMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'runtimeMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      spokenLanguagesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'spokenLanguages',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      spokenLanguagesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'spokenLanguages',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      startYearEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startYear',
        value: value,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      typeContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'type',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      typeMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'type',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      typeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      typeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'type',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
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

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      urlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'url',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      urlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'url',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      urlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'url',
        value: '',
      ));
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      urlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'url',
        value: '',
      ));
    });
  }
}

extension MovieCollectionQueryObject
    on QueryBuilder<MovieCollection, MovieCollection, QFilterCondition> {}

extension MovieCollectionQueryLinks
    on QueryBuilder<MovieCollection, MovieCollection, QFilterCondition> {
  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      productionCompanyCollection(FilterQuery<ProductionCompanyCollection> q) {
    return QueryBuilder.apply(this, (query) {
      return query.link(q, r'productionCompanyCollection');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      productionCompanyCollectionLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
          r'productionCompanyCollection', length, true, length, true);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      productionCompanyCollectionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'productionCompanyCollection', 0, true, 0, true);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      productionCompanyCollectionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
          r'productionCompanyCollection', 0, false, 999999, true);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      productionCompanyCollectionLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
          r'productionCompanyCollection', 0, true, length, include);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      productionCompanyCollectionLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(
          r'productionCompanyCollection', length, include, 999999, true);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterFilterCondition>
      productionCompanyCollectionLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.linkLength(r'productionCompanyCollection', lower,
          includeLower, upper, includeUpper);
    });
  }
}

extension MovieCollectionQuerySortBy
    on QueryBuilder<MovieCollection, MovieCollection, QSortBy> {
  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByAverageRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageRating', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByAverageRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageRating', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> sortByBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'budget', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByBudgetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'budget', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByContentRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'contentRating', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByContentRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'contentRating', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> sortByEndYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endYear', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByEndYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endYear', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByGrossWorldWide() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grossWorldWide', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByGrossWorldWideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grossWorldWide', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> sortByIsAdult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAdult', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByIsAdultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAdult', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByMovieInputId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'movieInputId', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByMovieInputIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'movieInputId', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByNumVotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'numVotes', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByNumVotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'numVotes', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByOriginalTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalTitle', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByOriginalTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalTitle', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByPrimaryImage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryImage', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByPrimaryImageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryImage', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByPrimaryTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryTitle', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByPrimaryTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryTitle', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByReleaseDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'releaseDate', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByReleaseDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'releaseDate', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByRuntimeMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'runtimeMinutes', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByRuntimeMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'runtimeMinutes', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByStartYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startYear', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByStartYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startYear', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> sortByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      sortByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> sortByUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> sortByUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.desc);
    });
  }
}

extension MovieCollectionQuerySortThenBy
    on QueryBuilder<MovieCollection, MovieCollection, QSortThenBy> {
  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByAverageRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageRating', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByAverageRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'averageRating', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> thenByBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'budget', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByBudgetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'budget', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByContentRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'contentRating', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByContentRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'contentRating', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByDescription() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByDescriptionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'description', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> thenByEndYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endYear', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByEndYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endYear', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByGrossWorldWide() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grossWorldWide', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByGrossWorldWideDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'grossWorldWide', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> thenByIsAdult() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAdult', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByIsAdultDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isAdult', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> thenByMovieId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'movieId', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByMovieIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'movieId', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByMovieInputId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'movieInputId', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByMovieInputIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'movieInputId', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByNumVotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'numVotes', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByNumVotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'numVotes', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByOriginalTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalTitle', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByOriginalTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalTitle', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByPrimaryImage() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryImage', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByPrimaryImageDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryImage', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByPrimaryTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryTitle', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByPrimaryTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'primaryTitle', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByReleaseDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'releaseDate', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByReleaseDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'releaseDate', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByRuntimeMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'runtimeMinutes', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByRuntimeMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'runtimeMinutes', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByStartYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startYear', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByStartYearDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startYear', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> thenByType() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy>
      thenByTypeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'type', Sort.desc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> thenByUrl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.asc);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QAfterSortBy> thenByUrlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'url', Sort.desc);
    });
  }
}

extension MovieCollectionQueryWhereDistinct
    on QueryBuilder<MovieCollection, MovieCollection, QDistinct> {
  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByAverageRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'averageRating');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct> distinctByBudget() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'budget');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByContentRating({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'contentRating',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByCountriesOfOrigin() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'countriesOfOrigin');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByDescription({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'description', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByEndYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endYear');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByExternalLinks() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'externalLinks');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByFilmingLocations() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'filmingLocations');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct> distinctByGenres() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'genres');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByGrossWorldWide() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'grossWorldWide');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByInterests() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'interests');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByIsAdult() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isAdult');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByMovieInputId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'movieInputId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByNumVotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'numVotes');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByOriginalTitle({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'originalTitle',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByPrimaryImage({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'primaryImage', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByPrimaryTitle({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'primaryTitle', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByReleaseDate({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'releaseDate', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByRuntimeMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'runtimeMinutes');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctBySpokenLanguages() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'spokenLanguages');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct>
      distinctByStartYear() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startYear');
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct> distinctByType(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'type', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MovieCollection, MovieCollection, QDistinct> distinctByUrl(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'url', caseSensitive: caseSensitive);
    });
  }
}

extension MovieCollectionQueryProperty
    on QueryBuilder<MovieCollection, MovieCollection, QQueryProperty> {
  QueryBuilder<MovieCollection, int, QQueryOperations> movieIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'movieId');
    });
  }

  QueryBuilder<MovieCollection, double, QQueryOperations>
      averageRatingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'averageRating');
    });
  }

  QueryBuilder<MovieCollection, int, QQueryOperations> budgetProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'budget');
    });
  }

  QueryBuilder<MovieCollection, String, QQueryOperations>
      contentRatingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'contentRating');
    });
  }

  QueryBuilder<MovieCollection, List<String>, QQueryOperations>
      countriesOfOriginProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'countriesOfOrigin');
    });
  }

  QueryBuilder<MovieCollection, String, QQueryOperations>
      descriptionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'description');
    });
  }

  QueryBuilder<MovieCollection, int, QQueryOperations> endYearProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endYear');
    });
  }

  QueryBuilder<MovieCollection, List<String>, QQueryOperations>
      externalLinksProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'externalLinks');
    });
  }

  QueryBuilder<MovieCollection, List<String>, QQueryOperations>
      filmingLocationsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'filmingLocations');
    });
  }

  QueryBuilder<MovieCollection, List<String>, QQueryOperations>
      genresProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'genres');
    });
  }

  QueryBuilder<MovieCollection, int, QQueryOperations>
      grossWorldWideProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'grossWorldWide');
    });
  }

  QueryBuilder<MovieCollection, List<String>, QQueryOperations>
      interestsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'interests');
    });
  }

  QueryBuilder<MovieCollection, bool, QQueryOperations> isAdultProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isAdult');
    });
  }

  QueryBuilder<MovieCollection, String, QQueryOperations>
      movieInputIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'movieInputId');
    });
  }

  QueryBuilder<MovieCollection, int, QQueryOperations> numVotesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'numVotes');
    });
  }

  QueryBuilder<MovieCollection, String, QQueryOperations>
      originalTitleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'originalTitle');
    });
  }

  QueryBuilder<MovieCollection, String, QQueryOperations>
      primaryImageProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'primaryImage');
    });
  }

  QueryBuilder<MovieCollection, String, QQueryOperations>
      primaryTitleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'primaryTitle');
    });
  }

  QueryBuilder<MovieCollection, String, QQueryOperations>
      releaseDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'releaseDate');
    });
  }

  QueryBuilder<MovieCollection, int, QQueryOperations>
      runtimeMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'runtimeMinutes');
    });
  }

  QueryBuilder<MovieCollection, List<String>, QQueryOperations>
      spokenLanguagesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'spokenLanguages');
    });
  }

  QueryBuilder<MovieCollection, int, QQueryOperations> startYearProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startYear');
    });
  }

  QueryBuilder<MovieCollection, String, QQueryOperations> typeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'type');
    });
  }

  QueryBuilder<MovieCollection, String, QQueryOperations> urlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'url');
    });
  }
}
