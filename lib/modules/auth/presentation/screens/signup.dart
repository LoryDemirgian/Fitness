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
import 'package:gymify/modules/auth/presentation/routes/intro_route.dart';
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
import 'package:go_router/go_router.dart';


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
                         ImagesPaths.oip,
                          fit: BoxFit.cover,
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
                          onTap: ()  => context.pop(),
                          child: Image.asset(ImagesPaths.arrow, width: 24.w),
                        ),
                        SizedBox(width: 15.w),
                        Text(
                          LocaleKeys.regestec.tr(),
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontSize: 18.sp,      // Override if needed
                            fontWeight: FontWeight.w700, // Override if needed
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
                              LocaleKeys.regestec.tr(),
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: Colors.white,
                                fontSize: 24.sp,      // Matches your size
                                fontWeight: FontWeight.w700, // Bold
                              ),

                            ),
                            SizedBox(height: 10.h),
                            CustomTextField(
                              controller: nameController,
                              hintText: LocaleKeys.namee.tr(),
                              isFormField: true, // Enable form validation
                              validator: AppValidator.nameValidator,
                            ),
                            SizedBox(height: 15.h),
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
                            SizedBox(height: 15.h),
                            CustomTextField(
                              controller: phoneController,
                              hintText: LocaleKeys.phoneNumberr.tr(),
                              keyboardType: TextInputType.phone,
                              isFormField: true,
                              validator: AppValidator.phoneValidator,
                            ),
                            SizedBox(height: 15.h),
                            CustomTextField(
                              controller: passwordController,
                              hintText: LocaleKeys.passwordd.tr(),
                              isPassword: true,
                              isFormField: true,
                              validator: AppValidator.passwordValidator,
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