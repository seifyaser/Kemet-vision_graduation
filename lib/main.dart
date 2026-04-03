import 'package:device_preview/device_preview.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:kemetvision/core/routes/app_router.dart';
import 'package:kemetvision/core/services/service_locator.dart';
import 'package:kemetvision/core/utils/bloc_observer.dart';

// Missing from cherry pick:
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
// import 'package:kemetvision/firebase_options.dart';
// import 'package:kemetvision/core/theme/theme_constant.dart';
// import 'package:kemetvision/core/theme/theme_manager.dart';
// import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Missing Firebase files
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  // FlutterError.onError = (errorDetails) {
  //   FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  // };
  // PlatformDispatcher.instance.onError = (error, stack) {
  //   FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  //   return true;
  // };

  Bloc.observer = AppBlocObserver();
  
  // Hive initialization from main_Common.dart
  await Hive.initFlutter();

  setupServiceLocator(); 
  
  final prefs = await SharedPreferences.getInstance();
  final bool isFirstTime = prefs.getBool('isFirstTime') ?? true;
  final bool isFirstWelcome = prefs.getBool('isFirstWelcome') ?? true;

  // Missing ThemeManager files
  // final themeManager = ThemeManager();
  // await themeManager.loadTheme();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ),
  );
  
  runApp(MyApp(
    isFirstTime: isFirstTime,
    isFirstWelcome: isFirstWelcome,
  ));
}

class MyApp extends StatelessWidget {
  final bool isFirstTime;
  final bool isFirstWelcome;

  const MyApp({
    super.key,
    required this.isFirstTime,
    required this.isFirstWelcome,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      builder: DevicePreview.appBuilder,
      theme: ThemeData(
        textTheme: GoogleFonts.robotoTextTheme(),
        scaffoldBackgroundColor: const Color.fromARGB(255, 249, 237, 237),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF9B8C4F)),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router(isFirstTime, isFirstWelcome),
     );
  }
}
