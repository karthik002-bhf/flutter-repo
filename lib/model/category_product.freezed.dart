// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_product.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CategoryProductResponse _$CategoryProductResponseFromJson(
  Map<String, dynamic> json,
) {
  return _CategoryProductResponse.fromJson(json);
}

/// @nodoc
mixin _$CategoryProductResponse {
  @JsonKey(name: "statusCode")
  int get statusCode => throw _privateConstructorUsedError;
  @JsonKey(name: "data")
  CategoryProductData get data => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  bool get success => throw _privateConstructorUsedError;

  /// Serializes this CategoryProductResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryProductResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryProductResponseCopyWith<CategoryProductResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryProductResponseCopyWith<$Res> {
  factory $CategoryProductResponseCopyWith(
    CategoryProductResponse value,
    $Res Function(CategoryProductResponse) then,
  ) = _$CategoryProductResponseCopyWithImpl<$Res, CategoryProductResponse>;
  @useResult
  $Res call({
    @JsonKey(name: "statusCode") int statusCode,
    @JsonKey(name: "data") CategoryProductData data,
    String message,
    bool success,
  });

  $CategoryProductDataCopyWith<$Res> get data;
}

/// @nodoc
class _$CategoryProductResponseCopyWithImpl<
  $Res,
  $Val extends CategoryProductResponse
>
    implements $CategoryProductResponseCopyWith<$Res> {
  _$CategoryProductResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryProductResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusCode = null,
    Object? data = null,
    Object? message = null,
    Object? success = null,
  }) {
    return _then(
      _value.copyWith(
            statusCode: null == statusCode
                ? _value.statusCode
                : statusCode // ignore: cast_nullable_to_non_nullable
                      as int,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as CategoryProductData,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            success: null == success
                ? _value.success
                : success // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }

  /// Create a copy of CategoryProductResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CategoryProductDataCopyWith<$Res> get data {
    return $CategoryProductDataCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CategoryProductResponseImplCopyWith<$Res>
    implements $CategoryProductResponseCopyWith<$Res> {
  factory _$$CategoryProductResponseImplCopyWith(
    _$CategoryProductResponseImpl value,
    $Res Function(_$CategoryProductResponseImpl) then,
  ) = __$$CategoryProductResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: "statusCode") int statusCode,
    @JsonKey(name: "data") CategoryProductData data,
    String message,
    bool success,
  });

  @override
  $CategoryProductDataCopyWith<$Res> get data;
}

