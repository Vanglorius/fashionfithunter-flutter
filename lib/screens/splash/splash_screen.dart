import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../services/storage_service.dart';
import '../../services/api_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initialize();
  }
  
  Future<void> _initialize() async {
    // Wait minimum 2 seconds for splash
    await Future.delayed(const Duration(seconds: 2));
    
    try {
      // Check if user is logged in
      final token = await StorageService.getAccessToken();
      
      if (token != null) {
        // User is logged in, verify token is valid
        try {
          await ApiService.getCurrentUser();
          
          // Check if profile is set up
          final profileId = StorageService.getDefaultProfileId();
          
          if (mounted) {
            if (profileId != null) {
              // Go to home
              AppRouter.navigateToHome(context);
            } else {
              // Go to profile setup
              AppRouter.navigateToProfileSetup(context);
            }
          }
        } catch (e) {
          // Token invalid, go to onboarding
          if (mounted) {
            AppRouter.navigateToOnboarding(context);
          }
        }
      } else {
        // User not logged in
        final hasSeenOnboarding = StorageService.hasCompletedOnboarding();
        
        if (mounted) {
          if (hasSeenOnboarding) {
            AppRouter.navigateToLogin(context);
          } else {
            AppRouter.navigateToOnboarding(context);
          }
        }
      }
    } catch (e) {
      // Error during initialization, go to onboarding
      if (mounted) {
        AppRouter.navigateToOnboarding(context);
      }
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.search,
                size: 64,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 24),
            
            // App name
            const Text(
              'FashionFitHunter',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            
            // Tagline
            const Text(
              'Find Your Size, Every Time',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 48),
            
            // Loading indicator
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
