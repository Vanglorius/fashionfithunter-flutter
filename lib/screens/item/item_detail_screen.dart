import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_colors.dart';
import '../../services/api_service.dart';

class ItemDetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;

  const ItemDetailScreen({Key? key, required this.product}) : super(key: key);

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  String? _selectedSize;
  bool _isFavorite = false;
  bool _isCheckingFavorite = true;
  bool _isSavingFavorite = false;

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
    // Pre-select first available size
    final sizes = widget.product['available_sizes'] as List?;
    if (sizes != null && sizes.isNotEmpty) {
      _selectedSize = sizes[0].toString();
    }
    _checkIfFavorite();
  }

  Future<void> _checkIfFavorite() async {
    try {
      final favorites = await ApiService.getFavorites();
      final favoritesList = favorites['favorites'] as List? ?? [];

      final productId = widget.product['id'].toString();
      final isFav = favoritesList.any((fav) =>
        fav['product_id'].toString() == productId
      );

      setState(() {
        _isFavorite = isFav;
        _isCheckingFavorite = false;
      });
    } catch (e) {
      print('Error checking favorite: $e');
      setState(() {
        _isCheckingFavorite = false;
      });
    }
  }

  // Handle price conversion
  double _getPrice() {
    try {
      final priceValue = widget.product['current_price'];
      if (priceValue is String) {
        return double.parse(priceValue);
      } else if (priceValue is num) {
        return priceValue.toDouble();
      }
    } catch (e) {
      return 0.0;
    }
    return 0.0;
  }

  double? _getOriginalPrice() {
    try {
      final originalValue = widget.product['original_price'];
      if (originalValue != null) {
        if (originalValue is String) {
          return double.parse(originalValue);
        } else if (originalValue is num) {
          return originalValue.toDouble();
        }
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<void> _openProductUrl() async {
    final url = widget.product['product_url'] as String?;
    if (url != null && url.isNotEmpty) {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not open product page')),
          );
        }
      }
    }
  }

  Future<void> _toggleFavorite() async {
    if (_isSavingFavorite) return;

    setState(() {
      _isSavingFavorite = true;
    });

    try {
      final productId = widget.product['id'].toString();

      if (_isFavorite) {
        await ApiService.removeFavorite(productId);
        setState(() {
          _isFavorite = false;
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Removed from favorites'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      } else {
        await ApiService.addFavorite(productId);
        setState(() {
          _isFavorite = true;
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Added to favorites!'),
              duration: Duration(seconds: 2),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      print('Error toggling favorite: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() {
        _isSavingFavorite = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final price = _getPrice();
    final originalPrice = _getOriginalPrice();
    final sizes = (widget.product['available_sizes'] as List?) ?? [];
    final imageUrl = widget.product['image_url'] as String?;
    final proxiedUrl = _getProxiedImageUrl(imageUrl);
    final hasDiscount = originalPrice != null && originalPrice > price;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // App Bar with back button and favorite
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            backgroundColor: Colors.white,
            foregroundColor: AppColors.textPrimary,
            elevation: 0,
            actions: [
              IconButton(
                icon: _isCheckingFavorite
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(
                        _isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: _isFavorite ? Colors.red : AppColors.textPrimary,
                      ),
                onPressed: _isCheckingFavorite ? null : _toggleFavorite,
              ),
              IconButton(
                icon: const Icon(Icons.share),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Share feature coming soon!')),
                  );
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: Colors.grey[100],
                child: proxiedUrl != null
                    ? Image.network(
                        proxiedUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: Icon(
                              Icons.shopping_bag,
                              size: 100,
                              color: Colors.grey[400],
                            ),
                          );
                        },
                      )
                    : Center(
                        child: Icon(
                          Icons.shopping_bag,
                          size: 100,
                          color: Colors.grey[400],
                        ),
                      ),
              ),
            ),
          ),

          // Product details
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Brand
                  Text(
                    widget.product['brand'] ?? 'Unknown Brand',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Product Name
                  Text(
                    widget.product['product_name'] ?? 'Unknown Product',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Price
                  Row(
                    children: [
                      Text(
                        '\$${price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      if (hasDiscount) ...[
                        const SizedBox(width: 12),
                        Text(
                          '\$${originalPrice!.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '-${((1 - price / originalPrice) * 100).toInt()}%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Retailer
                  Row(
                    children: [
                      Icon(Icons.store, size: 18, color: Colors.grey[600]),
                      const SizedBox(width: 8),
                      Text(
                        'Sold by ${widget.product['retailer'] ?? 'Unknown'}',
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Stock status
                  Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: 18,
                        color: Colors.green[600],
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'In Stock',
                        style: TextStyle(
                          color: Colors.green[700],
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Size selector
                  if (sizes.isNotEmpty) ...[
                    const Text(
                      'Available Sizes',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: sizes.map((size) {
                        final sizeStr = size.toString();
                        final isSelected = sizeStr == _selectedSize;
                        return InkWell(
                          onTap: () {
                            setState(() {
                              _selectedSize = sizeStr;
                            });
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.grey[100],
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : Colors.grey[300]!,
                                width: 2,
                              ),
                            ),
                            child: Text(
                              sizeStr,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 32),
                  ],

                  // Description (if available)
                  if (widget.product['description'] != null &&
                      widget.product['description'].toString().isNotEmpty) ...[
                    const Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.product['description'],
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],

                  // Category
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.category, color: Colors.grey[600]),
                        const SizedBox(width: 12),
                        Text(
                          'Category: ${widget.product['category'] ?? 'Unknown'}',
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 100), // Space for bottom buttons
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom buttons
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              // Add to Favorites button
              Expanded(
                flex: 1,
                child: OutlinedButton.icon(
                  onPressed: _isSavingFavorite ? null : _toggleFavorite,
                  icon: _isSavingFavorite
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(
                          _isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: _isFavorite ? Colors.red : AppColors.primary,
                        ),
                  label: Text(
                    _isFavorite ? 'Saved' : 'Save',
                    style: TextStyle(
                      color: _isFavorite ? Colors.red : AppColors.primary,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: BorderSide(
                      color: _isFavorite ? Colors.red : AppColors.primary,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // View on Retailer button
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: _openProductUrl,
                  icon: const Icon(Icons.shopping_cart, color: Colors.white),
                  label: const Text(
                    'View on Retailer',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