/// @nodoc
class __$$CategoryProductResponseImplCopyWithImpl<$Res>
    extends
        _$CategoryProductResponseCopyWithImpl<
          $Res,
          _$CategoryProductResponseImpl
        >
    implements _$$CategoryProductResponseImplCopyWith<$Res> {
  __$$CategoryProductResponseImplCopyWithImpl(
    _$CategoryProductResponseImpl _value,
    $Res Function(_$CategoryProductResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryProductResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusCode = null,
    Object? data = null,
    Object? message = null,
    Object? success = null,
  }) {
    return _then(
      _$CategoryProductResponseImpl(
        statusCode: null == statusCode
            ? _value.statusCode
            : statusCode // ignore: cast_nullable_to_non_nullable
                  as int,
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as CategoryProductData,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        success: null == success
            ? _value.success
            : success // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryProductResponseImpl implements _CategoryProductResponse {
  const _$CategoryProductResponseImpl({
    @JsonKey(name: "statusCode") required this.statusCode,
    @JsonKey(name: "data") required this.data,
    required this.message,
    required this.success,
  });

  factory _$CategoryProductResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryProductResponseImplFromJson(json);

  @override
  @JsonKey(name: "statusCode")
  final int statusCode;
  @override
  @JsonKey(name: "data")
  final CategoryProductData data;
  @override
  final String message;
  @override
  final bool success;

  @override
  String toString() {
    return 'CategoryProductResponse(statusCode: $statusCode, data: $data, message: $message, success: $success)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryProductResponseImpl &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.success, success) || other.success == success));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, statusCode, data, message, success);

  /// Create a copy of CategoryProductResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryProductResponseImplCopyWith<_$CategoryProductResponseImpl>
  get copyWith =>
      __$$CategoryProductResponseImplCopyWithImpl<
        _$CategoryProductResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryProductResponseImplToJson(this);
  }
}

abstract class _CategoryProductResponse implements CategoryProductResponse {
  const factory _CategoryProductResponse({
    @JsonKey(name: "statusCode") required final int statusCode,
    @JsonKey(name: "data") required final CategoryProductData data,
    required final String message,
    required final bool success,
  }) = _$CategoryProductResponseImpl;

  factory _CategoryProductResponse.fromJson(Map<String, dynamic> json) =
      _$CategoryProductResponseImpl.fromJson;

  @override
  @JsonKey(name: "statusCode")
  int get statusCode;
  @override
  @JsonKey(name: "data")
  CategoryProductData get data;
  @override
  String get message;
  @override
  bool get success;

  /// Create a copy of CategoryProductResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryProductResponseImplCopyWith<_$CategoryProductResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CategoryProductData _$CategoryProductDataFromJson(Map<String, dynamic> json) {
  return _CategoryProductData.fromJson(json);
}

/// @nodoc
mixin _$CategoryProductData {
  Category get category => throw _privateConstructorUsedError;
  List<Product> get products => throw _privateConstructorUsedError;
  Filter get filters => throw _privateConstructorUsedError;

  /// Serializes this CategoryProductData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CategoryProductData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryProductDataCopyWith<CategoryProductData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryProductDataCopyWith<$Res> {
  factory $CategoryProductDataCopyWith(
    CategoryProductData value,
    $Res Function(CategoryProductData) then,
  ) = _$CategoryProductDataCopyWithImpl<$Res, CategoryProductData>;
  @useResult
  $Res call({Category category, List<Product> products, Filter filters});

  $CategoryCopyWith<$Res> get category;
  $FilterCopyWith<$Res> get filters;
}

/// @nodoc
class _$CategoryProductDataCopyWithImpl<$Res, $Val extends CategoryProductData>
    implements $CategoryProductDataCopyWith<$Res> {
  _$CategoryProductDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CategoryProductData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? products = null,
    Object? filters = null,
  }) {
    return _then(
      _value.copyWith(
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as Category,
            products: null == products
                ? _value.products
                : products // ignore: cast_nullable_to_non_nullable
                      as List<Product>,
            filters: null == filters
                ? _value.filters
                : filters // ignore: cast_nullable_to_non_nullable
                      as Filter,
          )
          as $Val,
    );
  }

  /// Create a copy of CategoryProductData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CategoryCopyWith<$Res> get category {
    return $CategoryCopyWith<$Res>(_value.category, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }

  /// Create a copy of CategoryProductData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FilterCopyWith<$Res> get filters {
    return $FilterCopyWith<$Res>(_value.filters, (value) {
      return _then(_value.copyWith(filters: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CategoryProductDataImplCopyWith<$Res>
    implements $CategoryProductDataCopyWith<$Res> {
  factory _$$CategoryProductDataImplCopyWith(
    _$CategoryProductDataImpl value,
    $Res Function(_$CategoryProductDataImpl) then,
  ) = __$$CategoryProductDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Category category, List<Product> products, Filter filters});

  @override
  $CategoryCopyWith<$Res> get category;
  @override
  $FilterCopyWith<$Res> get filters;
}

/// @nodoc
class __$$CategoryProductDataImplCopyWithImpl<$Res>
    extends _$CategoryProductDataCopyWithImpl<$Res, _$CategoryProductDataImpl>
    implements _$$CategoryProductDataImplCopyWith<$Res> {
  __$$CategoryProductDataImplCopyWithImpl(
    _$CategoryProductDataImpl _value,
    $Res Function(_$CategoryProductDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CategoryProductData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = null,
    Object? products = null,
    Object? filters = null,
  }) {
    return _then(
      _$CategoryProductDataImpl(
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as Category,
        products: null == products
            ? _value._products
            : products // ignore: cast_nullable_to_non_nullable
                  as List<Product>,
        filters: null == filters
            ? _value.filters
            : filters // ignore: cast_nullable_to_non_nullable
                  as Filter,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryProductDataImpl implements _CategoryProductData {
  const _$CategoryProductDataImpl({
    required this.category,
    required final List<Product> products,
    required this.filters,
  }) : _products = products;

  factory _$CategoryProductDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryProductDataImplFromJson(json);

  @override
  final Category category;
  final List<Product> _products;
  @override
  List<Product> get products {
    if (_products is EqualUnmodifiableListView) return _products;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_products);
  }

  @override
  final Filter filters;

  @override
  String toString() {
    return 'CategoryProductData(category: $category, products: $products, filters: $filters)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryProductDataImpl &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._products, _products) &&
            (identical(other.filters, filters) || other.filters == filters));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    category,
    const DeepCollectionEquality().hash(_products),
    filters,
  );

  /// Create a copy of CategoryProductData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryProductDataImplCopyWith<_$CategoryProductDataImpl> get copyWith =>
      __$$CategoryProductDataImplCopyWithImpl<_$CategoryProductDataImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryProductDataImplToJson(this);
  }
}

abstract class _CategoryProductData implements CategoryProductData {
  const factory _CategoryProductData({
    required final Category category,
    required final List<Product> products,
    required final Filter filters,
  }) = _$CategoryProductDataImpl;

  factory _CategoryProductData.fromJson(Map<String, dynamic> json) =
      _$CategoryProductDataImpl.fromJson;

  @override
  Category get category;
  @override
  List<Product> get products;
  @override
  Filter get filters;

  /// Create a copy of CategoryProductData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryProductDataImplCopyWith<_$CategoryProductDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Category _$CategoryFromJson(Map<String, dynamic> json) {
  return _Category.fromJson(json);
}

/// @nodoc
mixin _$Category {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String get slug => throw _privateConstructorUsedError;

  /// Serializes this Category to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CategoryCopyWith<Category> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryCopyWith<$Res> {
  factory $CategoryCopyWith(Category value, $Res Function(Category) then) =
      _$CategoryCopyWithImpl<$Res, Category>;
  @useResult
  $Res call({int id, String name, String code, String slug});
}

/// @nodoc
class _$CategoryCopyWithImpl<$Res, $Val extends Category>
    implements $CategoryCopyWith<$Res> {
  _$CategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? slug = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
            slug: null == slug
                ? _value.slug
                : slug // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CategoryImplCopyWith<$Res>
    implements $CategoryCopyWith<$Res> {
  factory _$$CategoryImplCopyWith(
    _$CategoryImpl value,
    $Res Function(_$CategoryImpl) then,
  ) = __$$CategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String code, String slug});
}

/// @nodoc
class __$$CategoryImplCopyWithImpl<$Res>
    extends _$CategoryCopyWithImpl<$Res, _$CategoryImpl>
    implements _$$CategoryImplCopyWith<$Res> {
  __$$CategoryImplCopyWithImpl(
    _$CategoryImpl _value,
    $Res Function(_$CategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? slug = null,
  }) {
    return _then(
      _$CategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
        slug: null == slug
            ? _value.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryImpl implements _Category {
  const _$CategoryImpl({
    required this.id,
    required this.name,
    required this.code,
    required this.slug,
  });

  factory _$CategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String slug;

  @override
  String toString() {
    return 'Category(id: $id, name: $name, code: $code, slug: $slug)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.slug, slug) || other.slug == slug));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, code, slug);

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      __$$CategoryImplCopyWithImpl<_$CategoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryImplToJson(this);
  }
}

abstract class _Category implements Category {
  const factory _Category({
    required final int id,
    required final String name,
    required final String code,
    required final String slug,
  }) = _$CategoryImpl;

  factory _Category.fromJson(Map<String, dynamic> json) =
      _$CategoryImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get code;
  @override
  String get slug;

  /// Create a copy of Category
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CategoryImplCopyWith<_$CategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Product _$ProductFromJson(Map<String, dynamic> json) {
  return _Product.fromJson(json);
}

/// @nodoc
mixin _$Product {
  int get id => throw _privateConstructorUsedError;
  int get series => throw _privateConstructorUsedError;
  @JsonKey(name: "series_code")
  String get seriesCode => throw _privateConstructorUsedError;
  String get slug => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  Brand get brand => throw _privateConstructorUsedError;
  @JsonKey(name: "brand_product_name")
  String get brandProductName => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get specifications => throw _privateConstructorUsedError;
  @JsonKey(name: "brand_image_url")
  String? get brandImageUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "unit_si")
  String get unitSi => throw _privateConstructorUsedError;
  SubCategory get subCategory => throw _privateConstructorUsedError;

  /// Serializes this Product to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductCopyWith<Product> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductCopyWith<$Res> {
  factory $ProductCopyWith(Product value, $Res Function(Product) then) =
      _$ProductCopyWithImpl<$Res, Product>;
  @useResult
  $Res call({
    int id,
    int series,
    @JsonKey(name: "series_code") String seriesCode,
    String slug,
    double price,
    Brand brand,
    @JsonKey(name: "brand_product_name") String brandProductName,
    String description,
    String specifications,
    @JsonKey(name: "brand_image_url") String? brandImageUrl,
    @JsonKey(name: "unit_si") String unitSi,
    SubCategory subCategory,
  });

  $BrandCopyWith<$Res> get brand;
  $SubCategoryCopyWith<$Res> get subCategory;
}

/// @nodoc
class _$ProductCopyWithImpl<$Res, $Val extends Product>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? series = null,
    Object? seriesCode = null,
    Object? slug = null,
    Object? price = null,
    Object? brand = null,
    Object? brandProductName = null,
    Object? description = null,
    Object? specifications = null,
    Object? brandImageUrl = freezed,
    Object? unitSi = null,
    Object? subCategory = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            series: null == series
                ? _value.series
                : series // ignore: cast_nullable_to_non_nullable
                      as int,
            seriesCode: null == seriesCode
                ? _value.seriesCode
                : seriesCode // ignore: cast_nullable_to_non_nullable
                      as String,
            slug: null == slug
                ? _value.slug
                : slug // ignore: cast_nullable_to_non_nullable
                      as String,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            brand: null == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                      as Brand,
            brandProductName: null == brandProductName
                ? _value.brandProductName
                : brandProductName // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            specifications: null == specifications
                ? _value.specifications
                : specifications // ignore: cast_nullable_to_non_nullable
                      as String,
            brandImageUrl: freezed == brandImageUrl
                ? _value.brandImageUrl
                : brandImageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            unitSi: null == unitSi
                ? _value.unitSi
                : unitSi // ignore: cast_nullable_to_non_nullable
                      as String,
            subCategory: null == subCategory
                ? _value.subCategory
                : subCategory // ignore: cast_nullable_to_non_nullable
                      as SubCategory,
          )
          as $Val,
    );
  }

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BrandCopyWith<$Res> get brand {
    return $BrandCopyWith<$Res>(_value.brand, (value) {
      return _then(_value.copyWith(brand: value) as $Val);
    });
  }

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SubCategoryCopyWith<$Res> get subCategory {
    return $SubCategoryCopyWith<$Res>(_value.subCategory, (value) {
      return _then(_value.copyWith(subCategory: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProductImplCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$$ProductImplCopyWith(
    _$ProductImpl value,
    $Res Function(_$ProductImpl) then,
  ) = __$$ProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int series,
    @JsonKey(name: "series_code") String seriesCode,
    String slug,
    double price,
    Brand brand,
    @JsonKey(name: "brand_product_name") String brandProductName,
    String description,
    String specifications,
    @JsonKey(name: "brand_image_url") String? brandImageUrl,
    @JsonKey(name: "unit_si") String unitSi,
    SubCategory subCategory,
  });

  @override
  $BrandCopyWith<$Res> get brand;
  @override
  $SubCategoryCopyWith<$Res> get subCategory;
}

/// @nodoc
class __$$ProductImplCopyWithImpl<$Res>
    extends _$ProductCopyWithImpl<$Res, _$ProductImpl>
    implements _$$ProductImplCopyWith<$Res> {
  __$$ProductImplCopyWithImpl(
    _$ProductImpl _value,
    $Res Function(_$ProductImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? series = null,
    Object? seriesCode = null,
    Object? slug = null,
    Object? price = null,
    Object? brand = null,
    Object? brandProductName = null,
    Object? description = null,
    Object? specifications = null,
    Object? brandImageUrl = freezed,
    Object? unitSi = null,
    Object? subCategory = null,
  }) {
    return _then(
      _$ProductImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        series: null == series
            ? _value.series
            : series // ignore: cast_nullable_to_non_nullable
                  as int,
        seriesCode: null == seriesCode
            ? _value.seriesCode
            : seriesCode // ignore: cast_nullable_to_non_nullable
                  as String,
        slug: null == slug
            ? _value.slug
            : slug // ignore: cast_nullable_to_non_nullable
                  as String,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        brand: null == brand
            ? _value.brand
            : brand // ignore: cast_nullable_to_non_nullable
                  as Brand,
        brandProductName: null == brandProductName
            ? _value.brandProductName
            : brandProductName // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        specifications: null == specifications
            ? _value.specifications
            : specifications // ignore: cast_nullable_to_non_nullable
                  as String,
        brandImageUrl: freezed == brandImageUrl
            ? _value.brandImageUrl
            : brandImageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        unitSi: null == unitSi
            ? _value.unitSi
            : unitSi // ignore: cast_nullable_to_non_nullable
                  as String,
        subCategory: null == subCategory
            ? _value.subCategory
            : subCategory // ignore: cast_nullable_to_non_nullable
                  as SubCategory,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductImpl implements _Product {
  const _$ProductImpl({
    required this.id,
    required this.series,
    @JsonKey(name: "series_code") required this.seriesCode,
    required this.slug,
    required this.price,
    required this.brand,
    @JsonKey(name: "brand_product_name") required this.brandProductName,
    required this.description,
    required this.specifications,
    @JsonKey(name: "brand_image_url") this.brandImageUrl,
    @JsonKey(name: "unit_si") required this.unitSi,
    required this.subCategory,
  });

  factory _$ProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductImplFromJson(json);

  @override
  final int id;
  @override
  final int series;
  @override
  @JsonKey(name: "series_code")
  final String seriesCode;
  @override
  final String slug;
  @override
  final double price;
  @override
  final Brand brand;
  @override
  @JsonKey(name: "brand_product_name")
  final String brandProductName;
  @override
  final String description;
  @override
  final String specifications;
  @override
  @JsonKey(name: "brand_image_url")
  final String? brandImageUrl;
  @override
  @JsonKey(name: "unit_si")
  final String unitSi;
  @override
  final SubCategory subCategory;

  @override
  String toString() {
    return 'Product(id: $id, series: $series, seriesCode: $seriesCode, slug: $slug, price: $price, brand: $brand, brandProductName: $brandProductName, description: $description, specifications: $specifications, brandImageUrl: $brandImageUrl, unitSi: $unitSi, subCategory: $subCategory)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.series, series) || other.series == series) &&
            (identical(other.seriesCode, seriesCode) ||
                other.seriesCode == seriesCode) &&
            (identical(other.slug, slug) || other.slug == slug) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.brandProductName, brandProductName) ||
                other.brandProductName == brandProductName) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.specifications, specifications) ||
                other.specifications == specifications) &&
            (identical(other.brandImageUrl, brandImageUrl) ||
                other.brandImageUrl == brandImageUrl) &&
            (identical(other.unitSi, unitSi) || other.unitSi == unitSi) &&
            (identical(other.subCategory, subCategory) ||
                other.subCategory == subCategory));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    series,
    seriesCode,
    slug,
    price,
    brand,
    brandProductName,
    description,
    specifications,
    brandImageUrl,
    unitSi,
    subCategory,
  );

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductImplCopyWith<_$ProductImpl> get copyWith =>
      __$$ProductImplCopyWithImpl<_$ProductImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductImplToJson(this);
  }
}

abstract class _Product implements Product {
  const factory _Product({
    required final int id,
    required final int series,
    @JsonKey(name: "series_code") required final String seriesCode,
    required final String slug,
    required final double price,
    required final Brand brand,
    @JsonKey(name: "brand_product_name") required final String brandProductName,
    required final String description,
    required final String specifications,
    @JsonKey(name: "brand_image_url") final String? brandImageUrl,
    @JsonKey(name: "unit_si") required final String unitSi,
    required final SubCategory subCategory,
  }) = _$ProductImpl;

  factory _Product.fromJson(Map<String, dynamic> json) = _$ProductImpl.fromJson;

  @override
  int get id;
  @override
  int get series;
  @override
  @JsonKey(name: "series_code")
  String get seriesCode;
  @override
  String get slug;
  @override
  double get price;
  @override
  Brand get brand;
  @override
  @JsonKey(name: "brand_product_name")
  String get brandProductName;
  @override
  String get description;
  @override
  String get specifications;
  @override
  @JsonKey(name: "brand_image_url")
  String? get brandImageUrl;
  @override
  @JsonKey(name: "unit_si")
  String get unitSi;
  @override
  SubCategory get subCategory;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductImplCopyWith<_$ProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Brand _$BrandFromJson(Map<String, dynamic> json) {
  return _Brand.fromJson(json);
}

/// @nodoc
mixin _$Brand {
  dynamic get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "brand_logo")
  String? get brandLogo => throw _privateConstructorUsedError;

  /// Serializes this Brand to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Brand
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BrandCopyWith<Brand> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BrandCopyWith<$Res> {
  factory $BrandCopyWith(Brand value, $Res Function(Brand) then) =
      _$BrandCopyWithImpl<$Res, Brand>;
  @useResult
  $Res call({
    dynamic id,
    String name,
    @JsonKey(name: "brand_logo") String? brandLogo,
  });
}

/// @nodoc
class _$BrandCopyWithImpl<$Res, $Val extends Brand>
    implements $BrandCopyWith<$Res> {
  _$BrandCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Brand
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? brandLogo = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            brandLogo: freezed == brandLogo
                ? _value.brandLogo
                : brandLogo // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BrandImplCopyWith<$Res> implements $BrandCopyWith<$Res> {
  factory _$$BrandImplCopyWith(
    _$BrandImpl value,
    $Res Function(_$BrandImpl) then,
  ) = __$$BrandImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    dynamic id,
    String name,
    @JsonKey(name: "brand_logo") String? brandLogo,
  });
}

/// @nodoc
class __$$BrandImplCopyWithImpl<$Res>
    extends _$BrandCopyWithImpl<$Res, _$BrandImpl>
    implements _$$BrandImplCopyWith<$Res> {
  __$$BrandImplCopyWithImpl(
    _$BrandImpl _value,
    $Res Function(_$BrandImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Brand
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = null,
    Object? brandLogo = freezed,
  }) {
    return _then(
      _$BrandImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        brandLogo: freezed == brandLogo
            ? _value.brandLogo
            : brandLogo // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BrandImpl implements _Brand {
  const _$BrandImpl({
    required this.id,
    required this.name,
    @JsonKey(name: "brand_logo") this.brandLogo,
  });

  factory _$BrandImpl.fromJson(Map<String, dynamic> json) =>
      _$$BrandImplFromJson(json);

  @override
  final dynamic id;
  @override
  final String name;
  @override
  @JsonKey(name: "brand_logo")
  final String? brandLogo;

  @override
  String toString() {
    return 'Brand(id: $id, name: $name, brandLogo: $brandLogo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BrandImpl &&
            const DeepCollectionEquality().equals(other.id, id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.brandLogo, brandLogo) ||
                other.brandLogo == brandLogo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(id),
    name,
    brandLogo,
  );

  /// Create a copy of Brand
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BrandImplCopyWith<_$BrandImpl> get copyWith =>
      __$$BrandImplCopyWithImpl<_$BrandImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BrandImplToJson(this);
  }
}

abstract class _Brand implements Brand {
  const factory _Brand({
    required final dynamic id,
    required final String name,
    @JsonKey(name: "brand_logo") final String? brandLogo,
  }) = _$BrandImpl;

  factory _Brand.fromJson(Map<String, dynamic> json) = _$BrandImpl.fromJson;

  @override
  dynamic get id;
  @override
  String get name;
  @override
  @JsonKey(name: "brand_logo")
  String? get brandLogo;

  /// Create a copy of Brand
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BrandImplCopyWith<_$BrandImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubCategory _$SubCategoryFromJson(Map<String, dynamic> json) {
  return _SubCategory.fromJson(json);
}

/// @nodoc
mixin _$SubCategory {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;

  /// Serializes this SubCategory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubCategoryCopyWith<SubCategory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubCategoryCopyWith<$Res> {
  factory $SubCategoryCopyWith(
    SubCategory value,
    $Res Function(SubCategory) then,
  ) = _$SubCategoryCopyWithImpl<$Res, SubCategory>;
  @useResult
  $Res call({int id, String name, String code});
}

/// @nodoc
class _$SubCategoryCopyWithImpl<$Res, $Val extends SubCategory>
    implements $SubCategoryCopyWith<$Res> {
  _$SubCategoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? code = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubCategoryImplCopyWith<$Res>
    implements $SubCategoryCopyWith<$Res> {
  factory _$$SubCategoryImplCopyWith(
    _$SubCategoryImpl value,
    $Res Function(_$SubCategoryImpl) then,
  ) = __$$SubCategoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String code});
}

/// @nodoc
class __$$SubCategoryImplCopyWithImpl<$Res>
    extends _$SubCategoryCopyWithImpl<$Res, _$SubCategoryImpl>
    implements _$$SubCategoryImplCopyWith<$Res> {
  __$$SubCategoryImplCopyWithImpl(
    _$SubCategoryImpl _value,
    $Res Function(_$SubCategoryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? code = null}) {
    return _then(
      _$SubCategoryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubCategoryImpl implements _SubCategory {
  const _$SubCategoryImpl({
    required this.id,
    required this.name,
    required this.code,
  });

  factory _$SubCategoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubCategoryImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String code;

  @override
  String toString() {
    return 'SubCategory(id: $id, name: $name, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubCategoryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, code);

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubCategoryImplCopyWith<_$SubCategoryImpl> get copyWith =>
      __$$SubCategoryImplCopyWithImpl<_$SubCategoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubCategoryImplToJson(this);
  }
}

abstract class _SubCategory implements SubCategory {
  const factory _SubCategory({
    required final int id,
    required final String name,
    required final String code,
  }) = _$SubCategoryImpl;

  factory _SubCategory.fromJson(Map<String, dynamic> json) =
      _$SubCategoryImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get code;

  /// Create a copy of SubCategory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubCategoryImplCopyWith<_$SubCategoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Filter _$FilterFromJson(Map<String, dynamic> json) {
  return _Filter.fromJson(json);
}

/// @nodoc
mixin _$Filter {
  List<Brand> get brands => throw _privateConstructorUsedError;

  /// Serializes this Filter to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Filter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FilterCopyWith<Filter> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FilterCopyWith<$Res> {
  factory $FilterCopyWith(Filter value, $Res Function(Filter) then) =
      _$FilterCopyWithImpl<$Res, Filter>;
  @useResult
  $Res call({List<Brand> brands});
}

/// @nodoc
class _$FilterCopyWithImpl<$Res, $Val extends Filter>
    implements $FilterCopyWith<$Res> {
  _$FilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Filter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? brands = null}) {
    return _then(
      _value.copyWith(
            brands: null == brands
                ? _value.brands
                : brands // ignore: cast_nullable_to_non_nullable
                      as List<Brand>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FilterImplCopyWith<$Res> implements $FilterCopyWith<$Res> {
  factory _$$FilterImplCopyWith(
    _$FilterImpl value,
    $Res Function(_$FilterImpl) then,
  ) = __$$FilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Brand> brands});
}

/// @nodoc
class __$$FilterImplCopyWithImpl<$Res>
    extends _$FilterCopyWithImpl<$Res, _$FilterImpl>
    implements _$$FilterImplCopyWith<$Res> {
  __$$FilterImplCopyWithImpl(
    _$FilterImpl _value,
    $Res Function(_$FilterImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Filter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? brands = null}) {
    return _then(
      _$FilterImpl(
        brands: null == brands
            ? _value._brands
            : brands // ignore: cast_nullable_to_non_nullable
                  as List<Brand>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FilterImpl implements _Filter {
  const _$FilterImpl({required final List<Brand> brands}) : _brands = brands;

  factory _$FilterImpl.fromJson(Map<String, dynamic> json) =>
      _$$FilterImplFromJson(json);

  final List<Brand> _brands;
  @override
  List<Brand> get brands {
    if (_brands is EqualUnmodifiableListView) return _brands;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_brands);
  }

  @override
  String toString() {
    return 'Filter(brands: $brands)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilterImpl &&
            const DeepCollectionEquality().equals(other._brands, _brands));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_brands));

  /// Create a copy of Filter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilterImplCopyWith<_$FilterImpl> get copyWith =>
      __$$FilterImplCopyWithImpl<_$FilterImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FilterImplToJson(this);
  }
}

abstract class _Filter implements Filter {
  const factory _Filter({required final List<Brand> brands}) = _$FilterImpl;

  factory _Filter.fromJson(Map<String, dynamic> json) = _$FilterImpl.fromJson;

  @override
  List<Brand> get brands;

  /// Create a copy of Filter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilterImplCopyWith<_$FilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
