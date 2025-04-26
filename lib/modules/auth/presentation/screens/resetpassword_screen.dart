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
import '../components/app_image.dart';
import '../components/elevatedbutton.dart';
import '../routes/home_route.dart';
import '../components/text_form_filed.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ResetPasswordBloc>(),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => context.pop(),
          ),
          title: Row(
            children: [
              Text(
                LocaleKeys.resend.tr(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          centerTitle: true,
        ),
        body: BlocListener<ResetPasswordBloc, BaseState<ResetPasswordEntity>>(
          listener: _resetPasswordListener,
          child: AppImage(
            image: ImagesPaths.oip,
            child: SafeArea(
              child: Form(
                key: formKey,
                child: BlocBuilder<ResetPasswordBloc, BaseState<ResetPasswordEntity>>(
                  builder: (context, state) {
                    return ListView(
                      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h),
                      children: [
                        SizedBox(height: 100.h),
                        Text(
                          LocaleKeys.resend.tr(),
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(color: Colors.white),
                        ),
                        SizedBox(height: 20.h),
                        CustomTextField(
                          controller: phoneController,
                          hintText: LocaleKeys.phoneNumber.tr(),
                          keyboardType: TextInputType.phone,
                          validator: AppValidator.phoneValidator,
                          isFormField: true,
                        ),
                        SizedBox(height: 15.h),
                        CustomTextField(
                          controller: otpController,
                          hintText: LocaleKeys.otp.tr(),
                          keyboardType: TextInputType.number,
                          validator: AppValidator.otpValidator,
                          isFormField: true,
                        ),
                        SizedBox(height: 15.h),
                        CustomTextField(
                          controller: newPasswordController,
                          hintText: LocaleKeys.password.tr(),
                          isPassword: true,
                          validator: AppValidator.passwordValidator,
                          isFormField: true,
                        ),
                        SizedBox(height: 15.h),
                        CustomTextField(
                          controller: confirmPasswordController,
                          hintText: LocaleKeys.confirm.tr(),
                          isPassword: true,
                          validator: AppValidator.passwordValidator,
                          isFormField: true,
                        ),
                        SizedBox(height: 30.h),
                        Center(
                          child: SizedBox(
                            width: 200.w,
                            height: 50.h,
                            child: CustomElevatedButton(
                              text:LocaleKeys.resend.tr(),
                              onPressed: () => _resetPasswordPressed(context),
                            ),
                          ),
                        ),
                        if (state.isLoading) ...[
                          SizedBox(height: 30.h),
                          const LoadingComponent(),
                        ],
                        SizedBox(height: 30.h),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }


  void _resetPasswordPressed(BuildContext context) {
    if (!AppValidator().checkValidateFormsKeys(forms: [formKey])) return;
    if (newPasswordController.text != confirmPasswordController.text) {
      showSnackBar(context, "passwords_do_not_match");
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

  void _resetPasswordListener(
    BuildContext context,
    BaseState<ResetPasswordEntity> state,
  ) {
    if (state.isError) {
      showSnackBar(context, state.errorMessage ?? "reset_password_failed");
    }

    if (state.isSuccess) {
      context.go(HomeRoute.name);
      showSnackBar(context, "password_reset_successfully");
      // Navigate to login or home screen after successful reset
      //
    }
  }
}
