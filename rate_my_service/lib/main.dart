import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rate_my_service/app_theme.dart';
import 'package:rate_my_service/router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const RateMyServiceApp());
}

class RateMyServiceApp extends StatelessWidget {
  const RateMyServiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Rate My Service',
      theme: AppTheme.theme,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
