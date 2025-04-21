import 'package:gymify/core/core_component/app_button.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/core_component/show_snack_bar.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/themes/app_color.dart';
import '../../../../core/utils/app_validator.dart';
import '../../../../core/utils/base_state.dart';
import '../../domain/entities/signup_entity.dart';
import '../blocs/register/signup_bloc.dart';
import '../blocs/register/signup_event.dart' show SignUpButtonTappedEvent;
import '../components/dropdown.dart';
import '../components/text_form_field.dart';
import '../components/elevatedbutton.dart';
import '../routes/verifyotp_route.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final List<String> dropDownItems = ['SUPER', 'Option 2', 'Option 3'];
  String selectedValue = 'SUPER';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SignUpBloc>(),
      child: BlocListener<SignUpBloc, BaseState<SignUpEntity>>(
        listener: _testListener,
        child: Scaffold(
          body: BlocBuilder<SignUpBloc, BaseState<SignUpEntity>>(
            builder: (context, state) {
              return
                Stack(
                children: [
                  // Updated Background with Gradient
                  Positioned.fill(
                    child: Stack(
                      children: [
                        Image.asset(
                          "assets/images/OIP (1) 1.png",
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

                  Positioned(
                    top: 35.h,
                    left: 10.w,
                    right: 5.w,
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: Image.asset('assets/images/Arrow 1 (1).png', width: 24.w),
                        ),
                        SizedBox(width: 15.w),
                        Text(
                          "REGESTEC",
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontSize: 18.sp,      // Override if needed
                            fontWeight: FontWeight.w700, // Override if needed
                          ),
                        ),
                        const Spacer(),
                        Image.asset(
                          'assets/images/Vector 1.png',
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
                              LocaleKeys.registic.tr(),
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: Colors.white,
                                fontSize: 24.sp,      // Matches your size
                                fontWeight: FontWeight.w700, // Bold
                              ),

                            ),
                            SizedBox(height: 10.h),
                            CustomTextField(
                              controller: nameController,
                              hintText: LocaleKeys.name.tr(),
                            ),
                            SizedBox(height: 15.h),
                            CustomTextField(
                              controller: emailController,
                              hintText: LocaleKeys.userName.tr(),
                            ),
                            SizedBox(height: 15.h),
                            CustomTextField(
                              controller: phoneController,
                              hintText: LocaleKeys.phoneNumber.tr(),
                            ),
                            SizedBox(height: 15.h),
                            CustomTextField(
                              controller: passwordController,
                              hintText: LocaleKeys.password.tr(),
                              isPassword: true,
                            ),
                            SizedBox(height: 15.h),
                            CustomDropdownField<String>(
                              value: selectedValue,
                              items: dropDownItems,
                              onChanged: (value) {
                                setState(() {
                                  selectedValue = value!;
                                });
                              },
                              icon: Icon(Icons.arrow_downward, color: Colors.black),
                              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 10.h),
                            ),
                            SizedBox(height: 20.h),
                            Center(
                              child: SizedBox(
                                width: 200.w,
                                height: 50.h,
                                child: CustomElevatedButton(
                                  text: LocaleKeys.register.tr(),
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

                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      'assets/images/Rectangle 2.png',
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

  void _testPressed(BuildContext context) {
    if (!AppValidator().checkValidateFormsKeys(forms: [formKey])) return;

    context.read<SignUpBloc>().add(
      SignUpButtonTappedEvent(
        name: nameController.text,
        email: emailController.text,
        password: passwordController.text,
        phone: phoneController.text,
      ),
    );
  }

  void _testListener(BuildContext context, BaseState<SignUpEntity> state) {
    if (state.isError) {
      final errorMessage = state.errorMessage?.contains('email') ?? false
          ? 'This email is already registered'
          : state.errorMessage?.contains('phone') ?? false
          ? 'This phone number is already registered'
          : 'Registration failed. Please try again';

      showSnackBar(context, errorMessage);
    }

    if (state.isSuccess) {
      context.go(VerifyOtpScreenRoute.name);
      showSnackBar(context, 'OTP sent successfully!');
    }
  }
}