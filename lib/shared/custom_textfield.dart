import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  TextInputType  textInputTypeeee;
  bool isPassword;
  String hinttexttt;

  MyTextField ({Key? key,
    required this.textInputTypeeee,
    required this.isPassword,
    required this.hinttexttt,
  }) : super(key: key);





  

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: textInputTypeeee,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hinttexttt,
        // To delete borders
        enabledBorder: OutlineInputBorder(
          borderSide: Divider.createBorderSide(context),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        // fillColor: Colors.red,
        filled: true,
        contentPadding: const EdgeInsets.all(8),
      ),
    );
  }
}
