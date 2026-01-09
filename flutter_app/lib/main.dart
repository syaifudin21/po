import 'package:flutter/material.dart';
import 'package:product_flow/navigation/app_router.dart';

void main() {
  runApp(const ProductFlowApp());
}

class ProductFlowApp extends StatelessWidget {
  const ProductFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Flow',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: AppRouter.loginScreen,
    );
  }
}