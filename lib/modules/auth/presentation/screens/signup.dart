import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/core_component/show_snack_bar.dart';
import 'package:gymify/core/paths/images_paths.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/modules/auth/presentation/components/app_image.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/app_validator.dart';
import '../../../../core/utils/base_state.dart';
import '../blocs/register/signup_bloc.dart';
import '../components/dropdown.dart';
import '../components/elevatedbutton.dart';
import '../components/text_form_filed.dart';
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
      create: (context) => sl<SignUpBloc>(), // Or SignUpBloc() if not using get_it
      child: Scaffold(
        extendBodyBehindAppBar:true,
        appBar: AppBar(
         backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => context.pop(),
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
        body: SafeArea( // Wrap the body inside SafeArea to prevent AppBar overlap
          child: BlocListener<SignUpBloc, BaseState<void>>(
            listener: _testListener,
            child: AppImage(
              image: ImagesPaths.oip,
              child: Form(
                key: formKey,
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                  children: [
                    CustomTextField(
                      controller: nameController,
                      hintText: LocaleKeys.namee.tr(),
                      isFormField: true,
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
                        child: BlocBuilder<SignUpBloc, BaseState<void>>(
                          builder: (context, state) {
                            return CustomElevatedButton(
                              text: LocaleKeys.register.tr(),
                              isLoading: state.isLoading, // Pass loading state to button
                              onPressed: () => _testPressed(context),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }


  void _testPressed(BuildContext context) {
    if (formKey.currentState == null || !formKey.currentState!.validate()) {
      return;
    }

    if (context.read<SignUpBloc>().state.isLoading) {
      return;
    }

    context.read<SignUpBloc>().add(
      SignUpButtonTappedEvent(
        name: nameController.text,
        email: emailController.text,
        password: passwordController.text,
        phone: phoneController.text,
      ),
    );
  }

  void _testListener(BuildContext context, BaseState<void> state) {
    if (state.isError) {
      final errorMessage =
      state.errorMessage?.contains('email') == true
          ? 'This email is already registered'
          : state.errorMessage?.contains('phone') == true
          ? 'This phone number is already registered'
          : 'Registration failed. Please try again';

      showSnackBar(context, errorMessage);
    }

    if (state.isSuccess) {

        context.go(VerifyOtpScreenRoute.name);        showSnackBar(context, 'OTP sent successfully!');

    }
  }


}
