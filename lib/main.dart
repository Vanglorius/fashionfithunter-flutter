import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:firebase_core/firebase_core.dart';  // Disabled for now
import 'app.dart';
import 'core/config/app_config.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  // await Firebase.initializeApp();  // Disabled for now
  
  // Initialize storage service
  await StorageService.init();
  
  // Setup API interceptors
  ApiService.setupInterceptors();
  
  // Load app configuration
  await AppConfig.loadConfig();
  
  runApp(
    const ProviderScope(
      child: FashionFitHunterApp(),
    ),
  );
}
