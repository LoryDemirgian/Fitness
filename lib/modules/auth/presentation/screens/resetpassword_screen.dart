import 'package:gymify/core/core_component/app_button.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/core_component/show_snack_bar.dart';
import 'package:gymify/core/paths/images_paths.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/app_validator.dart';
import '../../../../core/utils/base_state.dart';
import '../../domain/entities/resetpassword_entity.dart';
import '../blocs/resetpassword/resetpassword_bloc.dart';
import '../blocs/resetpassword/resetpassword_event.dart';
import '../components/appscaffold.dart';
import '../components/text_form_field.dart';
import '../components/elevatedbutton.dart';
import '../routes/home_route.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ResetPasswordBloc>(),
      child: BlocListener<ResetPasswordBloc, BaseState<ResetPasswordEntity>>(
        listener: _resetPasswordListener,
        child: AppScaffold(
          backgroundImagePath: ImagesPaths.oip,
          title: "RESET PASSWORD",
          backRoute: null, // Using manual back button in this case
          hasVectorInAppBar: true,
          hasNavBar: true, // We'll handle navbar manually
          child: BlocBuilder<ResetPasswordBloc, BaseState<ResetPasswordEntity>>(
            builder: (context, state) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 100.h),
                      Row(
                        children: [
                          Text(
                            "RESET PASSWORD",
                            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      CustomTextField(
                        controller: phoneController,
                        hintText: LocaleKeys.phoneNumber.tr(),
                        keyboardType: TextInputType.phone,
                        isFormField: true,
                        validator: AppValidator.phoneValidator,
                      ),
                      SizedBox(height: 15.h),
                      CustomTextField(
                        controller: otpController,
                        hintText: LocaleKeys.otp.tr(),
                        keyboardType: TextInputType.number,
                        isFormField: true,
                        validator: (value) => AppValidator.otpValidator(value),
                      ),
                      SizedBox(height: 15.h),
                      CustomTextField(
                        controller: newPasswordController,
                        hintText: "PASSWORD",
                        isPassword: true,
                        isFormField: true,
                        validator: AppValidator.passwordValidator,
                      ),
                      SizedBox(height: 15.h),
                      CustomTextField(
                        controller: confirmPasswordController,
                        hintText: "CONFRIM_PASSWORD",
                        isPassword: true,
                        isFormField: true,
                        validator: AppValidator.passwordValidator,
                      ),
                      SizedBox(height: 30.h),
                      Center(
                        child: SizedBox(
                          width: 200.w,
                          height: 50.h,
                          child: CustomElevatedButton(
                            text: "reset_password",
                            onPressed: () => _resetPasswordPressed(context),
                          ),
                        ),
                      ),
                      if (state.isLoading) ...[
                        SizedBox(height: 30.h),
                        const LoadingComponent(),
                      ],
                      SizedBox(height: 30.h),
                    // Space before bottom navbar
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }



  void _resetPasswordPressed(BuildContext context) {
    if (!AppValidator().checkValidateFormsKeys(forms: [formKey])) return;
    if (newPasswordController.text != confirmPasswordController.text) {
      showSnackBar(context,"passwords_do_not_match");
      return;
    }

    context.read<ResetPasswordBloc>().add(
      ResetPasswordSubmittedEvent(
        phone: phoneController.text,
        otp: otpController.text,
        newPassword: newPasswordController.text,
        confirmPassword: confirmPasswordController.text,
      ),
    );
  }

  void _resetPasswordListener(BuildContext context, BaseState<ResetPasswordEntity> state) {
    if (state.isError) {
      showSnackBar(context, state.errorMessage ??"reset_password_failed");
    }

    if (state.isSuccess) {
      context.go(HomeRoute.name);
      showSnackBar(context,"password_reset_successfully");
      // Navigate to login or home screen after successful reset
      //
    }
  }
}