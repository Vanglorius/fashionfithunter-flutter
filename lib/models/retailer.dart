import 'package:freezed_annotation/freezed_annotation.dart';

part 'retailer.freezed.dart';
part 'retailer.g.dart';

@freezed
class Retailer with _$Retailer {
  const factory Retailer({
    required String id,
    required String name,
    required String slug,
    required String baseUrl,
    String? logoUrl,
    required String category,
    String? retailerType,
    @Default(true) bool isActive,
    @Default(false) bool requiresPremium,
    Map<String, dynamic>? metadata,
  }) = _Retailer;
  
  factory Retailer.fromJson(Map<String, dynamic> json) => 
      _$RetailerFromJson(json);
}

@freezed
class RetailersResponse with _$RetailersResponse {
  const factory RetailersResponse({
    required List<Retailer> retailers,
    required int total,
    @Default(1) int page,
    @Default(20) int perPage,
  }) = _RetailersResponse;
  
  factory RetailersResponse.fromJson(Map<String, dynamic> json) => 
      _$RetailersResponseFromJson(json);
}
