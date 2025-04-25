import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/core/constants/app_gradient.dart';
import '../../../../core/core_component/loading_component.dart';
import '../../../../core/core_component/show_snack_bar.dart';
import '../../../../core/paths/images_paths.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/app_validator.dart';
import '../../../../core/utils/base_state.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../domain/entities/forgotpasswordentity.dart';
import '../blocs/forgotpassword/forgotpassword_bloc.dart';
import '../blocs/forgotpassword/forgotpassword_event.dart';
import '../components/appscaffold.dart';
import '../components/elevatedbutton.dart';
import '../components/auth_text_form_field.dart';
import '../routes/resetpassword_route.dart';

class ForgotPasswordScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ForgotPasswordBloc>(),
      child: BlocListener<ForgotPasswordBloc, BaseState<ForgotPasswordEntity>>(
        listener: _testListener,
        child: AppScaffold(
          backgroundImagePath: "assets/images/OIP 1.png",
          gradient: AppGradient.imageGradient,
          title: LocaleKeys.regestec.tr(),
          backRoute: null, // Using manual back button
          hasVectorInAppBar: true,
          hasNavBar: true, // We'll handle navbar manually
          child:
              BlocBuilder<ForgotPasswordBloc, BaseState<ForgotPasswordEntity>>(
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
    BaseState<ForgotPasswordEntity> state,
  ) {
    if (state.isError) {
      final errorMessage =
          state.errorMessage?.contains('email') ?? false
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