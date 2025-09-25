import 'package:event_app/core/config/di/di.dart';
import 'package:event_app/core/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../../../core/utils/widgets/custom_text_form_filed.dart';
import '../../../../../../../l10n/app_localizations.dart';
import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_route.dart';
import '../../../../../../core/utils/widgets/flutter_toast.dart';
import '../../viewModel/register_states.dart';
import '../../viewModel/register_view_model.dart';

class RegisterForm extends StatelessWidget {
  final RegisterViewModel viewModel = getIt<RegisterViewModel>();
  RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    var appLocalizations = AppLocalizations.of(context)!;

    return BlocListener<RegisterViewModel, RegisterState>(
      bloc: viewModel,
        child: Form(
      key: viewModel.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomTextFormFiled(
            controller: viewModel.nameController,
            hintText: appLocalizations.name,
            prefixIcon: Icons.person,

            validator: AppValidators.validateFullName,
            keyboardType: TextInputType.text,
          ),
          SizedBox(height: 16.h),
          CustomTextFormFiled(
            controller: viewModel.emailController,
            hintText: appLocalizations.email,
            prefixIcon: Icons.email,

            validator: AppValidators.validateEmail,
            keyboardType: TextInputType.emailAddress,
          ),
          SizedBox(height: 16.h),
          CustomTextFormFiled(
            controller: viewModel.passwordController,
            hintText: appLocalizations.password,
            prefixIcon: Icons.lock,
            obscureText: viewModel.isPasswordVisible,
            suffixIcon: viewModel.isPasswordVisible
                ? Icons.visibility
                : Icons.visibility_off,
            keyboardType: TextInputType.text,

            validator: AppValidators.validatePassword,
            onSuffixPressed: viewModel.togglePasswordVisibility,
          ),
          SizedBox(height: 16.h),
          CustomTextFormFiled(
            controller: viewModel.confirmPasswordController,
            hintText: appLocalizations.confrim_password,
            prefixIcon: Icons.lock,
            obscureText: viewModel.isPasswordVisible,
            suffixIcon: viewModel.isPasswordVisible
                ? Icons.visibility
                : Icons.visibility_off,
            keyboardType: TextInputType.text,

            validator: (value) {
              return AppValidators.validateConfirmPassword(
                value,
                viewModel.passwordController.text,
              );
            },
            onSuffixPressed: viewModel.togglePasswordVisibility,
          ),
          SizedBox(height: 16.h),

          BlocBuilder<RegisterViewModel, RegisterState>(
            bloc: viewModel,
            builder: (context, state) {
              if (state is RegisterLoading) {
                return Center(child: CircularProgressIndicator());
              } else {
                return CustomButton(
                  title: appLocalizations.register,
                  onPressed: () {
                    if (viewModel.formKey.currentState!.validate()) {
                      viewModel.register();
                    }
                  },
                );
              }
            },
          ),

        ],
      ),),

        listener: (context, state) {
          if (state is RegisterFailure) {
            ToastMessage.toastMsg(
              state.errorMessage,
              AppColors.redColor,
              AppColors.whiteColor,
            );
          }
          if (state is RegisterSuccess) {
            Navigator.pushReplacementNamed(context, AppRoute.homeRouteName);
          }}
    );
  }
}
