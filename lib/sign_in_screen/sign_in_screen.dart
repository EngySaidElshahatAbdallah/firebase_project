import 'package:firebase_project/sign_in_screen/sign_in_cubit.dart';
import 'package:firebase_project/sign_in_screen/sign_in_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../home/home_screen.dart';
import '../sign_up_screen/sign_up_screen.dart';

class SigninScreen extends StatelessWidget {
  const SigninScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInCubit(),

      child: Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          backgroundColor: Colors.white,

          title: Text(
            'Sign In ',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color: Color(0xffFF5E00),
            ),
          ),

          centerTitle: true,

          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },

            icon: Icon(
              Icons.arrow_back_ios_new_outlined,
              color: Color(0xffFF5E00),
            ),
          ),
        ),

        body: BlocConsumer<SignInCubit, SignInState>(
          listener: (context, state) {

            if (state is SignInSuccess) {

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  backgroundColor: Colors.green,
                  content: Text(
                    'sign in success ',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              );

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => HomeScreen(),
                ),
              );
            }

            if (state is SignInFailure) {

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: Colors.red,
                  content: Text(
                    state.errMsg,
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            }
          },

          builder: (context, state) {

            final cubit = context.read<SignInCubit>();

            if (state is SignInLoading) {
              return Center(
                child: CircularProgressIndicator(),
              );
            }

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(12.0),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,

                  children: [

                    Image.asset(
                      'assets/images/signin_bg.png',
                      height: 275,
                    ),

                    SizedBox(height: 20),

                    Text(
                      'Enter your Email and\n password to access your account',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff6D3805),
                      ),
                    ),

                    SizedBox(height: 20),

                    TextFormField(
                      controller: cubit.emailControl,

                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xffF3F3F3),
                          ),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xffFF5E00),
                          ),
                        ),

                        filled: true,
                        fillColor: Color(0xffF3F3F3),
                        hintText: 'Email',
                      ),
                    ),

                    SizedBox(height: 20),

                    TextFormField(
                      controller: cubit.passwordControl,

                      decoration: InputDecoration(
                        fillColor: Color(0xffF3F3F3),
                        filled: true,

                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xffFF5E00),
                          ),
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xffF3F3F3),
                          ),
                        ),

                        hintText: 'Password',
                      ),
                    ),

                    SizedBox(height: 20),

                    Text(
                      'Forget Password ',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xffFF5E00),
                      ),
                      textAlign: TextAlign.end,
                    ),

                    SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: () {
                        cubit.signin();
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xffFF5E00),
                        fixedSize: Size.fromHeight(50),
                      ),

                      child: Text(
                        'Sign In',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        Text(
                          'Don Have Account ?',
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 16,
                            color: Color(0xff7F4E1D),
                          ),
                        ),

                        SizedBox(width: 5),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignupScreen(),
                              ),
                            );
                          },

                          child: Text(
                            'Sign Up',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Color(0xffFF5E00),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}