// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Item _$ItemFromJson(Map<String, dynamic> json) {
  return _Item.fromJson(json);
}

/// @nodoc
mixin _$Item {
  String get id => throw _privateConstructorUsedError;
  String get retailerId => throw _privateConstructorUsedError;
  String get productName => throw _privateConstructorUsedError;
  String get productUrl => throw _privateConstructorUsedError;
  String? get externalProductId =>
      throw _privateConstructorUsedError; // Categorization
  String get category => throw _privateConstructorUsedError;
  String? get subCategory => throw _privateConstructorUsedError;
  String? get brand => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError; // Images
  String get imageUrl => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError; // Sizing
  List<String> get availableSizes => throw _privateConstructorUsedError;
  String? get sizeType => throw _privateConstructorUsedError; // Pricing
  double get currentPrice => throw _privateConstructorUsedError;
  double? get originalPrice => throw _privateConstructorUsedError;
  int get discountPercent => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError; // Status
  bool get isInStock => throw _privateConstructorUsedError;
  bool get isOnSale => throw _privateConstructorUsedError;
  String? get stockLevel => throw _privateConstructorUsedError; // Description
  String? get description => throw _privateConstructorUsedError;
  List<String> get tags =>
      throw _privateConstructorUsedError; // Size Match (computed on client)
  bool get sizeMatch => throw _privateConstructorUsedError;
  List<String> get matchedSizes =>
      throw _privateConstructorUsedError; // Reviews
  double? get rating => throw _privateConstructorUsedError;
  int? get reviewCount => throw _privateConstructorUsedError; // Retailer info
  Retailer? get retailer => throw _privateConstructorUsedError; // Price History
  List<PricePoint> get priceHistory => throw _privateConstructorUsedError;
  DateTime? get firstSeen => throw _privateConstructorUsedError;
  DateTime? get lastUpdated => throw _privateConstructorUsedError;
  DateTime? get lastChecked => throw _privateConstructorUsedError;

  /// Serializes this Item to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemCopyWith<Item> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemCopyWith<$Res> {
  factory $ItemCopyWith(Item value, $Res Function(Item) then) =
      _$ItemCopyWithImpl<$Res, Item>;
  @useResult
  $Res call(
      {String id,
      String retailerId,
      String productName,
      String productUrl,
      String? externalProductId,
      String category,
      String? subCategory,
      String? brand,
      String? color,
      String imageUrl,
      List<String> images,
      List<String> availableSizes,
      String? sizeType,
      double currentPrice,
      double? originalPrice,
      int discountPercent,
      String currency,
      bool isInStock,
      bool isOnSale,
      String? stockLevel,
      String? description,
      List<String> tags,
      bool sizeMatch,
      List<String> matchedSizes,
      double? rating,
      int? reviewCount,
      Retailer? retailer,
      List<PricePoint> priceHistory,
      DateTime? firstSeen,
      DateTime? lastUpdated,
      DateTime? lastChecked});

  $RetailerCopyWith<$Res>? get retailer;
}

