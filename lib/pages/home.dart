import 'package:everything_for_sale_app/pages/checkout.dart';
import 'package:everything_for_sale_app/pages/details_screen.dart';
import 'package:everything_for_sale_app/pages/splash_screen.dart';
import 'package:everything_for_sale_app/provider/cart.dart';
import 'package:everything_for_sale_app/shared/appbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/CarModel.dart';

// ignore: must_be_immutable
class Home extends StatelessWidget {
  Home({super.key});

  List<Item> items = [
    Item(
      name: "Jaguar XF",
      price: "\$28000",
      imagePath: "assets/img/Car 1.png",
      location: "Mustafa Mootors",
      rating: 5.0,
      details:
          "النوع والموديل: السيارة هي جاغوار XFوهي سيدان فاخرة متوسطة الحجم تجمع بين الرياضية والأناقة.\n"
          "التصميم الخارجي: تتميز بلون أسود ملكي جذاب مع شبكة أمامية مغزلية يتوسطها شعار جاغوار الشهير.\n"
          "اللمسات الرياضية: تأتي بمصابيح أمامية حادة وانسيابية، مع جنوط رياضية من الكروم اللامع متعددة الأذرع.\n"
          "الهيكل والأداء: تصميم الهيكل ديناميكي ومقاوم للهواء، مما يمنحها ثباتاً ممتازاً ومظهراً هجومياً على الطريق.\n"
          "الطابع العام: تعكس السيارة مزيجاً من الفخامة البريطانية الكلاسيكية والأداء الرياضي العصري.\n",
    ),
    Item(
      name: "Marcedes Benz",
      price: "\$77000",
      imagePath: "assets/img/Car 2.png",
      location: "Mustafa Mootors",
      rating: 5.0,
      details:
          "النوع والموديل: السيارة هي مرسيدس-بنز C-Class، وهي سيدان فاخرة مدمجة تجمع بين الأناقة الكلاسيكية والأداء الديناميكي المتطور.\n"
          "التصميم الخارجي: تتميز بلون فضي معدني ساحر ولامع مع شبكة أمامية رياضية مرصعة بالنجوم يتوسطها شعار مرسيدس النجمة الثلاثية الشهير بحجم بارز.\n"
          "اللمسات الرياضية: تأتي بمصابيح أمامية LED حادة وانسيابية، مدمجة مع فتحات تهوية أمامية عريضة باللون الأسود، وجنوط رياضية AMG خماسية الأذرع بتصميم هندسي مميز.\n"
          "الهيكل والأداء: تصميم الهيكل انسيابي وراقي بخطوط جانبية ناعمة ومنحوتة بدقة، مما يمنحها ثباتاً فائقاً على السرعات العالية ومظهراً هجومياً أنيقاً.\n"
          "الطابع العام: تعكس السيارة مزيجاً من الفخامة الألمانية العريقة، والتقنيات المتطورة، والروح الشبابية الرياضية التي تجعلها رمزاً للتميز.\n",
    ),
    Item(
      name: "Subaro",
      price: "\$25000",
      imagePath: "assets/img/Car 3.png",
      location: "Mustafa Mootors",
      rating: 4.9,
      details:
          "النوع والموديل: السيارة هي سوبارو أوتباك (Subaru Outback)، وهي مركبة كروس أوفر واجن مرتفعة تمزج بين رحابة السيارات العائلية وقدرات سيارات الدفع الرباعي.\n"
          "التصميم الخارجي: تتميز بلون أزرق ميتاليك جذاب مع شبكة أمامية سوداء سداسية يحيط بها إطار كرومي لامع يتوسطه شعار سوبارو الشهير، مضافاً إليها حواف بلاستيكية سوداء متينة للحماية.\n"
          "اللمسات الرياضية: تأتي بمصابيح أمامية حادة وانسيابية، مع حوامل سقف (Roof Rails) سوداء ضخمة وعملية، وجنوط ألمنيوم رياضية ثنائية اللون ذات أذرع مائلة.\n"
          "الهيكل والأداء: تصميم الهيكل مرتفع عن الأرض ومجهز للصدمات والمغامرات، مما يمنحها ثباتاً ممتازاً وقدرة عالية على المناورة في الطرق الوعرة والظروف الجوية المختلفة.\n"
          "الطابع العام: تعكس السيارة مزيجاً من الاعتمادية اليابانية الفائقة، والروح المغامرة، والعملية التي تناسب الرحلات الطويلة والعائلات.\n",
    ),
    Item(
      name: "Kia",
      price: "\$39000",
      imagePath: "assets/img/Car 4.png",
      location: "Mustafa Mootors",
      rating: 4.4,
      details:
          "النوع والموديل: السيارة هي كيا تيلورايد (Kia Telluride)، وهي مركبة SUV عائلية كبيرة الحجم فاخرة تجمع بين القوة والرحابة والعملية.\n"
          "التصميم الخارجي: تتميز بلون رمادي معدني أنيق مع شبكة أمامية عريضة بهوية  الأيقونية محاطة بالإطار الكرومي ويتوسطها شعار كيا الكلاسيكي، مع كتابة اسم TELLURIDE بوضوح على غطاء المحرك.\n"
          "اللمسات الرياضية: تأتي بمصابيح أمامية LED عمودية مميزة ذات تصميم صندوقي جريء، مع جنوط رياضية عريضة من الألمنيوم ثنائية اللون متعددة الأذرع.\n"
          "الهيكل والأداء: تصميم الهيكل صلب وضخم بخطوط مستقيمة وقوية، مما يمنحها ثباتاً ممتازاً ومظهراً مهيباً وهجومياً يوحي بالقدرة على الطرق الوعرة.\n"
          "الطابع العام: تعكس السيارة مزيجاً من الفخامة العصرية، والرحابة العائلية الفائقة، والحضور القوي الذي يجعلها من الأفضل في فئتها.\n",
    ),
    Item(
      name: "Honda",
      price: "\$32350",
      imagePath: "assets/img/Car 5.png",
      location: "Mustafa Motors",
      rating: 4.7,
      details:
          "النوع والموديل: السيارة هي هونداي CR-V، وهي مركبة SUV مدمجة هجينة من الجيل الأحدث بملامح عصرية وأنيقة.\n"
          "التصميم الخارجي: تتميز بلون أبيض ناصع ولامع مع شبكة أمامية شبكية باللون الأسود يتوسطها شعار Honda باللون الأزرق لنسخة الهايبرد.\n"
          "اللمسات الرياضية: تأتي بمصابيح أمامية LED رفيعة ومدمجة تعطي واجهة عصرية، مع جنوط ألومنيوم أنيقة متعددة الأذرع وتفاصيل خارجية سوداء.\n"
          "الهيكل والأداء: تصميم الهيكل انسيابي وعملي بخطوط جانبية متوازنة توفر كفاءة أفضل وديناميكية محسنة ومساحة واسعة للركاب.\n"
          "الطابع العام: تعكس السيارة مزيجاً من الموثوقية اليابانية والكفاءة في استهلاك الوقود، مما يجعلها خياراً عائلياً ذكياً ومميزاً.\n",
    ),
    Item(
      name: "Hondai",
      price: "\$18370",
      imagePath: "assets/img/Car 6.png",
      location: "Mustafa Mootors",
      rating: 4.5,
      details:
          "النوع والموديل: السيارة هي هيونداي سوناتا، وهي سيدان متوسطة الحجم بتصميم كوبيه رباعي الأبواب يجمع بين الجرأة والعملية.\n"
          "التصميم الخارجي: تتميز بلون رمادي معدني (فضي غامق) أنيق مع شبكة أمامية عريضة بلمسات كرومية يحيط بها شعار هيونداي.\n"
          "اللمسات الرياضية: تأتي بمصابيح أمامية LED مميزة بتقنية 'المصابيح المخفية' التي تتصل بشريط كرومي على طول غطاء المحرك، مع جنوط ألمنيوم ثنائية اللون بتصميم هندسي معقد.\n"
          "الهيكل والأداء: تصميم الهيكل انسيابي للغاية بخطوط جانبية حادة وبارزة، مما يعزز كفاءتها في استهلاك الوقود ومظهرها الرياضي المنخفض على الطريق.\n"
          "الطابع العام: تعكس السيارة مزيجاً من التصميم المستقبلي الجريء واللمسة التقنية المتطورة، مما يجعلها بارزة ومتميزة في فئتها.\n",
    ),
    Item(
      name: "Mazda",
      price: "\$30,000",
      imagePath: "assets/img/Car 7.png",
      location: "Mustafa Mootors",
      rating: 4.8,
      details:
          "النوع والموديل: السيارة هي مازدا CX-5 وهي كروس أوفر SUV مدمجة وفاخرة تجمع بين العملية اليومية والأناقة العصرية.\n"
          "التصميم الخارجي: تتميز بلون أحمر كريستالي جذاب (Soul Red) مع شبكة أمامية مغزلية سوداء عريضة يحيط بها إطار كروم لامع يتوسطه شعار مازدا الشهير.\n"
          "اللمسات الرياضية: تأتي بمصابيح أمامية LED حادة وانسيابية مسحوبة إلى الجانبين، مع جنوط رياضية مكحلة من الألومنيوم متعددة الأذرع.\n"
          "الهيكل والأداء: تصميم الهيكل يعتمد على لغة  الديناميكية التي تعكس الحركة حتى في وضع السكون، مما يمنحها ثباتاً ممتازاً وحضوراً قوياً على الطريق.\n"
          "الطابع العام: تعكس السيارة مزيجاً من الفخامة اليابانية العصرية، والتصميم الرياضي الجريء، والملائمة العائلية المريحة.\n",
    ),
    Item(
      name: "Toyota",
      price: "\$24,000",
      imagePath: "assets/img/Car 8.png",
      location: "Mustafa Mootors",
      rating: 4.3,
      details:
          "النوع والموديل: السيارة هي تويوتا كامري (Toyota Camry)، وهي سيدان متوسطة الحجم شهيرة تجمع بين الاعتمادية العالية والمظهر الرياضي المتجدد.\n"
          "التصميم الخارجي: تتميز بلون أبيض ناصع جذاب مع واجهة أمامية جريئة تحتوي على شبكة سفلية ضخمة باللون الأسود يتوسطها شعار تويوتا اللامع.\n"
          "اللمسات الرياضية: تأتي بمصابيح أمامية حادة ومسحوبة مدمجة مع المصد الأمامي، مع جنوط رياضية مكحلة من الألمنيوم متعددة الأذرع بتصميم مغزلي أنيق.\n"
          "الهيكل والأداء: تصميم الهيكل انسيابي وديناميكي بخطوط جانبية بارزة تمنحها ثباتاً ممتازاً وحضوراً هجومياً متزناً على الطريق.\n"
          "الطابع العام: تعكس السيارة مزيجاً من الموثوقية اليابانية الأسطورية، والعملية اليومية، مع لمسة رياضية عصرية تلبي تطلعات الشباب والعائلات.\n",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final carttt = Provider.of<Cart>(context);
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 39, 63, 106),
      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 3 / 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 33,
          ),
          itemCount: 8,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => Details(product: items[index]),
                  ),
                );
              },
              child: GridTile(
                // ignore: sort_child_properties_last
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      bottom: 40,
                      left: 15,
                      right: 15,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          items[index].imagePath,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
                footer: GridTileBar(
                  trailing: 
                  // ignore: deprecated_member_use
                  
                       IconButton(
                        color: Color.fromARGB(255, 238, 249, 138),
                        onPressed: () {
                          carttt.add(items[index]);
                        },
                        icon: Icon(Icons.add)
                      ),
                  

                  leading: Text(
                    items[index].price,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 238, 249, 138),
                    ),
                  ),

                  title: Text(
                    items[index].name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 238, 249, 138),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      drawer: Drawer(
        backgroundColor: Color.fromARGB(255, 39, 63, 106),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/img/Manegar.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  accountName: Text(
                    "Moustafa Abd Ellatif",
                    style: TextStyle(color: Color.fromARGB(255, 5, 135, 164)),
                  ),
                  accountEmail: Text(
                    "moustafawork@yahoo.com",
                    style: TextStyle(color: Color.fromARGB(255, 5, 135, 164)),
                  ),
                  currentAccountPictureSize: Size.square(99),
                  currentAccountPicture: CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage(
                      "assets/img/ChatGPT Image May 23, 2026, 03_48_56 PM.png",
                    ),
                  ),
                ),

                ListTile(
                  title: Text("Home", style: TextStyle(color: Colors.white)),
                  leading: Icon(Icons.home, color: Colors.white),
                  onTap: () {
                        Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => Home(),
                  ),
                );
                  },
                ),

                ListTile(
                  title: Text(
                    "My products",
                    style: TextStyle(color: Colors.white),
                  ),
                  leading: Icon(Icons.add_shopping_cart, color: Colors.white),
                  onTap: () {
                        Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => Checkout(),
                  ),
                );
                  },
                ),

                ListTile(
                  title: Text("About", style: TextStyle(color: Colors.white)),
                  leading: Icon(Icons.help_center, color: Colors.white),
                  onTap: () {
                        Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) => SplashScreen(),
                  ),
                );
                  },
                ),

                ListTile(
                  title: Text("Logout", style: TextStyle(color: Colors.white)),
                  leading: Icon(Icons.exit_to_app, color: Colors.white),
                  onTap: () {},
                ),
              ],
            ),

            Container(
              margin: EdgeInsets.only(bottom: 40),
              child: Text(
                "Developed by Moustafa Abd Ellatif © 2026",
                style: TextStyle(fontSize: 15, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 25, 45, 111),
        title: Text("Home", style: TextStyle(color: Colors.white)),

        iconTheme: const IconThemeData(color: Colors.white),

        actions: [
          ProductsAndPrice(),
        ],
      ),
    );
  }
}
