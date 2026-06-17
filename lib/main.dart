
import 'package:everything_for_sale_app/model/CarModel.dart';
import 'package:everything_for_sale_app/pages/checkout.dart';
import 'package:everything_for_sale_app/pages/details_screen.dart';
import 'package:everything_for_sale_app/pages/home.dart';
import 'package:everything_for_sale_app/pages/login.dart';
import 'package:everything_for_sale_app/pages/register.dart';
import 'package:everything_for_sale_app/pages/splash_screen.dart';
import 'package:everything_for_sale_app/provider/cart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


  void main() {
  // 1. السطر ده بيضمن إن كل روابط المحرك (Engine bindings) جاهزة قبل ما نكلم نظام التشغيل


  // 3. السطر الافتراضي بتاعك اللي بيفتح التطبيق

  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
 
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (context) {return Cart();},
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(useMaterial3: true),
        home:  SplashScreen(),
      ),
    );
  }
}