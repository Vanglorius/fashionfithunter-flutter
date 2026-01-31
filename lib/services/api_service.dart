import 'package:dio/dio.dart';
import '../core/config/app_config.dart';
import '../models/user.dart';
import 'storage_service.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  // Setup interceptors for auth and error handling
  static void setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add auth token to requests
          final token = await StorageService.getAccessToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          if (AppConfig.enableDebugLogging) {
            print('🚀 ${options.method} ${options.path}');
          }

          handler.next(options);
        },
        onResponse: (response, handler) {
          if (AppConfig.enableDebugLogging) {
            print('✅ ${response.statusCode} ${response.requestOptions.path}');
          }
          handler.next(response);
        },
        onError: (error, handler) async {
          if (AppConfig.enableDebugLogging) {
            print('❌ ${error.response?.statusCode} ${error.requestOptions.path}');
            print('Error: ${error.message}');
          }

          // Handle 401 Unauthorized - token expired
          if (error.response?.statusCode == 401) {
            // Clear tokens and force re-login
            await StorageService.clearTokens();
          }

          handler.next(error);
        },
      ),
    );
  }

  // ============ Auth Endpoints ============
  
  static Future<AuthResponse> login(String email, String password) async {
    try {
      final response = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });

      final authResponse = AuthResponse.fromJson(response.data);
      await StorageService.saveTokens(
        authResponse.accessToken,
        authResponse.refreshToken,
      );
      await StorageService.saveUserId(authResponse.user.id);

      return authResponse;
    } catch (e) {
      print('Login error: $e');
      rethrow;
    }
  }

  static Future<AuthResponse> register({
    required String email,
    required String password,
    String? fullName,
  }) async {
    try {
      final response = await _dio.post('/auth/register', data: {
        'email': email,
        'password': password,
        if (fullName != null) 'full_name': fullName,
      });

      final authResponse = AuthResponse.fromJson(response.data);
      await StorageService.saveTokens(
        authResponse.accessToken,
        authResponse.refreshToken,
      );
      await StorageService.saveUserId(authResponse.user.id);

      return authResponse;
    } catch (e) {
      print('Register error: $e');
      rethrow;
    }
  }

  static Future<void> logout() async {
    await StorageService.clearTokens();
  }

  static Future<User> getCurrentUser() async {
    try {
      final response = await _dio.get('/auth/me');
      return User.fromJson(response.data);
    } catch (e) {
      print('Get current user error: $e');
      rethrow;
    }
  }

  // ============ Size Profile Endpoints ============
  
  static Future<Map<String, dynamic>> getSizeProfile() async {
    try {
      final response = await _dio.get('/profile/sizes');
      return response.data;
    } catch (e) {
      print('Get size profile error: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> updateSizeProfile(Map<String, dynamic> data) async {
    try {
      final response = await _dio.put('/profile/sizes', data: data);
      return response.data;
    } catch (e) {
      print('Update size profile error: $e');
      rethrow;
    }
  }

  // ============ Products Endpoints ============
  
  static Future<Map<String, dynamic>> getProducts({
    String? category,
    String? brand,
    double? minPrice,
    double? maxPrice,
    bool? inStockOnly,
    bool filterByUserSizes = false,
    String sortBy = 'relevance',
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final response = await _dio.get('/products', queryParameters: {
        if (category != null) 'category': category,
        if (brand != null) 'brand': brand,
        if (minPrice != null) 'min_price': minPrice,
        if (maxPrice != null) 'max_price': maxPrice,
        if (inStockOnly != null) 'in_stock_only': inStockOnly,
        'filter_by_user_sizes': filterByUserSizes,
        'sort_by': sortBy,
        'page': page,
        'page_size': pageSize,
      });

      return response.data;
    } catch (e) {
      print('Get products error: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> getProduct(String productId) async {
    try {
      final response = await _dio.get('/products/$productId');
      return response.data;
    } catch (e) {
      print('Get product error: $e');
      rethrow;
    }
  }

  // ============ Favorites Endpoints ============
  
  static Future<Map<String, dynamic>> getFavorites() async {
    try {
      final response = await _dio.get('/favorites');
      return response.data;
    } catch (e) {
      print('Get favorites error: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> addFavorite(String productId) async {
    try {
      final response = await _dio.post('/favorites', data: {
        'product_id': productId,
      });
      return response.data;
    } catch (e) {
      print('Add favorite error: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> removeFavorite(String productId) async {
    try {
      final response = await _dio.delete('/favorites/$productId');
      return response.data;
    } catch (e) {
      print('Remove favorite error: $e');
      rethrow;
    }
  }

  // ============ Scraper Endpoint ============
  
  static Future<Map<String, dynamic>> runScraper() async {
    try {
      // Create a custom dio instance with longer timeout for scraping
      final scraperDio = Dio(BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: const Duration(minutes: 6),  // 6 minutes
        receiveTimeout: const Duration(minutes: 6),  // 6 minutes
        headers: {
          'Content-Type': 'application/json',
        },
      ));
      
      // Add auth token
      final token = await StorageService.getAccessToken();
      if (token != null) {
        scraperDio.options.headers['Authorization'] = 'Bearer $token';
      }
      
      final response = await scraperDio.post('/scraper/run');
      return response.data;
    } catch (e) {
      print('Run scraper error: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> runScraperWithCategory(String category, {List<String>? retailers}) async {
    try {
      // Create a custom dio instance with longer timeout for scraping
      final scraperDio = Dio(BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: const Duration(minutes: 12),  // 12 minutes for category scraping
        receiveTimeout: const Duration(minutes: 12),  // 12 minutes
        headers: {
          'Content-Type': 'application/json',
        },
      ));
      
      // Add auth token
      final token = await StorageService.getAccessToken();
      if (token != null) {
        scraperDio.options.headers['Authorization'] = 'Bearer $token';
      }
      
      // Build request data
      final Map<String, dynamic> data = {'category': category};
      if (retailers != null && retailers.isNotEmpty) {
        data['retailers'] = retailers;
      }
      
      final response = await scraperDio.post(
        '/scraper/run',
        data: data,
      );
      return response.data;
    } catch (e) {
      print('Run scraper with category error: $e');
      rethrow;
    }
  }

  // ============ User Preferences Endpoints ============
  
  static Future<Map<String, dynamic>> getPreferences() async {
    try {
      final response = await _dio.get('/preferences');
      return response.data;
    } catch (e) {
      print('Get preferences error: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> updatePreferences(Map<String, dynamic> data) async {
    try {
      final response = await _dio.put('/preferences', data: data);
      return response.data;
    } catch (e) {
      print('Update preferences error: $e');
      rethrow;
    }
  }

  // ============ Helper Methods ============
  
  static Future<bool> isFavorite(String productId) async {
    try {
      final favoritesData = await getFavorites();
      final favorites = favoritesData['favorites'] as List;
      return favorites.any((fav) => fav['product_id'] == productId);
    } catch (e) {
      return false;
    }
  }
}
