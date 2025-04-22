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
import '../components/text_form_field.dart';
import '../components/elevatedbutton.dart';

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
        child: Scaffold(
          body: BlocBuilder<ResetPasswordBloc, BaseState<ResetPasswordEntity>>(
            builder: (context, state) {
              return Stack(
                children: [
                  // Background with Gradient
                  Positioned.fill(
                    child: Stack(
                      children: [
                        Image.asset(
                          ImagesPaths.oip,
                          fit: BoxFit.cover,
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color.fromRGBO(255, 255, 255, 0.3),
                                Color.fromRGBO(106, 159, 204, 0.7),
                                Color.fromRGBO(150, 34, 110, 0.9),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Positioned(
                    top: 35.h,
                    left: 10.w,
                    right: 5.w,
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: Image.asset(ImagesPaths.arrow, width: 24.w),
                        ),
                        SizedBox(width: 15.w),
                        Text(
                          "RESET PASSWORD",
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: Colors.white,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,// ← Change only the color
                          ),
                        ),
                        const Spacer(),
                        Image.asset(
                          ImagesPaths.vector1,
                          height: 70.h,
                          width: 40.w,
                        ),
                      ],
                    ),
                  ),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30.w),
                      child: Form(
                        key: formKey,
                        child: ListView(
                          shrinkWrap: true,
                          padding: EdgeInsets.only(top: 140.h, bottom: 100.h),
                          children: [
                            Text(
                             "RESET PASSWORD",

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
                                isFormField: true, // Enable validation
                                validator: (value) => AppValidator.otpValidator(value)
                            ),
                            SizedBox(height: 15.h),
                            CustomTextField(
                              controller: newPasswordController,
                              hintText:"PASSWORD",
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
                                  text:"reset_password",
                                  onPressed: () => _resetPasswordPressed(context),
                                ),
                              ),
                            ),
                            if (state.isLoading) ...[
                              SizedBox(height: 30.h),
                              const LoadingComponent(),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      ImagesPaths.navbar,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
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
      showSnackBar(context,"password_reset_successfully");
      // Navigate to login or home screen after successful reset
      // context.go(LoginRoute.name);
    }
  }
}