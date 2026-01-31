// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'retailer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RetailerImpl _$$RetailerImplFromJson(Map<String, dynamic> json) =>
    _$RetailerImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String,
      baseUrl: json['baseUrl'] as String,
      logoUrl: json['logoUrl'] as String?,
      category: json['category'] as String,
      retailerType: json['retailerType'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      requiresPremium: json['requiresPremium'] as bool? ?? false,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$RetailerImplToJson(_$RetailerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'baseUrl': instance.baseUrl,
      'logoUrl': instance.logoUrl,
      'category': instance.category,
      'retailerType': instance.retailerType,
      'isActive': instance.isActive,
      'requiresPremium': instance.requiresPremium,
      'metadata': instance.metadata,
    };

_$RetailersResponseImpl _$$RetailersResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$RetailersResponseImpl(
      retailers: (json['retailers'] as List<dynamic>)
          .map((e) => Retailer.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num?)?.toInt() ?? 1,
      perPage: (json['perPage'] as num?)?.toInt() ?? 20,
    );

Map<String, dynamic> _$$RetailersResponseImplToJson(
        _$RetailersResponseImpl instance) =>
    <String, dynamic>{
      'retailers': instance.retailers,
      'total': instance.total,
      'page': instance.page,
      'perPage': instance.perPage,
    };
