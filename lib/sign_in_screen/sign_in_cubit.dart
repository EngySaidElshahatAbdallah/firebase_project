import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_project/sign_in_screen/sign_in_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(SignInInitial());

  final fireAuth = FirebaseAuth.instance;

  TextEditingController emailControl = TextEditingController();
  TextEditingController passwordControl = TextEditingController();

  Future<void> signin()async{
    emit(SignInLoading());
    try {

      await fireAuth.signInWithEmailAndPassword(
        email: emailControl.text ,
        password: passwordControl.text,
      );

      emit(SignInSuccess());
    }
    ///////////////////////////////////////////////////////////////////

    on FirebaseAuthException catch (e) {
      emit(SignInFailure(e.toString()));
    } catch (e) {
      emit(SignInFailure(e.toString()));
    }
  }
}

