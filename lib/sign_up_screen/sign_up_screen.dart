import 'package:firebase_project/sign_up_screen/register_cubit.dart';
import 'package:firebase_project/sign_up_screen/register_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../sign_in_screen/sign_in_screen.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),

      child: Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          backgroundColor: Colors.white,

          title: Text(
            'Sign Up',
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

        body: BlocConsumer<RegisterCubit, RegisterState>(
          listener: (context, state) {

            if (state is RegisterSuccess) {

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  backgroundColor: Colors.green,
                  content: Text(
                    'Success created acount',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              );

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => SigninScreen(),
                ),
              );
            }

            if (state is RegisterFailure) {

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

            final cubit = context.read<RegisterCubit>();

            if (state is RegisterLoading) {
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
                      'assets/images/signup_bg.png',
                      height: 280,
                    ),

                    Text(
                      'Please enter your information to\ncreate an account.',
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
                        filled: true,
                        fillColor: Color(0xffF3F3F3),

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

                        hintText: 'Email',
                      ),
                    ),

                    SizedBox(height: 20),

                    TextFormField(
                      controller: cubit.passwordControl,

                      obscureText: true,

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
                        hintText: 'Password',
                      ),
                    ),

                    SizedBox(height: 100),

                    ElevatedButton(
                      onPressed: () {
                        cubit.register();
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xffFF5E00),
                        fixedSize: Size.fromHeight(50),
                      ),

                      child: Text(
                        'Sign Up',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        Text(
                          'Already Have Account ?',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Color(0xff7F4E1D),
                          ),
                        ),

                        SizedBox(width: 5),

                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SigninScreen(),
                              ),
                            );
                          },

                          child: Text(
                            'Sign In',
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