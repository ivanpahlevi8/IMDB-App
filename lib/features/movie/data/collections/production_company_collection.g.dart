// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_company_collection.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetProductionCompanyCollectionCollection on Isar {
  IsarCollection<ProductionCompanyCollection>
      get productionCompanyCollections => this.collection();
}

const ProductionCompanyCollectionSchema = CollectionSchema(
  name: r'ProductionCompanyCollection',
  id: -1388002533194003612,
  properties: {
    r'companyInputId': PropertySchema(
      id: 0,
      name: r'companyInputId',
      type: IsarType.string,
    ),
    r'companyName': PropertySchema(
      id: 1,
      name: r'companyName',
      type: IsarType.string,
    )
  },
  estimateSize: _productionCompanyCollectionEstimateSize,
  serialize: _productionCompanyCollectionSerialize,
  deserialize: _productionCompanyCollectionDeserialize,
  deserializeProp: _productionCompanyCollectionDeserializeProp,
  idName: r'productionCompanyId',
  indexes: {
    r'companyInputId': IndexSchema(
      id: 4225673357324253006,
      name: r'companyInputId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'companyInputId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'companyName': IndexSchema(
      id: 6530936739720993813,
      name: r'companyName',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'companyName',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _productionCompanyCollectionGetId,
  getLinks: _productionCompanyCollectionGetLinks,
  attach: _productionCompanyCollectionAttach,
  version: '3.1.0+1',
);

int _productionCompanyCollectionEstimateSize(
  ProductionCompanyCollection object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.companyInputId.length * 3;
  bytesCount += 3 + object.companyName.length * 3;
  return bytesCount;
}

void _productionCompanyCollectionSerialize(
  ProductionCompanyCollection object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.companyInputId);
  writer.writeString(offsets[1], object.companyName);
}

ProductionCompanyCollection _productionCompanyCollectionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ProductionCompanyCollection();
  object.companyInputId = reader.readString(offsets[0]);
  object.companyName = reader.readString(offsets[1]);
  object.productionCompanyId = id;
  return object;
}

P _productionCompanyCollectionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _productionCompanyCollectionGetId(ProductionCompanyCollection object) {
  return object.productionCompanyId ?? Isar.autoIncrement;
}

List<IsarLinkBase<dynamic>> _productionCompanyCollectionGetLinks(
    ProductionCompanyCollection object) {
  return [];
}

void _productionCompanyCollectionAttach(
    IsarCollection<dynamic> col, Id id, ProductionCompanyCollection object) {
  object.productionCompanyId = id;
}

extension ProductionCompanyCollectionByIndex
    on IsarCollection<ProductionCompanyCollection> {
  Future<ProductionCompanyCollection?> getByCompanyInputId(
      String companyInputId) {
    return getByIndex(r'companyInputId', [companyInputId]);
  }

  ProductionCompanyCollection? getByCompanyInputIdSync(String companyInputId) {
    return getByIndexSync(r'companyInputId', [companyInputId]);
  }

  Future<bool> deleteByCompanyInputId(String companyInputId) {
    return deleteByIndex(r'companyInputId', [companyInputId]);
  }

  bool deleteByCompanyInputIdSync(String companyInputId) {
    return deleteByIndexSync(r'companyInputId', [companyInputId]);
  }

  Future<List<ProductionCompanyCollection?>> getAllByCompanyInputId(
      List<String> companyInputIdValues) {
    final values = companyInputIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'companyInputId', values);
  }

  List<ProductionCompanyCollection?> getAllByCompanyInputIdSync(
      List<String> companyInputIdValues) {
    final values = companyInputIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'companyInputId', values);
  }

  Future<int> deleteAllByCompanyInputId(List<String> companyInputIdValues) {
    final values = companyInputIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'companyInputId', values);
  }

  int deleteAllByCompanyInputIdSync(List<String> companyInputIdValues) {
    final values = companyInputIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'companyInputId', values);
  }

  Future<Id> putByCompanyInputId(ProductionCompanyCollection object) {
    return putByIndex(r'companyInputId', object);
  }

  Id putByCompanyInputIdSync(ProductionCompanyCollection object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'companyInputId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByCompanyInputId(
      List<ProductionCompanyCollection> objects) {
    return putAllByIndex(r'companyInputId', objects);
  }

  List<Id> putAllByCompanyInputIdSync(List<ProductionCompanyCollection> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'companyInputId', objects, saveLinks: saveLinks);
  }
}

