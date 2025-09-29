import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_product.freezed.dart';
part 'category_product.g.dart';

@freezed
class CategoryProductResponse with _$CategoryProductResponse {
  const factory CategoryProductResponse({
    @JsonKey(name: "statusCode") required int statusCode,
    @JsonKey(name: "data") required CategoryProductData data,
    required String message,
    required bool success,
  }) = _CategoryProductResponse;

  factory CategoryProductResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryProductResponseFromJson(json);
}

@freezed
class CategoryProductData with _$CategoryProductData {
  const factory CategoryProductData({
    required Category category,
    required List<Product> products,
    required Filter filters,
  }) = _CategoryProductData;

  factory CategoryProductData.fromJson(Map<String, dynamic> json) =>
      _$CategoryProductDataFromJson(json);
}

@freezed
class Category with _$Category {
  const factory Category({
    required int id,
    required String name,
    required String code,
    required String slug,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

@freezed
class Product with _$Product {
  const factory Product({
    required int id,
    required int series,
    @JsonKey(name: "series_code") required String seriesCode,
    required String slug,
    required double price,
    required Brand brand,
    @JsonKey(name: "brand_product_name") required String brandProductName,
    required String description,
    required String specifications,
    @JsonKey(name: "brand_image_url") String? brandImageUrl,
    @JsonKey(name: "unit_si") required String unitSi,
    required SubCategory subCategory,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}

@freezed
class Brand with _$Brand {
  const factory Brand({
    required dynamic id,
    required String name,
    @JsonKey(name: "brand_logo") String? brandLogo,
  }) = _Brand;

  factory Brand.fromJson(Map<String, dynamic> json) => _$BrandFromJson(json);
}

@freezed
class SubCategory with _$SubCategory {
  const factory SubCategory({
    required int id,
    required String name,
    required String code,
  }) = _SubCategory;

  factory SubCategory.fromJson(Map<String, dynamic> json) =>
      _$SubCategoryFromJson(json);
}

@freezed
class Filter with _$Filter {
  const factory Filter({
    required List<Brand> brands,
  }) = _Filter;

  factory Filter.fromJson(Map<String, dynamic> json) => _$FilterFromJson(json);
}
