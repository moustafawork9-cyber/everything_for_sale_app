import 'package:flutter/material.dart';
import 'home.dart'; // تأكد أن ملف home.dart موجود في نفس مجلد pages

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // متغيرات التحكم في الأنميشن (الحالة الابتدائية)
  double _carPosition = -350.0; // السيارة تبدأ خارج الشاشة تماماً من اليسار
  double _carRotation = -0.15;   // زاوية ميلان السيارة لتأثير الانطلاق السريع
  double _textOpacity = 0.0;     // النصوص تبدأ مخفية تماماً

  @override
  void initState() {
    super.initState();

    // 1. تشغيل الأنميشن فوراً بعد فتح الشاشة بـ 200 مللي ثانية
    Future.delayed(const Duration(milliseconds: 200), () {
      if (!mounted) return; // سطر أمان لضمان أن الصفحة ما زالت مفتوحة
      setState(() {
        _carPosition = 70.0;     // تغيير قيمة الموقع لتتحرك السيارة للمنتصف
        _carRotation = 0.0;       // إعادة السيارة للوضع الأفقي (تأثير الفرملة)
        _textOpacity = 1.0;      // إظهار النصوص بنعومة
      });
    });

    // 2. الانتقال التلقائي لصفحة الـ Home بعد 6 ثوانٍ كاملة
    Future.delayed(const Duration(seconds: 6), () {
      if (!mounted) return; // سطر أمان لمنع الانهيار أثناء التنقل
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Home()), // الانتقال لصفحتك بدون const
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // جلب عرض شاشة الهاتف الحقيقية لحساب موقع السيارة بدقة في المنتصف
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      // لون الخلفية الفاخر للتطبيق
      backgroundColor: Color.fromARGB(255, 25, 45, 111),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            
            // أولاً: شعار ونصوص التطبيق (موقع ثابت ومضمن في النصف العلوي)
            Positioned(
              top: 220, 
              left: 0,
              right: 0,
              child: AnimatedOpacity(
                duration: const Duration(seconds: 2),
                opacity: _textOpacity, 
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.electric_car, size: 85, color: Colors.amber),
                    const SizedBox(height: 20),
                    const Text(
                      "EVERYTHING FOR SALE",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Your Dream Car is One Click Away",
                      style: TextStyle(color: Colors.grey[400], fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),

            // ثانياً: السيارة المتحركة بتأثير التفحيط والفرملة في الأسفل
            AnimatedPositioned(
              duration: const Duration(milliseconds: 1500), // مدة الحركة ثانية ونصف
              curve: Curves.easeOutBack, // منحنى الفرملة والارتداد الاحترافي المعتمد
              bottom: 120,
              // رياضيات ضبط السيارة في منتصف شاشة أي هاتف إجبارياً
              left: _carPosition == -350.0 ? -350.0 : (screenWidth / 2) - 110,
              child: AnimatedRotation(
                duration: const Duration(milliseconds: 1500),
                turns: _carRotation, 
                curve: Curves.easeOut,
                child: Image.asset(
                  'assets/img/car_welcome .png', // مسار صورتك داخل مجلد img
                  width: 220, // حجم متناسق مع شاشات الهواتف
                  fit: BoxFit.contain,
                ),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}