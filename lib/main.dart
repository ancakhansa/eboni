import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/products_model.dart';
import 'package:flutter_application_1/utils/consts.dart';
import 'package:flutter_application_1/views/auth/login_screen.dart';
import 'package:flutter_application_1/views/auth/register_screen.dart';
import 'package:flutter_application_1/views/detail/detail_screen.dart';
import 'package:flutter_application_1/views/home/catalogue_screen.dart';
import 'package:flutter_application_1/views/onboarding/onboarding_screen.dart';

void main() {
  runApp(OwalaApp());
}

class OwalaApp extends StatefulWidget {
  const OwalaApp({super.key});

  @override
  State<OwalaApp> createState() => _OwalaAppState();
}

class _OwalaAppState extends State<OwalaApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Eboni App",
      theme: ThemeData(
        fontFamily: 'Plus Jakarta Sans',
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: TextTheme(
          bodyMedium: TextStyle(color: textColor1),
          bodySmall: TextStyle(color: textColor1)
        ), // mengatur kepadatan di setiap platform
        scaffoldBackgroundColor: Color(0xFFEEEFE9)
      ),
      // initialRoute: untuk mendefinisikan kelas apa yang akan tampil pertama kali saat aplikasi dijalankan
      initialRoute: '/onboarding',
      routes: {
        '/onboarding': (context) => OnboardingScreen(),
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/catalogue': (context) => CatalogueScreen(),
        '/detail': (context) => DetailScreen(
          // ModalRoute adalah kelas yang wajib dipanggil ketika akan melakukan navigasi dengan membawa data
          product: ModalRoute.of(context)!.settings.arguments as ProductsModel,
          
        )
      },
      
    );
  }
}