/// @nodoc
class _$ItemCopyWithImpl<$Res, $Val extends Item>
    implements $ItemCopyWith<$Res> {
  _$ItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? retailerId = null,
    Object? productName = null,
    Object? productUrl = null,
    Object? externalProductId = freezed,
    Object? category = null,
    Object? subCategory = freezed,
    Object? brand = freezed,
    Object? color = freezed,
    Object? imageUrl = null,
    Object? images = null,
    Object? availableSizes = null,
    Object? sizeType = freezed,
    Object? currentPrice = null,
    Object? originalPrice = freezed,
    Object? discountPercent = null,
    Object? currency = null,
    Object? isInStock = null,
    Object? isOnSale = null,
    Object? stockLevel = freezed,
    Object? description = freezed,
    Object? tags = null,
    Object? sizeMatch = null,
    Object? matchedSizes = null,
    Object? rating = freezed,
    Object? reviewCount = freezed,
    Object? retailer = freezed,
    Object? priceHistory = null,
    Object? firstSeen = freezed,
    Object? lastUpdated = freezed,
    Object? lastChecked = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      retailerId: null == retailerId
          ? _value.retailerId
          : retailerId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      productUrl: null == productUrl
          ? _value.productUrl
          : productUrl // ignore: cast_nullable_to_non_nullable
              as String,
      externalProductId: freezed == externalProductId
          ? _value.externalProductId
          : externalProductId // ignore: cast_nullable_to_non_nullable
              as String?,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      subCategory: freezed == subCategory
          ? _value.subCategory
          : subCategory // ignore: cast_nullable_to_non_nullable
              as String?,
      brand: freezed == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      availableSizes: null == availableSizes
          ? _value.availableSizes
          : availableSizes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      sizeType: freezed == sizeType
          ? _value.sizeType
          : sizeType // ignore: cast_nullable_to_non_nullable
              as String?,
      currentPrice: null == currentPrice
          ? _value.currentPrice
          : currentPrice // ignore: cast_nullable_to_non_nullable
              as double,
      originalPrice: freezed == originalPrice
          ? _value.originalPrice
          : originalPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      discountPercent: null == discountPercent
          ? _value.discountPercent
          : discountPercent // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      isInStock: null == isInStock
          ? _value.isInStock
          : isInStock // ignore: cast_nullable_to_non_nullable
              as bool,
      isOnSale: null == isOnSale
          ? _value.isOnSale
          : isOnSale // ignore: cast_nullable_to_non_nullable
              as bool,
      stockLevel: freezed == stockLevel
          ? _value.stockLevel
          : stockLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      sizeMatch: null == sizeMatch
          ? _value.sizeMatch
          : sizeMatch // ignore: cast_nullable_to_non_nullable
              as bool,
      matchedSizes: null == matchedSizes
          ? _value.matchedSizes
          : matchedSizes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      rating: freezed == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double?,
      reviewCount: freezed == reviewCount
          ? _value.reviewCount
          : reviewCount // ignore: cast_nullable_to_non_nullable
              as int?,
      retailer: freezed == retailer
          ? _value.retailer
          : retailer // ignore: cast_nullable_to_non_nullable
              as Retailer?,
      priceHistory: null == priceHistory
          ? _value.priceHistory
          : priceHistory // ignore: cast_nullable_to_non_nullable
              as List<PricePoint>,
      firstSeen: freezed == firstSeen
          ? _value.firstSeen
          : firstSeen // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastChecked: freezed == lastChecked
          ? _value.lastChecked
          : lastChecked // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RetailerCopyWith<$Res>? get retailer {
    if (_value.retailer == null) {
      return null;
    }

    return $RetailerCopyWith<$Res>(_value.retailer!, (value) {
      return _then(_value.copyWith(retailer: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ItemImplCopyWith<$Res> implements $ItemCopyWith<$Res> {
  factory _$$ItemImplCopyWith(
          _$ItemImpl value, $Res Function(_$ItemImpl) then) =
      __$$ItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String retailerId,
      String productName,
      String productUrl,
      String? externalProductId,
      String category,
      String? subCategory,
      String? brand,
      String? color,
      String imageUrl,
      List<String> images,
      List<String> availableSizes,
      String? sizeType,
      double currentPrice,
      double? originalPrice,
      int discountPercent,
      String currency,
      bool isInStock,
      bool isOnSale,
      String? stockLevel,
      String? description,
      List<String> tags,
      bool sizeMatch,
      List<String> matchedSizes,
      double? rating,
      int? reviewCount,
      Retailer? retailer,
      List<PricePoint> priceHistory,
      DateTime? firstSeen,
      DateTime? lastUpdated,
      DateTime? lastChecked});

  @override
  $RetailerCopyWith<$Res>? get retailer;
}

/// @nodoc
class __$$ItemImplCopyWithImpl<$Res>
    extends _$ItemCopyWithImpl<$Res, _$ItemImpl>
    implements _$$ItemImplCopyWith<$Res> {
  __$$ItemImplCopyWithImpl(_$ItemImpl _value, $Res Function(_$ItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? retailerId = null,
    Object? productName = null,
    Object? productUrl = null,
    Object? externalProductId = freezed,
    Object? category = null,
    Object? subCategory = freezed,
    Object? brand = freezed,
    Object? color = freezed,
    Object? imageUrl = null,
    Object? images = null,
    Object? availableSizes = null,
    Object? sizeType = freezed,
    Object? currentPrice = null,
    Object? originalPrice = freezed,
    Object? discountPercent = null,
    Object? currency = null,
    Object? isInStock = null,
    Object? isOnSale = null,
    Object? stockLevel = freezed,
    Object? description = freezed,
    Object? tags = null,
    Object? sizeMatch = null,
    Object? matchedSizes = null,
    Object? rating = freezed,
    Object? reviewCount = freezed,
    Object? retailer = freezed,
    Object? priceHistory = null,
    Object? firstSeen = freezed,
    Object? lastUpdated = freezed,
    Object? lastChecked = freezed,
  }) {
    return _then(_$ItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      retailerId: null == retailerId
          ? _value.retailerId
          : retailerId // ignore: cast_nullable_to_non_nullable
              as String,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      productUrl: null == productUrl
          ? _value.productUrl
          : productUrl // ignore: cast_nullable_to_non_nullable
              as String,
      externalProductId: freezed == externalProductId
          ? _value.externalProductId
          : externalProductId // ignore: cast_nullable_to_non_nullable
              as String?,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      subCategory: freezed == subCategory
          ? _value.subCategory
          : subCategory // ignore: cast_nullable_to_non_nullable
              as String?,
      brand: freezed == brand
          ? _value.brand
          : brand // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: null == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      availableSizes: null == availableSizes
          ? _value._availableSizes
          : availableSizes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      sizeType: freezed == sizeType
          ? _value.sizeType
          : sizeType // ignore: cast_nullable_to_non_nullable
              as String?,
      currentPrice: null == currentPrice
          ? _value.currentPrice
          : currentPrice // ignore: cast_nullable_to_non_nullable
              as double,
      originalPrice: freezed == originalPrice
          ? _value.originalPrice
          : originalPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      discountPercent: null == discountPercent
          ? _value.discountPercent
          : discountPercent // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      isInStock: null == isInStock
          ? _value.isInStock
          : isInStock // ignore: cast_nullable_to_non_nullable
              as bool,
      isOnSale: null == isOnSale
          ? _value.isOnSale
          : isOnSale // ignore: cast_nullable_to_non_nullable
              as bool,
      stockLevel: freezed == stockLevel
          ? _value.stockLevel
          : stockLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>,
      sizeMatch: null == sizeMatch
          ? _value.sizeMatch
          : sizeMatch // ignore: cast_nullable_to_non_nullable
              as bool,
      matchedSizes: null == matchedSizes
          ? _value._matchedSizes
          : matchedSizes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      rating: freezed == rating
          ? _value.rating
          : rating // ignore: cast_nullable_to_non_nullable
              as double?,
      reviewCount: freezed == reviewCount
          ? _value.reviewCount
          : reviewCount // ignore: cast_nullable_to_non_nullable
              as int?,
      retailer: freezed == retailer
          ? _value.retailer
          : retailer // ignore: cast_nullable_to_non_nullable
              as Retailer?,
      priceHistory: null == priceHistory
          ? _value._priceHistory
          : priceHistory // ignore: cast_nullable_to_non_nullable
              as List<PricePoint>,
      firstSeen: freezed == firstSeen
          ? _value.firstSeen
          : firstSeen // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastChecked: freezed == lastChecked
          ? _value.lastChecked
          : lastChecked // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemImpl implements _Item {
  const _$ItemImpl(
      {required this.id,
      required this.retailerId,
      required this.productName,
      required this.productUrl,
      this.externalProductId,
      required this.category,
      this.subCategory,
      this.brand,
      this.color,
      required this.imageUrl,
      final List<String> images = const [],
      final List<String> availableSizes = const [],
      this.sizeType,
      required this.currentPrice,
      this.originalPrice,
      this.discountPercent = 0,
      this.currency = 'USD',
      this.isInStock = true,
      this.isOnSale = false,
      this.stockLevel,
      this.description,
      final List<String> tags = const [],
      this.sizeMatch = false,
      final List<String> matchedSizes = const [],
      this.rating,
      this.reviewCount,
      this.retailer,
      final List<PricePoint> priceHistory = const [],
      this.firstSeen,
      this.lastUpdated,
      this.lastChecked})
      : _images = images,
        _availableSizes = availableSizes,
        _tags = tags,
        _matchedSizes = matchedSizes,
        _priceHistory = priceHistory;

  factory _$ItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemImplFromJson(json);

  @override
  final String id;
  @override
  final String retailerId;
  @override
  final String productName;
  @override
  final String productUrl;
  @override
  final String? externalProductId;
// Categorization
  @override
  final String category;
  @override
  final String? subCategory;
  @override
  final String? brand;
  @override
  final String? color;
// Images
  @override
  final String imageUrl;
  final List<String> _images;
  @override
  @JsonKey()
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

// Sizing
  final List<String> _availableSizes;
// Sizing
  @override
  @JsonKey()
  List<String> get availableSizes {
    if (_availableSizes is EqualUnmodifiableListView) return _availableSizes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_availableSizes);
  }

  @override
  final String? sizeType;
// Pricing
  @override
  final double currentPrice;
  @override
  final double? originalPrice;
  @override
  @JsonKey()
  final int discountPercent;
  @override
  @JsonKey()
  final String currency;
// Status
  @override
  @JsonKey()
  final bool isInStock;
  @override
  @JsonKey()
  final bool isOnSale;
  @override
  final String? stockLevel;
// Description
  @override
  final String? description;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

// Size Match (computed on client)
  @override
  @JsonKey()
  final bool sizeMatch;
  final List<String> _matchedSizes;
  @override
  @JsonKey()
  List<String> get matchedSizes {
    if (_matchedSizes is EqualUnmodifiableListView) return _matchedSizes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_matchedSizes);
  }

// Reviews
  @override
  final double? rating;
  @override
  final int? reviewCount;
// Retailer info
  @override
  final Retailer? retailer;
// Price History
  final List<PricePoint> _priceHistory;
// Price History
  @override
  @JsonKey()
  List<PricePoint> get priceHistory {
    if (_priceHistory is EqualUnmodifiableListView) return _priceHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_priceHistory);
  }

  @override
  final DateTime? firstSeen;
  @override
  final DateTime? lastUpdated;
  @override
  final DateTime? lastChecked;

  @override
  String toString() {
    return 'Item(id: $id, retailerId: $retailerId, productName: $productName, productUrl: $productUrl, externalProductId: $externalProductId, category: $category, subCategory: $subCategory, brand: $brand, color: $color, imageUrl: $imageUrl, images: $images, availableSizes: $availableSizes, sizeType: $sizeType, currentPrice: $currentPrice, originalPrice: $originalPrice, discountPercent: $discountPercent, currency: $currency, isInStock: $isInStock, isOnSale: $isOnSale, stockLevel: $stockLevel, description: $description, tags: $tags, sizeMatch: $sizeMatch, matchedSizes: $matchedSizes, rating: $rating, reviewCount: $reviewCount, retailer: $retailer, priceHistory: $priceHistory, firstSeen: $firstSeen, lastUpdated: $lastUpdated, lastChecked: $lastChecked)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.retailerId, retailerId) ||
                other.retailerId == retailerId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.productUrl, productUrl) ||
                other.productUrl == productUrl) &&
            (identical(other.externalProductId, externalProductId) ||
                other.externalProductId == externalProductId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.subCategory, subCategory) ||
                other.subCategory == subCategory) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            const DeepCollectionEquality()
                .equals(other._availableSizes, _availableSizes) &&
            (identical(other.sizeType, sizeType) ||
                other.sizeType == sizeType) &&
            (identical(other.currentPrice, currentPrice) ||
                other.currentPrice == currentPrice) &&
            (identical(other.originalPrice, originalPrice) ||
                other.originalPrice == originalPrice) &&
            (identical(other.discountPercent, discountPercent) ||
                other.discountPercent == discountPercent) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.isInStock, isInStock) ||
                other.isInStock == isInStock) &&
            (identical(other.isOnSale, isOnSale) ||
                other.isOnSale == isOnSale) &&
            (identical(other.stockLevel, stockLevel) ||
                other.stockLevel == stockLevel) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.sizeMatch, sizeMatch) ||
                other.sizeMatch == sizeMatch) &&
            const DeepCollectionEquality()
                .equals(other._matchedSizes, _matchedSizes) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.reviewCount, reviewCount) ||
                other.reviewCount == reviewCount) &&
            (identical(other.retailer, retailer) ||
                other.retailer == retailer) &&
            const DeepCollectionEquality()
                .equals(other._priceHistory, _priceHistory) &&
            (identical(other.firstSeen, firstSeen) ||
                other.firstSeen == firstSeen) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.lastChecked, lastChecked) ||
                other.lastChecked == lastChecked));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        retailerId,
        productName,
        productUrl,
        externalProductId,
        category,
        subCategory,
        brand,
        color,
        imageUrl,
        const DeepCollectionEquality().hash(_images),
        const DeepCollectionEquality().hash(_availableSizes),
        sizeType,
        currentPrice,
        originalPrice,
        discountPercent,
        currency,
        isInStock,
        isOnSale,
        stockLevel,
        description,
        const DeepCollectionEquality().hash(_tags),
        sizeMatch,
        const DeepCollectionEquality().hash(_matchedSizes),
        rating,
        reviewCount,
        retailer,
        const DeepCollectionEquality().hash(_priceHistory),
        firstSeen,
        lastUpdated,
        lastChecked
      ]);

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemImplCopyWith<_$ItemImpl> get copyWith =>
      __$$ItemImplCopyWithImpl<_$ItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemImplToJson(
      this,
    );
  }
}

