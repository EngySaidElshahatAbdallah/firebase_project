import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());

  final fireAuth = FirebaseAuth.instance;

  TextEditingController emailControl = TextEditingController();
  TextEditingController passwordControl = TextEditingController();

  Future<void> register() async {
    emit(RegisterLoading());
    try {
      await fireAuth.createUserWithEmailAndPassword(
        email: emailControl.text,
        password: passwordControl.text,
      );

      emit(RegisterSuccess());
    }
    ///////////////////////////////////////////////////////////////////

    on FirebaseAuthException catch (e) {
      emit(RegisterFailure(e.toString()));
    } catch (e) {
      emit(RegisterFailure(e.toString()));
    }
  }
}

