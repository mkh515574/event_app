import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/entities/request/login_request.dart';
import '../../../domain/use_cases/login_use_case.dart';
import '../../../domain/use_cases/login_with_google_use_case.dart';
import 'login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginUseCase loginUseCase;
  LoginWithGoogleUseCase loginWithGoogleUseCase;
  LoginCubit({required this.loginUseCase, required this.loginWithGoogleUseCase}) : super(LoginInitial());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  bool isPasswordVisible = true;

  static LoginCubit get(context) => BlocProvider.of(context);

  togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(PasswordVisible());
  }

  login() async {
    emit(LoginLoading());

    final loginRequest = LoginRequest(
      email: emailController.text,
      password: passwordController.text,
    );

    final response = await loginUseCase.invoke(loginRequest);

    if (response.success) {
      emit(LoginSuccess(response.uid!));
    } else {
      emit(LoginFailure(response.errorMessage!));
    }
  }


  loginWithGoogle() async {
    emit(LoginLoading());
    final response = await loginWithGoogleUseCase.invoke();
    if (response.success) {
      emit(LoginWithGoogleSuccess(response.uid!));
    } else {
      emit(LoginWithGoogleFailure(response.errorMessage!));
    }

  }
}
