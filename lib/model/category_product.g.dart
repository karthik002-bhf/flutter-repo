// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CategoryProductResponseImpl _$$CategoryProductResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CategoryProductResponseImpl(
  statusCode: (json['statusCode'] as num).toInt(),
  data: CategoryProductData.fromJson(json['data'] as Map<String, dynamic>),
  message: json['message'] as String,
  success: json['success'] as bool,
);

Map<String, dynamic> _$$CategoryProductResponseImplToJson(
  _$CategoryProductResponseImpl instance,
) => <String, dynamic>{
  'statusCode': instance.statusCode,
  'data': instance.data,
  'message': instance.message,
  'success': instance.success,
};

_$CategoryProductDataImpl _$$CategoryProductDataImplFromJson(
  Map<String, dynamic> json,
) => _$CategoryProductDataImpl(
  category: Category.fromJson(json['category'] as Map<String, dynamic>),
  products: (json['products'] as List<dynamic>)
      .map((e) => Product.fromJson(e as Map<String, dynamic>))
      .toList(),
  filters: Filter.fromJson(json['filters'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$CategoryProductDataImplToJson(
  _$CategoryProductDataImpl instance,
) => <String, dynamic>{
  'category': instance.category,
  'products': instance.products,
  'filters': instance.filters,
};

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String,
      slug: json['slug'] as String,
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'slug': instance.slug,
    };

_$ProductImpl _$$ProductImplFromJson(Map<String, dynamic> json) =>
    _$ProductImpl(
      id: (json['id'] as num).toInt(),
      series: (json['series'] as num).toInt(),
      seriesCode: json['series_code'] as String,
      slug: json['slug'] as String,
      price: (json['price'] as num).toDouble(),
      brand: Brand.fromJson(json['brand'] as Map<String, dynamic>),
      brandProductName: json['brand_product_name'] as String,
      description: json['description'] as String,
      specifications: json['specifications'] as String,
      brandImageUrl: json['brand_image_url'] as String?,
      unitSi: json['unit_si'] as String,
      subCategory: SubCategory.fromJson(
        json['subCategory'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$$ProductImplToJson(_$ProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'series': instance.series,
      'series_code': instance.seriesCode,
      'slug': instance.slug,
      'price': instance.price,
      'brand': instance.brand,
      'brand_product_name': instance.brandProductName,
      'description': instance.description,
      'specifications': instance.specifications,
      'brand_image_url': instance.brandImageUrl,
      'unit_si': instance.unitSi,
      'subCategory': instance.subCategory,
    };

_$BrandImpl _$$BrandImplFromJson(Map<String, dynamic> json) => _$BrandImpl(
  id: json['id'],
  name: json['name'] as String,
  brandLogo: json['brand_logo'] as String?,
);

Map<String, dynamic> _$$BrandImplToJson(_$BrandImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'brand_logo': instance.brandLogo,
    };

_$SubCategoryImpl _$$SubCategoryImplFromJson(Map<String, dynamic> json) =>
    _$SubCategoryImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$$SubCategoryImplToJson(_$SubCategoryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
    };

_$FilterImpl _$$FilterImplFromJson(Map<String, dynamic> json) => _$FilterImpl(
  brands: (json['brands'] as List<dynamic>)
      .map((e) => Brand.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$FilterImplToJson(_$FilterImpl instance) =>
    <String, dynamic>{'brands': instance.brands};
