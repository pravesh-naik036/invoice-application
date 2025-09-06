import 'package:flutter/material.dart';
import 'package:fluuter_plant_shop/pages/CatalogPage/product_page.dart';
import 'package:fluuter_plant_shop/pages/Homepage/home_page.dart';
import 'package:fluuter_plant_shop/pages/LoginPage/login_page.dart';
import 'package:fluuter_plant_shop/pages/Registerpage/register_page.dart';
import 'package:fluuter_plant_shop/pages/UserPage/user_page.dart';
import 'package:go_router/go_router.dart';

void main(){
  runApp(PlantShoppingApp());
}

class PlantShoppingApp extends StatelessWidget{
  PlantShoppingApp({super.key});

  final _router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => RegisterPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => LoginPage(),
      ),
      GoRoute(
        path: '/user',
        builder: (context, state) {
          final user = state.extra as Map<String, dynamic>;
          return UserPage(user: user);
        },
      ),
      GoRoute(
        path: '/product',
        builder: (context, state) => ProductPage(),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      title: 'Plant Shopping App',
      theme: ThemeData(primarySwatch: Colors.green),
    );
  }
}