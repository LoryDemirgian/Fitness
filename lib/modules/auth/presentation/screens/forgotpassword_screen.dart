import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/core_component/loading_component.dart';
import '../../../../core/core_component/show_snack_bar.dart';
import '../../../../core/paths/images_paths.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/app_validator.dart';
import '../../../../core/utils/base_state.dart';
import '../../../../generated/locale_keys.g.dart';
import '../blocs/forgotpassword/forgotpassword_bloc.dart';
import '../blocs/forgotpassword/forgotpassword_event.dart';
import '../components/app_image.dart';
import '../components/elevatedbutton.dart';
import '../components/text_form_filed.dart';
import '../routes/resetpassword_route.dart';

/*
class ForgotPasswordScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ForgotPasswordBloc>(),
      child: BlocListener<ForgotPasswordBloc, BaseState<void>>(
        listener: _testListener,
        child: AppScaffold(
          backgroundImagePath: "assets/images/OIP 1.png",
          gradient: AppGradient.imageGradient,
          title: LocaleKeys.regestec.tr(),
          backRoute: null, // Using manual back button
          hasVectorInAppBar: true,
          hasNavBar: true, // We'll handle navbar manually
          child: BlocBuilder<ForgotPasswordBloc, BaseState<void>>(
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
                        style: Theme.of(
                          context,
                        ).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        "Enter your email to receive a password reset link",
                        style: Theme.of(
                          context,
                        ).textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      SizedBox(height: 30.h),
                      AuthTextFormField(
                        controller: emailController,
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return "Empty try to add data";
                          if (!value.contains('@') ||
                              !value.contains('.')) {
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

  void _testListener(
      BuildContext context,
      BaseState<void> state, // Update to void instead of ForgotPasswordEntity
      ) {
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
*/

class ForgotPasswordScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  ForgotPasswordScreen({super.key});

  @override
  /*Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ForgotPasswordBloc>(),
      child: BlocListener<ForgotPasswordBloc, BaseState<void>>(
        listener: _testListener,
        child: Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Row(
              children: [
                Text(
                  LocaleKeys.regestec.tr(),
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
          body: AppImage(
            image: ImagesPaths.oip,
            child: SingleChildScrollView(
              padding: EdgeInsets.only(
                top: 150.h, // Added padding to move content below AppBar
                left: 30.w,
                right: 30.w,
                bottom: 100.h,
              ),
              child: Form(
                key: formKey,
                child: BlocBuilder<ForgotPasswordBloc, BaseState<void>>(
                  builder: (context, state) {
                    return Column(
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
                          hintText: "Email Address",
                          keyboardType: TextInputType.emailAddress,
                          isFormField: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Empty try to add data";
                            }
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
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }*/
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ForgotPasswordBloc>(),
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
                LocaleKeys.forgetPassword.tr(),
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
        body: BlocListener<ForgotPasswordBloc, BaseState<void>>(
          listener: _testListener,
          child: AppImage(
            image: ImagesPaths.oip,
            child: SafeArea(
              child: Form(
                key: formKey,
                child: BlocBuilder<ForgotPasswordBloc, BaseState<void>>(
                  builder: (context, state) {
                    return ListView(
                      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h),
                      children: [
                        SizedBox(height: 150.h),
                        Text(
                          LocaleKeys.forgetPassword.tr(),
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(color: Colors.white),
                        ),
                        SizedBox(height: 20.h),
                        CustomTextField(
                          controller: emailController,
                          hintText: LocaleKeys.emaill.tr(),
                          keyboardType: TextInputType.emailAddress,
                          isFormField: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Empty try to add data";
                            }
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


  void _testPressed(BuildContext context) {
    if (!AppValidator().checkValidateFormsKeys(forms: [formKey])) return;

    context.read<ForgotPasswordBloc>().add(
      ForgotPasswordSubmittedEvent(email: emailController.text),
    );
  }

  void _testListener(BuildContext context, BaseState<void> state) {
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





