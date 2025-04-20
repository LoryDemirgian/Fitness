import 'package:google_fonts/google_fonts.dart';
import 'package:gymify/core/core_component/app_button.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/core_component/show_snack_bar.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
//import 'package:gymify/modules/auth/presentation/blocs/register/register_bloc.dart';
import 'package:gymify/modules/authentication/domain/entities/signup_entity.dart';
import 'package:gymify/modules/authentication/presentation/blocs/register/signup_event.dart';
import 'package:gymify/modules/authentication/presentation/routes/register_route.dart';

import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/app_validator.dart';
import '../../../../core/utils/base_state.dart';
import '../../../home/presentation/routes/home_route.dart';
import '../blocs/register/signup_bloc.dart';
import '../routes/verifyotp_route.dart';

//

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
              return Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      "assets/images/OIP (1) 1.png",
                      fit: BoxFit.cover,
                    ),

                  ),
                 /* Positioned.fill(
                  child: Opacity(
                  opacity: 0.7, // Adjust the opacity if necessary
                  child: Image.asset(
                  "assets/images/constcolor.png",
                  fit: BoxFit.cover,
                  ),
                  ),),*/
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
                          style: GoogleFonts.inknutAntiqua(
                            color: Colors.white,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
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
                              "REGESTEC",
                              style: GoogleFonts.inknutAntiqua(
                                color: Colors.white,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            _buildInputField(nameController, "NAME..."),
                            SizedBox(height: 15.h),
                            _buildInputField(emailController, "USER NAME..."),
                            SizedBox(height: 15.h),
                            _buildInputField(phoneController, "PHONE NUMBER..."),
                            SizedBox(height: 15.h),
                            _buildInputField(passwordController, "PASSWORD...", isPassword: true),
                            SizedBox(height: 15.h),

                            _buildDropdownField(),
                            SizedBox(height: 20.h),
                            Center(
                              child: SizedBox(
                                width: 200.w,
                                height: 50.h,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFF612567),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(32),
                                    ),
                                  ),
                                  onPressed: () => _testPressed(context),
                                  child: Text(
                                    LocaleKeys.register.tr(),
                                    style: GoogleFonts.inknutAntiqua(
                                      color: Colors.white,
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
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

  Widget _buildInputField(TextEditingController controller, String hint,
      {bool isPassword = false}) {
    return
      TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          hintText: hint,
          hintStyle:
          GoogleFonts.inknutAntiqua(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,

          ),
          contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),  // Circular border
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),  // Circular border
            borderSide: BorderSide(color: Colors.white, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),  // Circular border
            borderSide: BorderSide(color: Colors.white, width: 2),
          ),
        ),
      );
  }

  Widget _buildDropdownField() {
    return
      Container(
        height: 69.h,
        width: 342.w,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28.r),
          border: Border.all(color: Colors.transparent),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedValue,
            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down),
            onChanged: (value) {
              setState(() {
                selectedValue = value!;
              });
            },
            items: dropDownItems.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: GoogleFonts.inknutAntiqua(
                    fontSize: 18.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      );
  }

  void _testPressed(BuildContext context) {
    if (!AppValidator().checkValidateFormsKeys(forms: [formKey])) return;

    context.read<SignUpBloc>().add(
      SignUpButtonTappedEvent(
        name: nameController.text,
        email:emailController.text,
        password: passwordController.text,
        phone: phoneController.text,

      ),
    );
  }

  void _testListener(BuildContext context, BaseState<SignUpEntity> state) {
    if (state.isError) {
      // Show error in a more user-friendly way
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
  }}

