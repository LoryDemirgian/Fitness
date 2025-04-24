import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/core_component/loading_component.dart';
import '../../../../core/core_component/show_snack_bar.dart';
import '../../../../core/paths/images_paths.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/themes/app_color.dart';
import '../../../../core/utils/app_validator.dart';
import '../../../../core/utils/base_state.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../domain/entities/forgotpasswordentity.dart';
import '../blocs/forgotpassword/forgotpassword_bloc.dart';
import '../blocs/forgotpassword/forgotpassword_event.dart';
import '../components/appscaffold.dart';
import '../components/elevatedbutton.dart';
import '../components/text_form_field.dart';
import '../routes/resetpassword_route.dart';


class ForgotPasswordScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

   ForgotPasswordScreen({super.key});

  @override
/*  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ForgotPasswordBloc>(),
      child: BlocListener<ForgotPasswordBloc, BaseState<ForgotPasswordEntity>>(
        listener: _testListener,
        child: Scaffold(
          body: BlocBuilder<ForgotPasswordBloc, BaseState<ForgotPasswordEntity>>(
            builder: (context, state) {
              return Stack(
                children: [
                  // Background with Image and AppGradients
                  Positioned.fill(
                    child: Stack(
                      children: [
                        // Debug version to verify image loading
                        Image.asset(
                          "assets/images/OIP 1.png",
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            debugPrint("Image error: $error"); // Check console
                            return Container(color: Colors.red.withOpacity(0.5));; // Will show red if image fails
                          },
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: AppColor.onboardingGradient,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Rest of your screen content remains exactly the same...
                  Positioned(
                    top: 35.h,
                    left: 10.w,
                    right: 5.w,
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () => context.pop(),// Go back to the previous route,
                          child: Image.asset(ImagesPaths.arrow, width: 24.w)
                        ),
                        SizedBox(width: 15.w),
                        Text(
                        LocaleKeys.regestec.tr(),
                          style:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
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

                  // Main form content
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
                              LocaleKeys.forgetPassword.tr(),
                              style:
                              Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: Colors.white,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w700,
                              ),

                            ),
                            SizedBox(height: 20.h),
                            Text(
                              "Enter your email to receive a password reset link",
                              style:
                              Theme.of(context).textTheme.headlineSmall?.copyWith(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w300,
                              ),

                            ),
                            SizedBox(height: 30.h),
                            CustomTextField(
                              controller: emailController,
                              hintText: LocaleKeys.emaill.tr(),
                              isFormField: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) return "Empty try to add data";
                                if (!value.contains('@') || !value.contains('.')) {
                                  return "Invalid email format";
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 30.h),
                            Center(
                              child: SizedBox(
                                width: 200.w,
                                height: 50.h,
                                child: CustomElevatedButton(
                                  text:  LocaleKeys.resend.tr(),
                                  onPressed: () => _testPressed(context),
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

                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      height: 70.h,
                      width: double.infinity,
                      child: Image.asset(
                        ImagesPaths.navbar,
                        fit: BoxFit.cover,

                        width: double.infinity,
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }*/

  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ForgotPasswordBloc>(),
      child: BlocListener<ForgotPasswordBloc, BaseState<ForgotPasswordEntity>>(
        listener: _testListener,
        child: AppScaffold(
          backgroundImagePath: "assets/images/OIP 1.png",
          gradient: AppColor.onboardingGradient,
          title: LocaleKeys.regestec.tr(),
          backRoute: null, // Using manual back button
          hasVectorInAppBar: true,
          hasNavBar: true, // We'll handle navbar manually
          child: BlocBuilder<ForgotPasswordBloc, BaseState<ForgotPasswordEntity>>(
            builder: (context, state) {
              return SingleChildScrollView(
                padding: EdgeInsets.only(
                  top: 100.h, // Adjusted for the app bar space
                  left: 30.w,
                  right: 30.w,
                  bottom: 100.h,
                ),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LocaleKeys.forgetPassword.tr(),
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        "Enter your email to receive a password reset link",
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      SizedBox(height: 30.h),
                      CustomTextField(
                        controller: emailController,
                        hintText: LocaleKeys.emaill.tr(),
                        isFormField: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) return "Empty try to add data";
                          if (!value.contains('@') || !value.contains('.')) {
                            return "Invalid email format";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 30.h),
                      Center(
                        child: SizedBox(
                          width: 200.w,
                          height: 50.h,
                          child: CustomElevatedButton(
                            text: LocaleKeys.resend.tr(),
                            onPressed: () => _testPressed(context),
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
              );
            },
          ),
        ),
      ),
    );
  }

  void _testPressed(BuildContext context) {
    if (!AppValidator().checkValidateFormsKeys(forms: [formKey])) return;

    context.read<ForgotPasswordBloc>().add(
      ForgotPasswordSubmittedEvent(email: emailController.text),
    );
  }

  void _testListener(BuildContext context, BaseState<ForgotPasswordEntity> state) {
    if (state.isError) {
      final errorMessage = state.errorMessage?.contains('email') ?? false
          ? 'This email is not registered'
          : state.errorMessage?.contains('server') ?? false
          ? 'Server error. Please try again later'
          : 'Password reset failed. Please try again';

      showSnackBar(context, errorMessage);
    }

    if (state.isSuccess) {
      context.go(ResetPasswordRoute.name);

      showSnackBar(context, 'Password reset link sent successfully!');
    }
  }
}


/*
class ForgotPasswordScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ForgotPasswordBloc(sl<ForgotPasswordRepository>()),
      child: BlocConsumer<ForgotPasswordBloc, BaseState<ForgotPasswordEntity>>(
        listener: (context, state) {
          if (state.isSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.data?.message ?? "OTP sent successfully")),
            );
          }
          if (state.isError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? "Error sending OTP")),
            );
          }
        },
        builder: (context, state) {
          return

            Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(labelText: "Email"),
                  ),
                  ElevatedButton(
                    onPressed: state.isLoading ? null : () {
                      context.read<ForgotPasswordBloc>().add(
                        ForgotPasswordSubmittedEvent(email: emailController.text),
                      );
                    },
                    child: state.isLoading
                        ? CircularProgressIndicator()
                        : Text("Send OTP"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}*/