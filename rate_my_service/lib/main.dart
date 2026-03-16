import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:rate_my_service/app_theme.dart';
import 'package:rate_my_service/firebase_options.dart';
import 'package:rate_my_service/router.dart';
import 'package:rate_my_service/services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  bool firebaseReady = false;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseReady = true;
  } catch (_) {
    // Firebase not configured yet — app will show setup reminder
  }

  runApp(RateMyServiceApp(firebaseReady: firebaseReady));
}

class RateMyServiceApp extends StatelessWidget {
  final bool firebaseReady;
  const RateMyServiceApp({super.key, required this.firebaseReady});

  @override
  Widget build(BuildContext context) {
    if (!firebaseReady) {
      return MaterialApp(
        title: 'Rate My Service',
        theme: AppTheme.theme,
        debugShowCheckedModeBanner: false,
        home: const _FirebaseSetupScreen(),
      );
    }

    return ChangeNotifierProvider(
      create: (_) => AuthService(),
      child: MaterialApp.router(
        title: 'Rate My Service',
        theme: AppTheme.theme,
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

class _FirebaseSetupScreen extends StatelessWidget {
  const _FirebaseSetupScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1C1C1E), Color(0xFF8B2200), Color(0xFFE84F28)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.4, 1.0],
          ),
        ),
        child: const Center(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star_rounded, color: Colors.white, size: 64),
                SizedBox(height: 24),
                Text(
                  'Firebase Setup Required',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16),
                Text(
                  'Open lib/firebase_options.dart and replace the placeholder values with your Firebase project config.',
                  style: TextStyle(color: Colors.white70, fontSize: 15, height: 1.6),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 12),
                Text(
                  'Firebase Console → Project Settings → Your Apps → Web App → Config',
                  style: TextStyle(color: Colors.white54, fontSize: 13, height: 1.5),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
