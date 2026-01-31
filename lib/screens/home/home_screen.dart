import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../services/api_service.dart';
import '../item/item_detail_screen.dart';
import '../../core/config/app_config.dart';
class HomeScreen extends StatefulWidget {

  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool _isLoading = true;
  bool _isScraperRunning = false;
  List<dynamic> _products = [];           // Filtered by user sizes
  List<dynamic> _filteredProducts = [];   // Filtered by category/brand
  List<dynamic> _featuredProducts = [];   // Randomized for featured section
  int _totalProductsInDb = 0;             // Total products in database
  String? _error;

  // Filter state
  String? _selectedCategory;
  String? _selectedBrand;
  List<String> _categories = ['All'];
  List<String> _brands = ['All'];
  String? _selectedRetailer;
  List<String> _retailers = ['All'];

  // Helper to get proxied image URL
  String? _getProxiedImageUrl(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) return null;
    final baseUrl = AppConfig.apiBaseUrl.replaceAll('/api/v1', '');
    return '$baseUrl/api/v1/images/proxy?url=${Uri.encodeComponent(imageUrl)}';
  }

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // Fetch products filtered by user's sizes
      final response = await ApiService.getProducts(
        pageSize: 250,
        sortBy: 'newest',
        filterByUserSizes: true,
      );

      // Also fetch total count (unfiltered)
      final allProductsResponse = await ApiService.getProducts(
        pageSize: 1,
        filterByUserSizes: false,
      );

      final products = response['products'] ?? [];
      
      // Extract unique categories
      final categorySet = <String>{'All'};
      for (var product in products) {
        final category = product['category'] as String?;
        if (category != null && category.isNotEmpty) {
          categorySet.add(category);
        }
      }

      // Extract unique brands
      final brandSet = <String>{'All'};
      for (var product in products) {
        final brand = product['brand'] as String?;
        if (brand != null && brand.isNotEmpty) {
          brandSet.add(brand);
        }
      }

       // Extract unique retailers
       final retailerSet = <String>{'All'};
       for (var product in products) {
         final retailer = product['retailer'] as String?;
         if (retailer != null && retailer.isNotEmpty) {
           retailerSet.add(retailer);
         }
       }

      // Create a shuffled copy for featured products
      final featured = List<dynamic>.from(products);
      featured.shuffle(Random());

      setState(() {
        _products = products;
        _filteredProducts = products;
        _featuredProducts = featured.take(10).toList(); // Take 10 random products
        _totalProductsInDb = allProductsResponse['total'] ?? _products.length;
        _categories = categorySet.toList()..sort();
        _brands = brandSet.toList()..sort();
        _retailers = retailerSet.toList()..sort();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load products: $e';
        _isLoading = false;
      });
      print('Error loading products: $e');
    }
  }

  void _filterProducts() {
    setState(() {
      _filteredProducts = _products.where((product) {
        // Category filter
        if (_selectedCategory != null && _selectedCategory != 'All') {
          final category = product['category'] as String? ?? '';
          if (category != _selectedCategory) {
            return false;
          }
        }

        // Brand filter
        if (_selectedBrand != null && _selectedBrand != 'All') {
          final brand = product['brand'] as String? ?? '';
          if (brand != _selectedBrand) {
            return false;
          }
        }

        // Retailer filter
        if (_selectedRetailer != null && _selectedRetailer != 'All') {
          final retailer = product['retailer'] as String? ?? '';
          if (retailer != _selectedRetailer) {
            return false;
          }
        }

        return true;
      }).toList();
    });
  }

  Future<void> _showScraperSelectionDialog() async {
    // Track selected retailers
    final Map<String, bool> selectedRetailers = {
      'DXL': true,
      'KingSize': true,
      '2BigFeet': true,
    };
    bool selectAll = true;

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            // Check if all are selected
            selectAll = selectedRetailers.values.every((v) => v);
            
            return AlertDialog(
              title: const Text('Find Products'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Select retailers to search:',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    // Select All checkbox
                    CheckboxListTile(
                      title: const Text('Select All', style: TextStyle(fontWeight: FontWeight.bold)),
                      value: selectAll,
                      activeColor: AppColors.primary,
                      onChanged: (bool? value) {
                        setDialogState(() {
                          final newValue = value ?? false;
                          selectedRetailers.updateAll((key, _) => newValue);
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),
                    
                    const Divider(),
                    
                    // DXL
                    CheckboxListTile(
                      title: const Text('DXL'),
                      subtitle: const Text('Big & Tall clothing', style: TextStyle(fontSize: 12)),
                      value: selectedRetailers['DXL'],
                      activeColor: AppColors.primary,
                      onChanged: (bool? value) {
                        setDialogState(() {
                          selectedRetailers['DXL'] = value ?? false;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),
                    
                    // KingSize
                    CheckboxListTile(
                      title: const Text('KingSize'),
                      subtitle: const Text('Big & Tall clothing', style: TextStyle(fontSize: 12)),
                      value: selectedRetailers['KingSize'],
                      activeColor: AppColors.primary,
                      onChanged: (bool? value) {
                        setDialogState(() {
                          selectedRetailers['KingSize'] = value ?? false;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),
                    
                    // 2BigFeet
                    CheckboxListTile(
                      title: const Text('2BigFeet'),
                      subtitle: const Text('Extended size shoes', style: TextStyle(fontSize: 12)),
                      value: selectedRetailers['2BigFeet'],
                      activeColor: AppColors.primary,
                      onChanged: (bool? value) {
                        setDialogState(() {
                          selectedRetailers['2BigFeet'] = value ?? false;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Get list of selected retailers
                    final selected = selectedRetailers.entries
                        .where((e) => e.value)
                        .map((e) => e.key)
                        .toList();
                    
                    if (selected.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please select at least one retailer')),
                      );
                      return;
                    }
                    
                    Navigator.of(context).pop({'retailers': selected});
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Search'),
                ),
              ],
            );
          },
        );
      },
    );

    if (result != null && result['retailers'] != null) {
      _runScraper('all', retailers: result['retailers'] as List<String>);
    }
  }

  Future<void> _runScraper(String category, {List<String>? retailers}) async {
    setState(() {
      _isScraperRunning = true;
    });

    try {
      final result = await ApiService.runScraperWithCategory(category, retailers: retailers).timeout(
        const Duration(minutes: 12),
      );

      if (mounted) {
        final message = result['message'] ?? 'Scraper completed successfully!';
        final hasWarning = message.contains('Warning');

        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Row(
              children: [
                Icon(
                  hasWarning ? Icons.warning : Icons.check_circle,
                  color: hasWarning ? Colors.orange : Colors.green,
                  size: 28,
                ),
                const SizedBox(width: 12),
                const Text('Scraper Complete!'),
              ],
            ),
            content: Text(
              message,
              style: const TextStyle(fontSize: 16),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );

        _loadProducts();
      }
    } on TimeoutException {
      print('Scraper timeout');
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Row(
              children: [
                Icon(Icons.timer_off, color: Colors.orange, size: 28),
                SizedBox(width: 12),
                Text('Scraper Timeout'),
              ],
            ),
            content: const Text(
              'The scraper is taking too long. Please try again.',
              style: TextStyle(fontSize: 16),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      print('Scraper error: $e');
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Row(
              children: [
                Icon(Icons.error_outline, color: Colors.red, size: 28),
                SizedBox(width: 12),
                Text('Scraper Error'),
              ],
            ),
            content: Text(
              'Error running scraper: ${e.toString()}',
              style: const TextStyle(fontSize: 16),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isScraperRunning = false;
        });
      }
    }
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        break;
      case 1:
        AppRouter.navigateToSearch(context);
        break;
      case 2:
        AppRouter.navigateToFavorites(context);
        break;
      case 3:
        Navigator.pushNamed(context, AppRouter.profileView);
        break;
    }
  }

  double _getPrice(Map<String, dynamic> product) {
    try {
      final priceValue = product['current_price'];
      if (priceValue == null) return 0.0;
      if (priceValue is String) {
        // Remove any $ signs or commas
        final cleanPrice = priceValue.replaceAll(RegExp(r'[^\d.]'), '');
        return double.tryParse(cleanPrice) ?? 0.0;
      } else if (priceValue is num) {
        return priceValue.toDouble();
      }
    } catch (e) {
      print('Error parsing price: $e');
      return 0.0;
    }
    return 0.0;
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    final price = _getPrice(product);
    final imageUrl = product['image_url'] as String?;
    final proxiedUrl = _getProxiedImageUrl(imageUrl);

    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ItemDetailScreen(product: product),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            AspectRatio(
              aspectRatio: 1.0,
              child: Container(
                color: Colors.grey[100],
                child: proxiedUrl != null
                    ? Image.network(
                        proxiedUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: Icon(Icons.shopping_bag,
                                size: 40, color: Colors.grey[400]),
                          );
                        },
                      )
                    : Center(
                        child: Icon(Icons.shopping_bag,
                            size: 40, color: Colors.grey[400]),
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['brand'] ?? 'Unknown Brand',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey[600],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product['product_name'] ?? 'Unknown Product',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product['retailer'] ?? '',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey[500],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedCard(Map<String, dynamic> product) {
    final price = _getPrice(product);
    final imageUrl = product['image_url'] as String?;
    final proxiedUrl = _getProxiedImageUrl(imageUrl);

    return Container(
      width: 160,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ItemDetailScreen(product: product),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              AspectRatio(
                aspectRatio: 1,
                child: Container(
                  color: Colors.grey[100],
                  child: proxiedUrl != null
                      ? Image.network(
                          proxiedUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(
                              child: Icon(Icons.shopping_bag,
                                  size: 40, color: Colors.grey[400]),
                            );
                          },
                        )
                      : Center(
                          child: Icon(Icons.shopping_bag,
                              size: 40, color: Colors.grey[400]),
                        ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product['brand'] ?? 'Unknown Brand',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      product['product_name'] ?? 'Unknown Product',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '\$${price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      product['retailer'] ?? '',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey[500],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Featured products count (from the shuffled list)
    final featuredCount = _featuredProducts.length;
    
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, size: 48, color: Colors.red),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(
                          _error!,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadProducts,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadProducts,
                  child: CustomScrollView(
                    slivers: [
                      // App bar
                      SliverAppBar(
                        floating: true,
                        backgroundColor: Colors.white,
                        elevation: 0,
                        title: const Text(
                          'FashionFitHunter',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        actions: [
                          if (AppConfig.isDevelopment)
                            TextButton.icon(
                              onPressed: _isScraperRunning ? null : _showScraperSelectionDialog,
                              icon: _isScraperRunning
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    )
                                  : const Icon(Icons.refresh, size: 20),
                              label: Text(_isScraperRunning ? 'Searching...' : 'Find More'),
                            ),
							
                          IconButton(
                            icon: const Icon(Icons.notifications_outlined,
                                color: AppColors.textPrimary),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Notifications coming soon!')),
                              );
                            },
                          ),
                        ],
                      ),

                      // FEATURED PRODUCTS - AT THE VERY TOP (Randomized)
                      if (_featuredProducts.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Container(
                            color: Colors.white,
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.red.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(Icons.local_fire_department,
                                          color: Colors.red, size: 20),
                                    ),
                                    const SizedBox(width: 10),
                                    const Text(
                                      'Featured Products',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                // Scroll indicator
                                Row(
                                  children: [
                                    Icon(Icons.swipe, size: 16, color: Colors.grey[500]),
                                    const SizedBox(width: 4),
                                    Text(
                                      '$featuredCount items',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[500],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        SliverToBoxAdapter(
                          child: Container(
                            color: Colors.white,
                            child: SizedBox(
                              height: 280,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                itemCount: featuredCount,
                                itemBuilder: (context, index) {
                                  // Use the shuffled _featuredProducts list
                                  return _buildFeaturedCard(_featuredProducts[index]);
                                },
                              ),
                            ),
                          ),
                        ),
                        
                        // Small divider after featured
                        SliverToBoxAdapter(
                          child: Container(
                            color: Colors.white,
                            height: 16,
                          ),
                        ),
                      ],

                      // Search bar
                      SliverToBoxAdapter(
                        child: Container(
                          color: Colors.white,
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          child: InkWell(
                            onTap: () => AppRouter.navigateToSearch(context),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.search, color: Colors.grey[600]),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Search $_totalProductsInDb products...',
                                    style: TextStyle(
                                        color: Colors.grey[600], fontSize: 16),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Stats banner - shows both total and filtered counts
                      SliverToBoxAdapter(
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      '$_totalProductsInDb',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Text(
                                      'Total Products',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 1,
                                height: 40,
                                color: Colors.white30,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      '${_products.length}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Text(
                                      'Match Your Sizes',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // YOUR PRODUCTS section header
                      SliverToBoxAdapter(
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(Icons.shopping_bag,
                                        color: AppColors.primary, size: 20),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    'Your Products (${_filteredProducts.length})',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              TextButton.icon(
                                onPressed: () => AppRouter.navigateToSearch(context),
                                icon: const Icon(Icons.grid_view, size: 18),
                                label: const Text('Browse All'),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Filter dropdowns
                      SliverToBoxAdapter(
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                          child: Row(
                            children: [
                              // Category filter
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Category',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[100],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: _selectedCategory ?? 'All',
                                          isExpanded: true,
                                          items: _categories.map((category) {
                                            return DropdownMenuItem(
                                              value: category,
                                              child: Text(category, style: const TextStyle(fontSize: 14)),
                                            );
                                          }).toList(),
                                          onChanged: (value) {
                                            setState(() {
                                              _selectedCategory = value == 'All' ? null : value;
                                            });
                                            _filterProducts();
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Brand filter
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Brand',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[100],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: _selectedBrand ?? 'All',
                                          isExpanded: true,
                                          items: _brands.map((brand) {
                                            return DropdownMenuItem(
                                              value: brand,
                                              child: Text(brand, style: const TextStyle(fontSize: 14)),
                                            );
                                          }).toList(),
                                          onChanged: (value) {
                                            setState(() {
                                              _selectedBrand = value == 'All' ? null : value;
                                            });
                                            _filterProducts();
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Retailer filter
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Retailer',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.grey[100],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: _selectedRetailer ?? 'All',
                                          isExpanded: true,
                                          items: _retailers.map((retailer) {
                                            return DropdownMenuItem(
                                              value: retailer,
                                              child: Text(retailer, style: const TextStyle(fontSize: 14)),
                                            );
                                          }).toList(),
                                          onChanged: (value) {
                                            setState(() {
                                              _selectedRetailer = value == 'All' ? null : value;
                                            });
                                            _filterProducts();
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Scroll hint
                      if (_filteredProducts.length > 4)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 16, bottom: 8),
                            child: Row(
                              children: [
                                Icon(Icons.touch_app, size: 14, color: Colors.grey[500]),
                                const SizedBox(width: 6),
                                Text(
                                  'Tap to view details • Scroll to see all',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[500],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                      // Products grid
                      SliverPadding(
                        padding: const EdgeInsets.all(16),
                        sliver: _filteredProducts.isEmpty
                            ? SliverToBoxAdapter(
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.search_off,
                                          size: 64, color: Colors.grey[400]),
                                      const SizedBox(height: 16),
                                      Text(
                                        'No products found',
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        (_selectedCategory != null || _selectedBrand != null)
                                          ? 'Try adjusting your filters'
                                          : AppConfig.isDevelopment 
                                            ? 'Tap "Find More" to search for products'
                                            : 'New products are added regularly. Pull down to refresh.',
                                      ),
                                      const SizedBox(height: 16),
                                      if (AppConfig.isDevelopment && _selectedCategory == null && _selectedBrand == null)
                                        ElevatedButton.icon(
                                          onPressed: _showScraperSelectionDialog,
                                          icon: const Icon(Icons.search),
                                          label: const Text('Find Products'),
                                        ),
                                    ],
                                  ),
                                ),
                              )
                            : SliverGrid(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 4,
                                  childAspectRatio: 0.72,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                ),
                                delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                    return _buildProductCard(_filteredProducts[index]);
                                  },
                                  childCount: _filteredProducts.length,
                                ),
                              ),
                      ),

                      // Bottom padding
                      const SliverToBoxAdapter(child: SizedBox(height: 24)),
                    ],
                  ),
                ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
