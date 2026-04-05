import 'package:flutter/material.dart';
import 'package:lanz_cash/assets/AppColors.dart';
import 'package:lanz_cash/components/button_main.dart';
import 'package:lanz_cash/components/square_tile.dart';
import 'package:lanz_cash/pages/home_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final phoneController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            //ensure easier scroll on smaller spaces
            child: Column(
              children: [
                const SizedBox(height: 50),
                //logo which is optional
                const Icon(Icons.lock, size: 50, color: AppColors.primary),
                const SizedBox(height: 50),
                //some welcom text
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center, // 👈
                  children: [
                    Text(
                      'Welcome to',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      ' Lanz Cash',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 50),
                //phone
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: TextField(
                    keyboardType: TextInputType.number,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ), // 👈 set font size here
                    obscureText: false,

                    decoration: InputDecoration(
                      hintText: 'Enter phone...', // 👈 hint text
                      hintStyle: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.secondary),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 30),
                //password
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: TextField(
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ), // 👈 set font size here
                    obscureText: true,

                    decoration: InputDecoration(
                      hintText: 'Enter password...', // 👈 hint text
                      hintStyle: TextStyle(
                        fontSize: 18,
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white10),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.secondary),
                      ),
                    ),
                  ),
                ),
                //forgot passwword
                SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black45,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                //sign in button
                SizedBox(height: 25),
                ButtonMain(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  ),
                ),

                SizedBox(height: 40),

                //divider for google login
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(thickness: .5, color: AppColors.neutral),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text(
                          'or continue with',
                          style: TextStyle(color: AppColors.neutral),
                        ),
                      ),
                      Expanded(
                        child: Divider(thickness: .5, color: AppColors.neutral),
                      ),
                    ],
                  ),
                ),

                //sign in with google account
                SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //google button,
                    SquareTile(imagePath: 'lib/images/google.png'),
                  ],
                ),

                // create account
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Not a member ? ",
                      style: TextStyle(
                        color: AppColors.neutral,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "Register now",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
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
