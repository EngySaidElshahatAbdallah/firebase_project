import 'package:flutter/material.dart';

import '../sign_in_screen/sign_in_screen.dart';
import '../sign_up_screen/sign_up_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [

            SizedBox(height: 50),

            Image.asset(
              'assets/images/welcome_bg.png',
              height: 360,
            ),

            SizedBox(height: 20),

            Text(
              "Welcome to our app",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: Color(0xff7F4E1D),
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            Text(
              'Shop online and get groceries\ndelivered from stores to your home\nin as fast as 1 hour.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Color(0xff7F4E1D),
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SignupScreen(),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffFF5E00),
                fixedSize: Size.fromHeight(50),
              ),

              child: Text(
                'Sign Up',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SigninScreen(),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                fixedSize: Size.fromHeight(50),
                backgroundColor: Colors.white,

                side: BorderSide(
                  color: Color(0xffFF5E00),
                ),
              ),

              child: Text(
                'Sign In',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: Color(0xffFF5E00),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}