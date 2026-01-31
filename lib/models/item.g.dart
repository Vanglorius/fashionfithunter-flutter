// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemImpl _$$ItemImplFromJson(Map<String, dynamic> json) => _$ItemImpl(
      id: json['id'] as String,
      retailerId: json['retailerId'] as String,
      productName: json['productName'] as String,
      productUrl: json['productUrl'] as String,
      externalProductId: json['externalProductId'] as String?,
      category: json['category'] as String,
      subCategory: json['subCategory'] as String?,
      brand: json['brand'] as String?,
      color: json['color'] as String?,
      imageUrl: json['imageUrl'] as String,
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      availableSizes: (json['availableSizes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      sizeType: json['sizeType'] as String?,
      currentPrice: (json['currentPrice'] as num).toDouble(),
      originalPrice: (json['originalPrice'] as num?)?.toDouble(),
      discountPercent: (json['discountPercent'] as num?)?.toInt() ?? 0,
      currency: json['currency'] as String? ?? 'USD',
      isInStock: json['isInStock'] as bool? ?? true,
      isOnSale: json['isOnSale'] as bool? ?? false,
      stockLevel: json['stockLevel'] as String?,
      description: json['description'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      sizeMatch: json['sizeMatch'] as bool? ?? false,
      matchedSizes: (json['matchedSizes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      rating: (json['rating'] as num?)?.toDouble(),
      reviewCount: (json['reviewCount'] as num?)?.toInt(),
      retailer: json['retailer'] == null
          ? null
          : Retailer.fromJson(json['retailer'] as Map<String, dynamic>),
      priceHistory: (json['priceHistory'] as List<dynamic>?)
              ?.map((e) => PricePoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      firstSeen: json['firstSeen'] == null
          ? null
          : DateTime.parse(json['firstSeen'] as String),
      lastUpdated: json['lastUpdated'] == null
          ? null
          : DateTime.parse(json['lastUpdated'] as String),
      lastChecked: json['lastChecked'] == null
          ? null
          : DateTime.parse(json['lastChecked'] as String),
    );

Map<String, dynamic> _$$ItemImplToJson(_$ItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'retailerId': instance.retailerId,
      'productName': instance.productName,
      'productUrl': instance.productUrl,
      'externalProductId': instance.externalProductId,
      'category': instance.category,
      'subCategory': instance.subCategory,
      'brand': instance.brand,
      'color': instance.color,
      'imageUrl': instance.imageUrl,
      'images': instance.images,
      'availableSizes': instance.availableSizes,
      'sizeType': instance.sizeType,
      'currentPrice': instance.currentPrice,
      'originalPrice': instance.originalPrice,
      'discountPercent': instance.discountPercent,
      'currency': instance.currency,
      'isInStock': instance.isInStock,
      'isOnSale': instance.isOnSale,
      'stockLevel': instance.stockLevel,
      'description': instance.description,
      'tags': instance.tags,
      'sizeMatch': instance.sizeMatch,
      'matchedSizes': instance.matchedSizes,
      'rating': instance.rating,
      'reviewCount': instance.reviewCount,
      'retailer': instance.retailer,
      'priceHistory': instance.priceHistory,
      'firstSeen': instance.firstSeen?.toIso8601String(),
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
      'lastChecked': instance.lastChecked?.toIso8601String(),
    };

_$PricePointImpl _$$PricePointImplFromJson(Map<String, dynamic> json) =>
    _$PricePointImpl(
      price: (json['price'] as num).toDouble(),
      recordedAt: DateTime.parse(json['recordedAt'] as String),
      wasOnSale: json['wasOnSale'] as bool? ?? false,
      discountPercent: (json['discountPercent'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$PricePointImplToJson(_$PricePointImpl instance) =>
    <String, dynamic>{
      'price': instance.price,
      'recordedAt': instance.recordedAt.toIso8601String(),
      'wasOnSale': instance.wasOnSale,
      'discountPercent': instance.discountPercent,
    };

_$ItemsResponseImpl _$$ItemsResponseImplFromJson(Map<String, dynamic> json) =>
    _$ItemsResponseImpl(
      items: (json['items'] as List<dynamic>)
          .map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num?)?.toInt() ?? 1,
      perPage: (json['perPage'] as num?)?.toInt() ?? 20,
      filtersApplied: json['filtersApplied'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$ItemsResponseImplToJson(_$ItemsResponseImpl instance) =>
    <String, dynamic>{
      'items': instance.items,
      'total': instance.total,
      'page': instance.page,
      'perPage': instance.perPage,
      'filtersApplied': instance.filtersApplied,
    };