abstract class _Item implements Item {
  const factory _Item(
      {required final String id,
      required final String retailerId,
      required final String productName,
      required final String productUrl,
      final String? externalProductId,
      required final String category,
      final String? subCategory,
      final String? brand,
      final String? color,
      required final String imageUrl,
      final List<String> images,
      final List<String> availableSizes,
      final String? sizeType,
      required final double currentPrice,
      final double? originalPrice,
      final int discountPercent,
      final String currency,
      final bool isInStock,
      final bool isOnSale,
      final String? stockLevel,
      final String? description,
      final List<String> tags,
      final bool sizeMatch,
      final List<String> matchedSizes,
      final double? rating,
      final int? reviewCount,
      final Retailer? retailer,
      final List<PricePoint> priceHistory,
      final DateTime? firstSeen,
      final DateTime? lastUpdated,
      final DateTime? lastChecked}) = _$ItemImpl;

  factory _Item.fromJson(Map<String, dynamic> json) = _$ItemImpl.fromJson;

  @override
  String get id;
  @override
  String get retailerId;
  @override
  String get productName;
  @override
  String get productUrl;
  @override
  String? get externalProductId; // Categorization
  @override
  String get category;
  @override
  String? get subCategory;
  @override
  String? get brand;
  @override
  String? get color; // Images
  @override
  String get imageUrl;
  @override
  List<String> get images; // Sizing
  @override
  List<String> get availableSizes;
  @override
  String? get sizeType; // Pricing
  @override
  double get currentPrice;
  @override
  double? get originalPrice;
  @override
  int get discountPercent;
  @override
  String get currency; // Status
  @override
  bool get isInStock;
  @override
  bool get isOnSale;
  @override
  String? get stockLevel; // Description
  @override
  String? get description;
  @override
  List<String> get tags; // Size Match (computed on client)
  @override
  bool get sizeMatch;
  @override
  List<String> get matchedSizes; // Reviews
  @override
  double? get rating;
  @override
  int? get reviewCount; // Retailer info
  @override
  Retailer? get retailer; // Price History
  @override
  List<PricePoint> get priceHistory;
  @override
  DateTime? get firstSeen;
  @override
  DateTime? get lastUpdated;
  @override
  DateTime? get lastChecked;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemImplCopyWith<_$ItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PricePoint _$PricePointFromJson(Map<String, dynamic> json) {
  return _PricePoint.fromJson(json);
}

/// @nodoc
mixin _$PricePoint {
  double get price => throw _privateConstructorUsedError;
  DateTime get recordedAt => throw _privateConstructorUsedError;
  bool get wasOnSale => throw _privateConstructorUsedError;
  int get discountPercent => throw _privateConstructorUsedError;

  /// Serializes this PricePoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PricePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PricePointCopyWith<PricePoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PricePointCopyWith<$Res> {
  factory $PricePointCopyWith(
          PricePoint value, $Res Function(PricePoint) then) =
      _$PricePointCopyWithImpl<$Res, PricePoint>;
  @useResult
  $Res call(
      {double price, DateTime recordedAt, bool wasOnSale, int discountPercent});
}

/// @nodoc
class _$PricePointCopyWithImpl<$Res, $Val extends PricePoint>
    implements $PricePointCopyWith<$Res> {
  _$PricePointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PricePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? price = null,
    Object? recordedAt = null,
    Object? wasOnSale = null,
    Object? discountPercent = null,
  }) {
    return _then(_value.copyWith(
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      recordedAt: null == recordedAt
          ? _value.recordedAt
          : recordedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      wasOnSale: null == wasOnSale
          ? _value.wasOnSale
          : wasOnSale // ignore: cast_nullable_to_non_nullable
              as bool,
      discountPercent: null == discountPercent
          ? _value.discountPercent
          : discountPercent // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PricePointImplCopyWith<$Res>
    implements $PricePointCopyWith<$Res> {
  factory _$$PricePointImplCopyWith(
          _$PricePointImpl value, $Res Function(_$PricePointImpl) then) =
      __$$PricePointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double price, DateTime recordedAt, bool wasOnSale, int discountPercent});
}

/// @nodoc
class __$$PricePointImplCopyWithImpl<$Res>
    extends _$PricePointCopyWithImpl<$Res, _$PricePointImpl>
    implements _$$PricePointImplCopyWith<$Res> {
  __$$PricePointImplCopyWithImpl(
      _$PricePointImpl _value, $Res Function(_$PricePointImpl) _then)
      : super(_value, _then);

  /// Create a copy of PricePoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? price = null,
    Object? recordedAt = null,
    Object? wasOnSale = null,
    Object? discountPercent = null,
  }) {
    return _then(_$PricePointImpl(
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      recordedAt: null == recordedAt
          ? _value.recordedAt
          : recordedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      wasOnSale: null == wasOnSale
          ? _value.wasOnSale
          : wasOnSale // ignore: cast_nullable_to_non_nullable
              as bool,
      discountPercent: null == discountPercent
          ? _value.discountPercent
          : discountPercent // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PricePointImpl implements _PricePoint {
  const _$PricePointImpl(
      {required this.price,
      required this.recordedAt,
      this.wasOnSale = false,
      this.discountPercent = 0});

  factory _$PricePointImpl.fromJson(Map<String, dynamic> json) =>
      _$$PricePointImplFromJson(json);

  @override
  final double price;
  @override
  final DateTime recordedAt;
  @override
  @JsonKey()
  final bool wasOnSale;
  @override
  @JsonKey()
  final int discountPercent;

  @override
  String toString() {
    return 'PricePoint(price: $price, recordedAt: $recordedAt, wasOnSale: $wasOnSale, discountPercent: $discountPercent)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PricePointImpl &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.recordedAt, recordedAt) ||
                other.recordedAt == recordedAt) &&
            (identical(other.wasOnSale, wasOnSale) ||
                other.wasOnSale == wasOnSale) &&
            (identical(other.discountPercent, discountPercent) ||
                other.discountPercent == discountPercent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, price, recordedAt, wasOnSale, discountPercent);

  /// Create a copy of PricePoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PricePointImplCopyWith<_$PricePointImpl> get copyWith =>
      __$$PricePointImplCopyWithImpl<_$PricePointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PricePointImplToJson(
      this,
    );
  }
}

abstract class _PricePoint implements PricePoint {
  const factory _PricePoint(
      {required final double price,
      required final DateTime recordedAt,
      final bool wasOnSale,
      final int discountPercent}) = _$PricePointImpl;

  factory _PricePoint.fromJson(Map<String, dynamic> json) =
      _$PricePointImpl.fromJson;

  @override
  double get price;
  @override
  DateTime get recordedAt;
  @override
  bool get wasOnSale;
  @override
  int get discountPercent;

  /// Create a copy of PricePoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PricePointImplCopyWith<_$PricePointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemsResponse _$ItemsResponseFromJson(Map<String, dynamic> json) {
  return _ItemsResponse.fromJson(json);
}

/// @nodoc
mixin _$ItemsResponse {
  List<Item> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get perPage => throw _privateConstructorUsedError;
  Map<String, dynamic>? get filtersApplied =>
      throw _privateConstructorUsedError;

  /// Serializes this ItemsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemsResponseCopyWith<ItemsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemsResponseCopyWith<$Res> {
  factory $ItemsResponseCopyWith(
          ItemsResponse value, $Res Function(ItemsResponse) then) =
      _$ItemsResponseCopyWithImpl<$Res, ItemsResponse>;
  @useResult
  $Res call(
      {List<Item> items,
      int total,
      int page,
      int perPage,
      Map<String, dynamic>? filtersApplied});
}

/// @nodoc
class _$ItemsResponseCopyWithImpl<$Res, $Val extends ItemsResponse>
    implements $ItemsResponseCopyWith<$Res> {
  _$ItemsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? perPage = null,
    Object? filtersApplied = freezed,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      perPage: null == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int,
      filtersApplied: freezed == filtersApplied
          ? _value.filtersApplied
          : filtersApplied // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ItemsResponseImplCopyWith<$Res>
    implements $ItemsResponseCopyWith<$Res> {
  factory _$$ItemsResponseImplCopyWith(
          _$ItemsResponseImpl value, $Res Function(_$ItemsResponseImpl) then) =
      __$$ItemsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Item> items,
      int total,
      int page,
      int perPage,
      Map<String, dynamic>? filtersApplied});
}

