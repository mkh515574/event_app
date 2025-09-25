
import 'package:event_app/core/config/di/di.dart';
import 'package:event_app/core/utils/app_colors.dart';
import 'package:event_app/core/utils/widgets/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:event_app/core/utils/app_route.dart';
import 'package:event_app/core/utils/app_text_style.dart';
import 'package:event_app/core/utils/validators.dart';
import 'package:event_app/core/utils/widgets/custom_button.dart';
import 'package:event_app/l10n/app_localizations.dart';

import '../../../../../../../core/utils/widgets/custom_text_form_filed.dart';
import '../../viewModel/login_cubit.dart';
import '../../viewModel/login_state.dart';


class LoginForm extends StatelessWidget {
  LoginForm({super.key});
  final LoginCubit viewModel = getIt<LoginCubit>();

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return BlocListener<LoginCubit, LoginState>(
      bloc: viewModel,
      child: Form(
        key: viewModel.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextFormFiled(
              canRequestFocus: true,
              controller: viewModel.emailController,
              hintText: appLocalizations.email,
              prefixIcon: Icons.email,

              validator: AppValidators.validateEmail,
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 10),
            CustomTextFormFiled(
              canRequestFocus: true,
              controller: viewModel.passwordController,
              hintText: appLocalizations.password,
              prefixIcon: Icons.lock,
              obscureText: viewModel.isPasswordVisible,
              suffixIcon: viewModel.isPasswordVisible
                  ? Icons.visibility
                  : Icons.visibility_off,
              keyboardType: TextInputType.text,

              validator: AppValidators.validatePassword,
              onSuffixPressed: () {
                viewModel.togglePasswordVisibility();
              },
            ),
            SizedBox(height: 10.h),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    AppRoute.forgotPasswordRouteName,
                  );
                },
                child: Text(
                  appLocalizations.forgot_password,
                  style: AppTextStyle.bold20primaryLight.copyWith(fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 16.h),

            BlocBuilder<LoginCubit, LoginState>(
              bloc: viewModel,
              builder: (context, state) {
                if (state is LoginLoading) {
                  return Center(child: CircularProgressIndicator());
                } else {
                  return CustomButton(
                    title: appLocalizations.login,
                    onPressed: () {
                      if (viewModel.formKey.currentState!.validate()) {
                        viewModel.login();
                      }
                    },
                  );
                }
              },
            ),
          ],
        ),
      ),
      listener: (context, state) {
        if (state is LoginFailure) {
          ToastMessage.toastMsg(
            state.errorMessage,
            AppColors.redColor,
            AppColors.whiteColor,
          );
        }
        if (state is LoginSuccess) {
          Navigator.pushReplacementNamed(context, AppRoute.homeRouteName);
        }
      },
    );
  }
}
