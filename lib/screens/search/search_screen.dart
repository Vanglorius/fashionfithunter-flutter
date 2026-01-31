import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../services/api_service.dart';
import '../item/item_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = true;
  List<dynamic> _allProducts = [];
  List<dynamic> _filteredProducts = [];
  String? _error;

  String? _selectedCategory;
  String? _selectedBrand;
  String? _selectedRetailer;

  List<String> _categories = ['All'];
  List<String> _brands = ['All'];
  List<String> _retailers = ['All'];

  // Image proxy base URL
  static const String _imageProxyBase = 'http://localhost:8000/api/v1/images/proxy?url=';

  // Helper to get proxied image URL
  String? _getProxiedImageUrl(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) return null;
    return '$_imageProxyBase${Uri.encodeComponent(imageUrl)}';
  }

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadProducts() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final response = await ApiService.getProducts(pageSize: 250);

      final products = response['products'] ?? [];

      // Extract unique brands
      final brandSet = <String>{'All'};
      for (var product in products) {
        final brand = product['brand'] as String?;
        if (brand != null && brand.isNotEmpty) {
          brandSet.add(brand);
        }
      }

      // Extract unique categories
      final categorySet = <String>{'All'};
      for (var product in products) {
        final category = product['category'] as String?;
        if (category != null && category.isNotEmpty) {
          categorySet.add(category);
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

      setState(() {
        _allProducts = products;
        _filteredProducts = products;
        _brands = brandSet.toList()..sort();
        _categories = categorySet.toList()..sort();
        _retailers = retailerSet.toList()..sort();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load products: $e';
        _isLoading = false;
      });
    }
  }

  void _filterProducts() {
    setState(() {
      _filteredProducts = _allProducts.where((product) {
        // Search filter
        if (_searchController.text.isNotEmpty) {
          final searchLower = _searchController.text.toLowerCase();
          final name = (product['product_name'] as String? ?? '').toLowerCase();
          final brand = (product['brand'] as String? ?? '').toLowerCase();

          if (!name.contains(searchLower) && !brand.contains(searchLower)) {
            return false;
          }
        }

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Browse Products'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => _filterProducts(),
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _filterProducts();
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Filters
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                // Category filter
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    decoration: InputDecoration(
                      labelText: 'Category',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: _categories.map((category) {
                      return DropdownMenuItem(
                        value: category == 'All' ? null : category,
                        child: Text(category),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedCategory = value;
                      });
                      _filterProducts();
                    },
                  ),
                ),
                const SizedBox(width: 12),
                // Brand filter
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedBrand,
                    decoration: InputDecoration(
                      labelText: 'Brand',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: _brands.map((brand) {
                      return DropdownMenuItem(
                        value: brand == 'All' ? null : brand,
                        child: Text(brand),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedBrand = value;
                      });
                      _filterProducts();
                    },
                  ),
                ),
                const SizedBox(width: 12),
                // Retailer filter
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedRetailer,
                    decoration: InputDecoration(
                      labelText: 'Retailer',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    items: _retailers.map((retailer) {
                      return DropdownMenuItem(
                        value: retailer == 'All' ? null : retailer,
                        child: Text(retailer),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedRetailer = value;
                      });
                      _filterProducts();
                    },
                  ),
                ),
              ],
            ),
          ),

          // Results count
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              children: [
                Text(
                  '${_filteredProducts.length} products found',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Products grid
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline, size: 48, color: Colors.red),
                            const SizedBox(height: 16),
                            Text(_error!),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: _loadProducts,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : _filteredProducts.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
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
                                  'Try adjusting your filters',
                                  style: TextStyle(color: Colors.grey[500]),
                                ),
                              ],
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.all(16),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              childAspectRatio: 0.65,
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                            ),
                            itemCount: _filteredProducts.length,
                            itemBuilder: (context, index) {
                              return _buildProductCard(_filteredProducts[index]);
                            },
                          ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    // Handle price conversion
    double price = 0.0;
    try {
      final priceValue = product['current_price'];
      if (priceValue is String) {
        price = double.parse(priceValue);
      } else if (priceValue is num) {
        price = priceValue.toDouble();
      }
    } catch (e) {
      price = 0.0;
    }

    final sizes = (product['available_sizes'] as List?)?.take(3).join(', ') ?? 'N/A';
    final imageUrl = product['image_url'] as String?;
    final proxiedUrl = _getProxiedImageUrl(imageUrl);

    return Card(
      elevation: 1,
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
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: proxiedUrl != null
                    ? ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.network(
                          proxiedUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(
                              child: Icon(Icons.shopping_bag, size: 48, color: Colors.grey[400]),
                            );
                          },
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                        ),
                      )
                    : Center(
                        child: Icon(Icons.shopping_bag, size: 48, color: Colors.grey[400]),
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['brand'] ?? 'Unknown',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product['product_name'] ?? 'Unknown Product',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Sizes: $sizes',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$${price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product['retailer'] ?? 'DXL',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