/// @nodoc
class __$$ItemsResponseImplCopyWithImpl<$Res>
    extends _$ItemsResponseCopyWithImpl<$Res, _$ItemsResponseImpl>
    implements _$$ItemsResponseImplCopyWith<$Res> {
  __$$ItemsResponseImplCopyWithImpl(
      _$ItemsResponseImpl _value, $Res Function(_$ItemsResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of ItemsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? perPage = null,
    Object? filtersApplied = freezed,
  }) {
    return _then(_$ItemsResponseImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      perPage: null == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int,
      filtersApplied: freezed == filtersApplied
          ? _value._filtersApplied
          : filtersApplied // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemsResponseImpl implements _ItemsResponse {
  const _$ItemsResponseImpl(
      {required final List<Item> items,
      required this.total,
      this.page = 1,
      this.perPage = 20,
      final Map<String, dynamic>? filtersApplied})
      : _items = items,
        _filtersApplied = filtersApplied;

  factory _$ItemsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemsResponseImplFromJson(json);

  final List<Item> _items;
  @override
  List<Item> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int total;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int perPage;
  final Map<String, dynamic>? _filtersApplied;
  @override
  Map<String, dynamic>? get filtersApplied {
    final value = _filtersApplied;
    if (value == null) return null;
    if (_filtersApplied is EqualUnmodifiableMapView) return _filtersApplied;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'ItemsResponse(items: $items, total: $total, page: $page, perPage: $perPage, filtersApplied: $filtersApplied)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemsResponseImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.perPage, perPage) || other.perPage == perPage) &&
            const DeepCollectionEquality()
                .equals(other._filtersApplied, _filtersApplied));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_items),
      total,
      page,
      perPage,
      const DeepCollectionEquality().hash(_filtersApplied));

  /// Create a copy of ItemsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemsResponseImplCopyWith<_$ItemsResponseImpl> get copyWith =>
      __$$ItemsResponseImplCopyWithImpl<_$ItemsResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemsResponseImplToJson(
      this,
    );
  }
}

abstract class _ItemsResponse implements ItemsResponse {
  const factory _ItemsResponse(
      {required final List<Item> items,
      required final int total,
      final int page,
      final int perPage,
      final Map<String, dynamic>? filtersApplied}) = _$ItemsResponseImpl;

  factory _ItemsResponse.fromJson(Map<String, dynamic> json) =
      _$ItemsResponseImpl.fromJson;

  @override
  List<Item> get items;
  @override
  int get total;
  @override
  int get page;
  @override
  int get perPage;
  @override
  Map<String, dynamic>? get filtersApplied;

  /// Create a copy of ItemsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemsResponseImplCopyWith<_$ItemsResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
