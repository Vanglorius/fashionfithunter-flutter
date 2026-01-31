import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../services/api_service.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({Key? key}) : super(key: key);

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isLoading = false;
  bool _isLoadingProfile = true;

  // Size selections
  List<String> _shoeSizes = [];
  String? _shoeWidth;
  List<String> _shirtSizes = [];
  String? _neckSize;
  String? _sleeveLength;
  List<String> _waistSizes = [];
  List<String> _inseamLengths = [];

  @override
  void initState() {
    super.initState();
    _loadExistingProfile();
  }

  Future<void> _loadExistingProfile() async {
    try {
      final profile = await ApiService.getSizeProfile();
      if (profile != null && mounted) {
        setState(() {
          _shoeSizes = List<String>.from(profile['shoe_sizes'] ?? []);
          _shoeWidth = profile['shoe_width'];
          _shirtSizes = List<String>.from(profile['shirt_sizes'] ?? []);
          _neckSize = profile['neck_size'];
          _sleeveLength = profile['sleeve_length'];
          _waistSizes = List<String>.from(profile['waist_sizes'] ?? []);
          _inseamLengths = List<String>.from(profile['inseam_lengths'] ?? []);
          _isLoadingProfile = false;
        });
      } else {
        setState(() => _isLoadingProfile = false);
      }
    } catch (e) {
      print('Error loading profile: $e');
      setState(() => _isLoadingProfile = false);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _saveProfile();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _saveProfile() async {
    setState(() => _isLoading = true);

    try {
      final profileData = {
        'shoe_sizes': _shoeSizes,
        'shoe_width': _shoeWidth,
        'shirt_sizes': _shirtSizes,
        'neck_size': _neckSize,
        'sleeve_length': _sleeveLength,
        'waist_sizes': _waistSizes,
        'inseam_lengths': _inseamLengths,
        'preferred_categories': ['clothing', 'shoes'],
      };

      await ApiService.updateSizeProfile(profileData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile saved successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving profile: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildSizeChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildMultiSelectChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey[300]!,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected)
              const Padding(
                padding: EdgeInsets.only(right: 4),
                child: Icon(Icons.check, size: 16, color: Colors.white),
              ),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShoeSizePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.directions_walk, size: 64, color: AppColors.primary),
          const SizedBox(height: 24),
          const Text(
            'Shoe Sizes',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Select all sizes that fit you (multiple allowed)',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 32),
          const Text('US Men\'s Size', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              // Extended shoe sizes from 7 to 20 in 0.5 increments
              for (int size = 12; size <= 20; size += 1)
                _buildMultiSelectChip(
                  size % 1 == 0 ? size.toInt().toString() : size.toString(),
                  _shoeSizes.contains(size % 1 == 0 ? size.toInt().toString() : size.toString()),
                  () {
                    final sizeStr = size % 1 == 0 ? size.toInt().toString() : size.toString();
                    setState(() {
                      if (_shoeSizes.contains(sizeStr)) {
                        _shoeSizes.remove(sizeStr);
                      } else {
                        _shoeSizes.add(sizeStr);
                      }
                    });
                  },
                ),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Width', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: ['Narrow', 'Medium', 'Wide', 'Extra Wide'].map((width) {
              return _buildSizeChip(
                width,
                _shoeWidth == width,
                () => setState(() => _shoeWidth = width),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildShirtSizePage() {
    // Expanded shirt sizes including regular and tall variants up to 7XL
    final List<String> shirtSizeOptions = [
      // Regular sizes
      'S', 'M', 'L', 'XL', '2XL', '3XL', '4XL', '5XL', '6XL', '7XL',
      // Tall sizes
      'LT', 'XLT', '2XLT', '3XLT', '4XLT', '5XLT', '6XLT', '7XLT',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.checkroom, size: 64, color: AppColors.primary),
          const SizedBox(height: 24),
          const Text(
            'Shirt Sizes',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Select all sizes that fit you (multiple allowed)',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 32),
          const Text('Regular Sizes', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['S', 'M', 'L', 'XL', '2XL', '3XL', '4XL', '5XL', '6XL', '7XL'].map((size) {
              final isSelected = _shirtSizes.contains(size);
              return _buildMultiSelectChip(
                size,
                isSelected,
                () {
                  setState(() {
                    if (isSelected) {
                      _shirtSizes.remove(size);
                    } else {
                      _shirtSizes.add(size);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          const Text('Tall Sizes', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ['LT', 'XLT', '2XLT', '3XLT', '4XLT', '5XLT', '6XLT', '7XLT'].map((size) {
              final isSelected = _shirtSizes.contains(size);
              return _buildMultiSelectChip(
                size,
                isSelected,
                () {
                  setState(() {
                    if (isSelected) {
                      _shirtSizes.remove(size);
                    } else {
                      _shirtSizes.add(size);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          const Text('Neck Size (Optional)', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (double size = 14; size <= 22; size += 0.5)
                _buildSizeChip(
                  '${size % 1 == 0 ? size.toInt() : size}"',
                  _neckSize == '${size % 1 == 0 ? size.toInt() : size}"',
                  () => setState(() => _neckSize = '${size % 1 == 0 ? size.toInt() : size}"'),
                ),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Sleeve Length (Optional)', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (int length = 32; length <= 40; length++)
                _buildSizeChip(
                  '$length"',
                  _sleeveLength == '$length"',
                  () => setState(() => _sleeveLength = '$length"'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPantsSizePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.straighten, size: 64, color: AppColors.primary),
          const SizedBox(height: 24),
          const Text(
            'Pants Sizes',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Select all sizes that fit you (multiple allowed)',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 32),
          const Text('Waist Size', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              // Extended waist sizes from 28 to 60 in increments of 2
              for (int size = 28; size <= 60; size += 2)
                _buildMultiSelectChip(
                  '$size"',
                  _waistSizes.contains('$size"'),
                  () {
                    setState(() {
                      if (_waistSizes.contains('$size"')) {
                        _waistSizes.remove('$size"');
                      } else {
                        _waistSizes.add('$size"');
                      }
                    });
                  },
                ),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Inseam Length', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (int length = 28; length <= 38; length += 2)
                _buildMultiSelectChip(
                  '$length"',
                  _inseamLengths.contains('$length"'),
                  () {
                    setState(() {
                      if (_inseamLengths.contains('$length"')) {
                        _inseamLengths.remove('$length"');
                      } else {
                        _inseamLengths.add('$length"');
                      }
                    });
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoadingProfile) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  for (int i = 0; i < 3; i++) ...[
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: i <= _currentPage ? AppColors.primary : Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    if (i < 2) const SizedBox(width: 8),
                  ],
                ],
              ),
            ),

            // Page content
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                children: [
                  _buildShoeSizePage(),
                  _buildShirtSizePage(),
                  _buildPantsSizePage(),
                ],
              ),
            ),

            // Navigation buttons
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  if (_currentPage > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _previousPage,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: const BorderSide(color: AppColors.primary),
                        ),
                        child: const Text('Back'),
                      ),
                    ),
                  if (_currentPage > 0) const SizedBox(width: 16),
                  Expanded(
                    flex: _currentPage == 0 ? 1 : 1,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(_currentPage < 2 ? 'Continue' : 'Save Profile'),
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
