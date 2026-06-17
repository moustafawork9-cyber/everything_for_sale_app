// ignore: unused_import
import 'package:everything_for_sale_app/pages/home.dart';
import 'package:everything_for_sale_app/shared/appbar.dart';
import 'package:flutter/material.dart';
import '../model/CarModel.dart';
// ignore: unused_import
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

// ignore: must_be_immutable
class Details extends StatefulWidget {
  Item product;
  Details({super.key, required this.product});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  // const Details({super.key});
  bool isshowmore = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 39, 63, 106),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 25, 45, 111),
        title: Text("Details Screen", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),

        actions: [
          ProductsAndPrice(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(widget.product.imagePath),
            SizedBox(height: 20),
            Text(
              widget.product.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 238, 249, 138),
                fontSize: 24,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "\$ ${widget.product.price}",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 238, 249, 138),
                fontSize: 20,
              ),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  padding: EdgeInsets.all(3),
                  // ignore: sort_child_properties_last
                  child: Text(
                    "New",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 26, 99, 152),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(width: 10),
                Row(
                  children: [
                    // وجت النجوم الديناميكية من الحزمة الجديدة
                    RatingBarIndicator(
                      rating: widget.product.rating,
                      itemBuilder: (context, index) => const Icon(
                        Icons.star,
                        color: Color.fromARGB(255, 241, 229, 88),
                      ),
                      itemCount: 5,
                      itemSize: 20.0,
                      direction: Axis.horizontal,
                    ),

                    // مسافة بين النجوم وأيقونة الموقع
                    const SizedBox(width: 70),

                    // أيقونة الموقع والنص بجانبها ديناميكياً
                    Row(
                      children: [
                        const Icon(
                          Icons.edit_location,
                          size: 28,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          widget
                              .product
                              .location, // جلب الموقع تلقائياً من الموديل لكل سيارة
                          style: const TextStyle(
                            color: Color.fromARGB(255, 238, 249, 138),
                            fontWeight: FontWeight.bold,
                            fontSize: 19,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: Text(
                "Details:",
                style: TextStyle(
                  color: Color.fromARGB(255, 238, 249, 138),
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
                textAlign: TextAlign.start,
              ),
            ),
            SizedBox(height: 3),
            Text(
              widget.product.details,
              textDirection: TextDirection.rtl,
              style: TextStyle(color: Colors.white, fontSize: 20),
              textAlign: TextAlign.start,
              maxLines: isshowmore ? 3 : null,
              overflow: TextOverflow.fade,
            ),
            SizedBox(height: 0),

            TextButton(
              onPressed: () {
                setState(() {
                  isshowmore = !isshowmore;
                });
              },
              child: Text(
                isshowmore ? "show more" : "show less",
                style: TextStyle(
                  color: Color.fromARGB(255, 238, 249, 138),
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