extension ProductionCompanyCollectionQueryWhereSort on QueryBuilder<
    ProductionCompanyCollection, ProductionCompanyCollection, QWhere> {
  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterWhere> anyProductionCompanyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ProductionCompanyCollectionQueryWhere on QueryBuilder<
    ProductionCompanyCollection, ProductionCompanyCollection, QWhereClause> {
  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterWhereClause> productionCompanyIdEqualTo(Id productionCompanyId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: productionCompanyId,
        upper: productionCompanyId,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterWhereClause> productionCompanyIdNotEqualTo(Id productionCompanyId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(
                  upper: productionCompanyId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(
                  lower: productionCompanyId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(
                  lower: productionCompanyId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(
                  upper: productionCompanyId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
          QAfterWhereClause>
      productionCompanyIdGreaterThan(Id productionCompanyId,
          {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(
            lower: productionCompanyId, includeLower: include),
      );
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
          QAfterWhereClause>
      productionCompanyIdLessThan(Id productionCompanyId,
          {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(
            upper: productionCompanyId, includeUpper: include),
      );
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterWhereClause> productionCompanyIdBetween(
    Id lowerProductionCompanyId,
    Id upperProductionCompanyId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerProductionCompanyId,
        includeLower: includeLower,
        upper: upperProductionCompanyId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterWhereClause> companyInputIdEqualTo(String companyInputId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'companyInputId',
        value: [companyInputId],
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterWhereClause> companyInputIdNotEqualTo(String companyInputId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'companyInputId',
              lower: [],
              upper: [companyInputId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'companyInputId',
              lower: [companyInputId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'companyInputId',
              lower: [companyInputId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'companyInputId',
              lower: [],
              upper: [companyInputId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterWhereClause> companyNameEqualTo(String companyName) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'companyName',
        value: [companyName],
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterWhereClause> companyNameNotEqualTo(String companyName) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'companyName',
              lower: [],
              upper: [companyName],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'companyName',
              lower: [companyName],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'companyName',
              lower: [companyName],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'companyName',
              lower: [],
              upper: [companyName],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ProductionCompanyCollectionQueryFilter on QueryBuilder<
    ProductionCompanyCollection,
    ProductionCompanyCollection,
    QFilterCondition> {
  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyInputIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'companyInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyInputIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'companyInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyInputIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'companyInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyInputIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'companyInputId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyInputIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'companyInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyInputIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'companyInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
          QAfterFilterCondition>
      companyInputIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'companyInputId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
          QAfterFilterCondition>
      companyInputIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'companyInputId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyInputIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'companyInputId',
        value: '',
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyInputIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'companyInputId',
        value: '',
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyNameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'companyName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyNameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'companyName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyNameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'companyName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyNameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'companyName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'companyName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'companyName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
          QAfterFilterCondition>
      companyNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'companyName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
          QAfterFilterCondition>
      companyNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'companyName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'companyName',
        value: '',
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> companyNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'companyName',
        value: '',
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> productionCompanyIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'productionCompanyId',
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> productionCompanyIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'productionCompanyId',
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> productionCompanyIdEqualTo(Id? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'productionCompanyId',
        value: value,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> productionCompanyIdGreaterThan(
    Id? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'productionCompanyId',
        value: value,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> productionCompanyIdLessThan(
    Id? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'productionCompanyId',
        value: value,
      ));
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterFilterCondition> productionCompanyIdBetween(
    Id? lower,
    Id? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'productionCompanyId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ProductionCompanyCollectionQueryObject on QueryBuilder<
    ProductionCompanyCollection,
    ProductionCompanyCollection,
    QFilterCondition> {}

extension ProductionCompanyCollectionQueryLinks on QueryBuilder<
    ProductionCompanyCollection,
    ProductionCompanyCollection,
    QFilterCondition> {}

extension ProductionCompanyCollectionQuerySortBy on QueryBuilder<
    ProductionCompanyCollection, ProductionCompanyCollection, QSortBy> {
  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterSortBy> sortByCompanyInputId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'companyInputId', Sort.asc);
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterSortBy> sortByCompanyInputIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'companyInputId', Sort.desc);
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterSortBy> sortByCompanyName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'companyName', Sort.asc);
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterSortBy> sortByCompanyNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'companyName', Sort.desc);
    });
  }
}

extension ProductionCompanyCollectionQuerySortThenBy on QueryBuilder<
    ProductionCompanyCollection, ProductionCompanyCollection, QSortThenBy> {
  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterSortBy> thenByCompanyInputId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'companyInputId', Sort.asc);
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterSortBy> thenByCompanyInputIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'companyInputId', Sort.desc);
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterSortBy> thenByCompanyName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'companyName', Sort.asc);
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterSortBy> thenByCompanyNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'companyName', Sort.desc);
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterSortBy> thenByProductionCompanyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productionCompanyId', Sort.asc);
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QAfterSortBy> thenByProductionCompanyIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'productionCompanyId', Sort.desc);
    });
  }
}

extension ProductionCompanyCollectionQueryWhereDistinct on QueryBuilder<
    ProductionCompanyCollection, ProductionCompanyCollection, QDistinct> {
  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QDistinct> distinctByCompanyInputId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'companyInputId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ProductionCompanyCollection, ProductionCompanyCollection,
      QDistinct> distinctByCompanyName({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'companyName', caseSensitive: caseSensitive);
    });
  }
}

extension ProductionCompanyCollectionQueryProperty on QueryBuilder<
    ProductionCompanyCollection, ProductionCompanyCollection, QQueryProperty> {
  QueryBuilder<ProductionCompanyCollection, int, QQueryOperations>
      productionCompanyIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'productionCompanyId');
    });
  }

  QueryBuilder<ProductionCompanyCollection, String, QQueryOperations>
      companyInputIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'companyInputId');
    });
  }

  QueryBuilder<ProductionCompanyCollection, String, QQueryOperations>
      companyNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'companyName');
    });
  }
}
