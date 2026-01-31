class AppConstants {
  // API
  static const String apiBaseUrl = 'https://api.fashionfithunter.com/v1';
  static const String apiTimeout = '30000'; // milliseconds
  
  // Storage Keys
  static const String keyAccessToken = 'access_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyUserId = 'user_id';
  static const String keyUserEmail = 'user_email';
  static const String keyDefaultProfileId = 'default_profile_id';
  
  // App Info
  static const String appName = 'FashionFitHunter';
  static const String appTagline = 'Find Your Size, Every Time';
  static const String supportEmail = 'support@fashionfithunter.com';
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Sizes
  static const List<String> shoeSizes = [
    '8', '8.5', '9', '9.5', '10', '10.5', '11', '11.5',
    '12', '12.5', '13', '13.5', '14', '14.5', '15', '15.5',
    '16', '16.5', '17', '17.5', '18'
  ];
  
  static const List<String> shoeWidths = [
    'B - Narrow',
    'D - Standard',
    '2E - Wide',
    '4E - Extra Wide',
  ];
  
  static const List<String> shirtSizes = [
    'S', 'M', 'L', 'XL', '2XL', '3XL', '4XL', '5XL',
  ];
  
  static const List<String> tallShirtSizes = [
    'LT', 'XLT', '2XLT', '3XLT', '4XLT', '5XLT',
  ];
  
  // Categories
  static const List<String> categories = [
    'Sneakers',
    'Dress Shirts',
    'Casual Shirts',
    'Jeans',
    'Pants',
    'Outerwear',
    'Activewear',
  ];
  
  // Sort Options
  static const Map<String, String> sortOptions = {
    'relevance': 'Relevance',
    'price_asc': 'Price: Low to High',
    'price_desc': 'Price: High to Low',
    'discount': 'Biggest Discount',
    'newest': 'Newest',
  };
  
  // Subscription Tiers
  static const String tierFree = 'free';
  static const String tierPremium = 'premium';
  static const String tierPro = 'pro';
  
  // Premium Features
  static const int freeRetailerLimit = 3;
  static const int freeAlertLimit = 5;
  
  // URLs
  static const String privacyPolicyUrl = 'https://fashionfithunter.com/privacy';
  static const String termsOfServiceUrl = 'https://fashionfithunter.com/terms';
  static const String helpCenterUrl = 'https://help.fashionfithunter.com';
}
