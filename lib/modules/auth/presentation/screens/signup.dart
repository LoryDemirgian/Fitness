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
import '../../../../core/themes/app_color.dart';
import '../../../../core/utils/app_validator.dart';
import '../../../../core/utils/base_state.dart';
import '../../domain/entities/signup_entity.dart';
import '../blocs/register/signup_bloc.dart';
import '../blocs/register/signup_event.dart' show SignUpButtonTappedEvent;
import '../components/appscaffold.dart';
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

  /*@override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SignUpBloc>(),
      child: BlocListener<SignUpBloc, BaseState<SignUpEntity>>(
        listener: _testListener,
        child: Scaffold(
          body: BlocBuilder<SignUpBloc, BaseState<SignUpEntity>>(
            builder: (context, state) {
              return Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(ImagesPaths.oip), // your background image
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: AppColor.onboardingGradient, // your gradient
                  ),
                  child: Column(
                    children: [
                      // Top App Bar
                      Padding(
                        padding: EdgeInsets.only(top: 35.h, left: 10.w, right: 5.w),
                        child: Row(
                          children: [
                            Material(
                              color: Colors.transparent, // Make it invisible
                              child: InkWell(
                                onTap: () {
                                  context.go('/intro');
                                },
                                child: Image.asset(
                                  ImagesPaths.arrow,
                                  width: 24.w,
                                ),
                              ),
                            ),

                            SizedBox(width: 15.w),
                            Expanded(
                              child: Text(
                                LocaleKeys.regestec.tr(),
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: Colors.white,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Image.asset(
                              ImagesPaths.vector1,
                              height: 70.h,
                              width: 40.w,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 80),
                      // Form Content
                      Expanded(
                        child: Form(
                          key:formKey,
                          child: ListView(
                            padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h),
                            children: [
                              Text(
                                LocaleKeys.regestec.tr(),
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  color: Colors.white,
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 20.h),
                              CustomTextField(
                                controller: nameController,
                                hintText: LocaleKeys.namee.tr(),
                                isFormField: true,
                                validator: AppValidator.nameValidator,
                              ),
                              SizedBox(height: 10.h),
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
                              SizedBox(height: 10.h),
                              CustomTextField(
                                controller: phoneController,
                                hintText: LocaleKeys.phoneNumberr.tr(),
                                keyboardType: TextInputType.phone,
                                isFormField: true,
                                validator: AppValidator.phoneValidator,
                              ),
                              SizedBox(height: 10.h),
                              CustomTextField(
                                controller: passwordController,
                                hintText: LocaleKeys.passwordd.tr(),
                                isPassword: true,
                                isFormField: true,
                                validator: AppValidator.passwordValidator,
                              ),
                              SizedBox(height: 10.h),
                              CustomDropdownField<String>(
                                value: selectedValue,
                                items: dropDownItems,
                                onChanged: (value) {
                                  setState(() {
                                    selectedValue = value!;
                                  });
                                },
                                icon: Icon(Icons.arrow_downward, color: Colors.black),
                              ),
                              SizedBox(height: 30.h),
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
                              SizedBox(height: 30.h),
                              // Bottom gradient bar instead of image



                            ],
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
                  ),

                ),
              );
            },
          ),
        ),
      ),
    );
  }*/

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SignUpBloc>(),
      child: BlocListener<SignUpBloc, BaseState<SignUpEntity>>(
        listener: _testListener,
        child: AppScaffold(
          title: LocaleKeys.regestec.tr(),
          backRoute: '/intro',
          hasNavBar: true,
          hasAppBar: true,
          backgroundImagePath: ImagesPaths.oip,
          gradient: AppColor.onboardingGradient,
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h),
          child: BlocBuilder<SignUpBloc, BaseState<SignUpEntity>>(
            builder: (context, state) {
              return SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 100.h), // Added space below app bar
                      Text(
                        LocaleKeys.regestec.tr(),
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 20.h),
                      CustomTextField(
                        controller: nameController,
                        hintText: LocaleKeys.namee.tr(),
                        isFormField: true,
                        validator: AppValidator.nameValidator,
                      ),
                      SizedBox(height: 10.h),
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
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: phoneController,
                        hintText: LocaleKeys.phoneNumberr.tr(),
                        keyboardType: TextInputType.phone,
                        isFormField: true,
                        validator: AppValidator.phoneValidator,
                      ),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: passwordController,
                        hintText: LocaleKeys.passwordd.tr(),
                        isPassword: true,
                        isFormField: true,
                        validator: AppValidator.passwordValidator,
                      ),
                      SizedBox(height: 10.h),
                      CustomDropdownField<String>(
                        value: selectedValue,
                        items: dropDownItems,
                        onChanged: (value) {
                          setState(() {
                            selectedValue = value!;
                          });
                        },
                        icon: Icon(Icons.arrow_downward, color: Colors.black),
                      ),
                      SizedBox(height: 30.h),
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
                      SizedBox(height: 30.h),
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