import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/entities/request/register_request.dart';
import '../../../domain/use_cases/register_use_case.dart';
import 'register_states.dart';

@injectable
class RegisterViewModel extends Cubit<RegisterState> {
  RegisterUseCase registerUseCase;
  RegisterViewModel({required this.registerUseCase}) : super(RegisterInitial());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController(text: "m324564@gmail.com");

  final TextEditingController passwordController = TextEditingController(text: "Khames@012");
  final TextEditingController confirmPasswordController =
  TextEditingController( text: "Khames@012");
  final TextEditingController nameController = TextEditingController(text: "khames");

  bool isPasswordVisible = true;


  static RegisterViewModel get(context) => BlocProvider.of(context);

  togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    emit(PasswordVisible());
  }

  register() async {
    emit(RegisterLoading());

    final registerRequest = RegisterRequest(
      email: emailController.text,
      password: passwordController.text,
      name: nameController.text,
      rePassword: confirmPasswordController.text,
    );

    final response = await registerUseCase.invoke(registerRequest);

    if (response.success) {
      emit(RegisterSuccess(response.uid!));
    } else {
      emit(RegisterFailure(response.errorMessage!));
    }
  }
}
