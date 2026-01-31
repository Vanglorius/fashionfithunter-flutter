// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'size_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SizeProfileImpl _$$SizeProfileImplFromJson(Map<String, dynamic> json) =>
    _$SizeProfileImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      profileName: json['profileName'] as String? ?? 'My Sizes',
      isDefault: json['isDefault'] as bool? ?? true,
      shoeSize: json['shoeSize'] as String?,
      shoeWidth: json['shoeWidth'] as String?,
      shoeSizeVariants: (json['shoeSizeVariants'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      shirtSizes: (json['shirtSizes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      neckSize: json['neckSize'] as String?,
      sleeveLength: json['sleeveLength'] as String?,
      waistSize: json['waistSize'] as String?,
      inseamLength: json['inseamLength'] as String?,
      pantSizes: (json['pantSizes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      jacketSizes: (json['jacketSizes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      categories: (json['categories'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      maxPrice: (json['maxPrice'] as num?)?.toDouble(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$SizeProfileImplToJson(_$SizeProfileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'profileName': instance.profileName,
      'isDefault': instance.isDefault,
      'shoeSize': instance.shoeSize,
      'shoeWidth': instance.shoeWidth,
      'shoeSizeVariants': instance.shoeSizeVariants,
      'shirtSizes': instance.shirtSizes,
      'neckSize': instance.neckSize,
      'sleeveLength': instance.sleeveLength,
      'waistSize': instance.waistSize,
      'inseamLength': instance.inseamLength,
      'pantSizes': instance.pantSizes,
      'jacketSizes': instance.jacketSizes,
      'categories': instance.categories,
      'maxPrice': instance.maxPrice,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$SizeProfileInputImpl _$$SizeProfileInputImplFromJson(
        Map<String, dynamic> json) =>
    _$SizeProfileInputImpl(
      profileName: json['profileName'] as String?,
      isDefault: json['isDefault'] as bool?,
      shoeSize: json['shoeSize'] as String?,
      shoeWidth: json['shoeWidth'] as String?,
      shirtSizes: (json['shirtSizes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      neckSize: json['neckSize'] as String?,
      sleeveLength: json['sleeveLength'] as String?,
      waistSize: json['waistSize'] as String?,
      inseamLength: json['inseamLength'] as String?,
      jacketSizes: (json['jacketSizes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      maxPrice: (json['maxPrice'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$SizeProfileInputImplToJson(
        _$SizeProfileInputImpl instance) =>
    <String, dynamic>{
      'profileName': instance.profileName,
      'isDefault': instance.isDefault,
      'shoeSize': instance.shoeSize,
      'shoeWidth': instance.shoeWidth,
      'shirtSizes': instance.shirtSizes,
      'neckSize': instance.neckSize,
      'sleeveLength': instance.sleeveLength,
      'waistSize': instance.waistSize,
      'inseamLength': instance.inseamLength,
      'jacketSizes': instance.jacketSizes,
      'categories': instance.categories,
      'maxPrice': instance.maxPrice,
    };
