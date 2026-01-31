import 'package:freezed_annotation/freezed_annotation.dart';

part 'size_profile.freezed.dart';
part 'size_profile.g.dart';

@freezed
class SizeProfile with _$SizeProfile {
  const factory SizeProfile({
    required String id,
    required String userId,
    @Default('My Sizes') String profileName,
    @Default(true) bool isDefault,
    
    // Footwear
    String? shoeSize,
    String? shoeWidth,
    @Default([]) List<String> shoeSizeVariants,
    
    // Shirts
    @Default([]) List<String> shirtSizes,
    String? neckSize,
    String? sleeveLength,
    
    // Pants
    String? waistSize,
    String? inseamLength,
    @Default([]) List<String> pantSizes,
    
    // Jackets/Outerwear
    @Default([]) List<String> jacketSizes,
    
    // Preferences
    @Default([]) List<String> categories,
    double? maxPrice,
    
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SizeProfile;
  
  factory SizeProfile.fromJson(Map<String, dynamic> json) => 
      _$SizeProfileFromJson(json);
}

// For creating/updating profiles
@freezed
class SizeProfileInput with _$SizeProfileInput {
  const factory SizeProfileInput({
    String? profileName,
    bool? isDefault,
    String? shoeSize,
    String? shoeWidth,
    List<String>? shirtSizes,
    String? neckSize,
    String? sleeveLength,
    String? waistSize,
    String? inseamLength,
    List<String>? jacketSizes,
    List<String>? categories,
    double? maxPrice,
  }) = _SizeProfileInput;
  
  factory SizeProfileInput.fromJson(Map<String, dynamic> json) => 
      _$SizeProfileInputFromJson(json);
  
  Map<String, dynamic> toJson() {
    return {
      if (profileName != null) 'profile_name': profileName,
      if (isDefault != null) 'is_default': isDefault,
      if (shoeSize != null) 'shoe_size': shoeSize,
      if (shoeWidth != null) 'shoe_width': shoeWidth,
      if (shirtSizes != null) 'shirt_sizes': shirtSizes,
      if (neckSize != null) 'neck_size': neckSize,
      if (sleeveLength != null) 'sleeve_length': sleeveLength,
      if (waistSize != null) 'waist_size': waistSize,
      if (inseamLength != null) 'inseam_length': inseamLength,
      if (jacketSizes != null) 'jacket_sizes': jacketSizes,
      if (categories != null) 'categories': categories,
      if (maxPrice != null) 'max_price': maxPrice,
    };
  }
}
