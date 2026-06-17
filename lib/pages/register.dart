import 'package:everything_for_sale_app/pages/login.dart';
import 'package:everything_for_sale_app/shared/colors.dart';
import 'package:everything_for_sale_app/shared/custom_textfield.dart';
import 'package:flutter/material.dart';


class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color.fromARGB(255, 39, 63, 106),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 40),

                MyTextField(
                  textInputTypeeee: TextInputType.text,
                  isPassword: false,
                  hinttexttt: "Enter Username : ",
                ),
                SizedBox(height: 30),
                MyTextField(
                  textInputTypeeee: TextInputType.emailAddress,
                  isPassword: false,
                  hinttexttt: "Enter Your Email : ",
                ),
                SizedBox(height: 30),
                MyTextField(
                  textInputTypeeee: TextInputType.text,
                  isPassword: true,
                  hinttexttt: "Enter Your Password : ",
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {},
                  style: ButtonStyle(
                    // ignore: deprecated_member_use
                    backgroundColor: MaterialStateProperty.all(Buttongreen),
                    // ignore: deprecated_member_use
                    padding: MaterialStateProperty.all(EdgeInsets.all(12)),
                    // ignore: deprecated_member_use
                    shape: MaterialStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  child: Text(
                    "Register",
                    style: TextStyle(color: Colors.white, fontSize: 19),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(fontSize: 18),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => const Login(),
                        ),
                      );
                      },

                      child: Text(
                        'Sign in',
                        style: TextStyle(fontSize: 20, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
