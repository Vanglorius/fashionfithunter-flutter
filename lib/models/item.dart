import 'package:freezed_annotation/freezed_annotation.dart';
import 'retailer.dart';

part 'item.freezed.dart';
part 'item.g.dart';

@freezed
class Item with _$Item {
  const factory Item({
    required String id,
    required String retailerId,
    required String productName,
    required String productUrl,
    String? externalProductId,
    
    // Categorization
    required String category,
    String? subCategory,
    String? brand,
    String? color,
    
    // Images
    required String imageUrl,
    @Default([]) List<String> images,
    
    // Sizing
    @Default([]) List<String> availableSizes,
    String? sizeType,
    
    // Pricing
    required double currentPrice,
    double? originalPrice,
    @Default(0) int discountPercent,
    @Default('USD') String currency,
    
    // Status
    @Default(true) bool isInStock,
    @Default(false) bool isOnSale,
    String? stockLevel,
    
    // Description
    String? description,
    @Default([]) List<String> tags,
    
    // Size Match (computed on client)
    @Default(false) bool sizeMatch,
    @Default([]) List<String> matchedSizes,
    
    // Reviews
    double? rating,
    int? reviewCount,
    
    // Retailer info
    Retailer? retailer,
    
    // Price History
    @Default([]) List<PricePoint> priceHistory,
    
    DateTime? firstSeen,
    DateTime? lastUpdated,
    DateTime? lastChecked,
  }) = _Item;
  
  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}

@freezed
class PricePoint with _$PricePoint {
  const factory PricePoint({
    required double price,
    required DateTime recordedAt,
    @Default(false) bool wasOnSale,
    @Default(0) int discountPercent,
  }) = _PricePoint;
  
  factory PricePoint.fromJson(Map<String, dynamic> json) => 
      _$PricePointFromJson(json);
}

@freezed
class ItemsResponse with _$ItemsResponse {
  const factory ItemsResponse({
    required List<Item> items,
    required int total,
    @Default(1) int page,
    @Default(20) int perPage,
    Map<String, dynamic>? filtersApplied,
  }) = _ItemsResponse;
  
  factory ItemsResponse.fromJson(Map<String, dynamic> json) => 
      _$ItemsResponseFromJson(json);
}
