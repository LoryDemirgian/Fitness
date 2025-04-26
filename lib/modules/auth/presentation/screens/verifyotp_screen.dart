import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:gymify/core/paths/images_paths.dart';
import 'package:gymify/modules/auth/presentation/routes/home_route.dart';
import '../../../../core/core_component/loading_component.dart';
import '../../../../core/core_component/show_snack_bar.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/utils/base_state.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../generated/locale_keys.g.dart';
import '../../domain/entities/verifyotpentity.dart';
import '../blocs/verifyregister/verifyotpbloc.dart';
import '../blocs/verifyregister/verifyotpevent.dart';
import '../components/app_image.dart';
import '../components/elevatedbutton.dart';
import '../components/text_form_filed.dart';
import '../routes/verifyotp_route.dart';

/*class VerifyOtpScreen extends StatelessWidget {
  final TextEditingController phoneController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  String otpCode = '';

  VerifyOtpScreen({super.key});

  void _otpVerificationListener(BuildContext context, BaseState<VerifyOtpEntity> state) {
    if (state.isSuccess) {
      context.go(HomeRoute.name); // Ensure this is called
    }
    if (state.isError) {
      final message = state.failure is ServerFailure
          ? state.failure.message
          : LocaleKeys.anUnexpectedError.tr();
      showSnackBar(context, state.errorMessage ?? "Error");
    }
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<VerifyOtpBloc>(),
      child: BlocConsumer<VerifyOtpBloc, BaseState<VerifyOtpEntity>>(
        listener: _otpVerificationListener,
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Stack(
              children: [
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
                            "Enter Phone Number",
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          _buildPhoneField(),
                          SizedBox(height: 30.h),
                          Text(
                            "Enter OTP",
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          _buildOtpField(context),
                          SizedBox(height: 30.h),
                          _buildVerifyButton(context, state),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPhoneField() {
    return TextField(
      controller: phoneController,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        hintText: "phoneNumberHint",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      ),
    );
  }

  Widget _buildOtpField(BuildContext context) {
    return OtpTextField(
      numberOfFields: 6,
      borderColor: Colors.white,
      focusedBorderColor: Colors.white,
      styles: List.generate(
        6,
            (index) =>
                Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.black,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                ),
      ),
      showFieldAsBox: true,
      filled: true,
      fillColor: Colors.white,
      onSubmit: (code) {
        otpCode = code;
      },
    );
  }

  Widget _buildVerifyButton(BuildContext context, BaseState<VerifyOtpEntity> state) {
    return Center(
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
          onPressed: state.isLoading ? null : () => _verifyOtp(context),
          child: state.isLoading
              ? const LoadingComponent()
              : Text(
            "verify",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white,
              fontSize: 18.sp,      // Matches your size
              fontWeight: FontWeight.w600, // SemiBold
            ),
          ),
        ),
      ),
    );
  }

  void _verifyOtp(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      context.read<VerifyOtpBloc>().add(
        VerifyOtpSubmittedEvent(
          phone: phoneController.text,
          otp: otpCode,
        ),
      );
    }
  }
}*/


class VerifyOtpScreen extends StatelessWidget {
  final TextEditingController phoneController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  String otpCode = '';

  VerifyOtpScreen({super.key});

  void _otpVerificationListener(BuildContext context, BaseState<VerifyOtpEntity> state) {
    if (state.isSuccess) {
      context.go(HomeRoute.name); // Ensure this is called
    }
    if (state.isError) {
      final message = state.failure is ServerFailure
          ? state.failure.message
          : LocaleKeys.anUnexpectedError.tr();
      showSnackBar(context, state.errorMessage ?? "Error");
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<VerifyOtpBloc>(),
      child: BlocConsumer<VerifyOtpBloc, BaseState<VerifyOtpEntity>>(
        listener: _otpVerificationListener,
        builder: (context, state) {
          return AppImage(
            image: ImagesPaths.oip1, // Set the image path if needed
            child: Scaffold(
              backgroundColor: Colors.transparent, // Remove white background
              body: Align(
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
                          LocaleKeys.phoneNumber.tr(),
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        _buildPhoneField(),
                        SizedBox(height: 30.h),
                        Text(
                          LocaleKeys.otp.tr(),
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        _buildOtpField(context),
                        SizedBox(height: 30.h),
                        _buildVerifyButton(context, state),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPhoneField() {
    return CustomTextField(
      controller: phoneController,
      hintText:LocaleKeys.phoneNumber.tr(),
      keyboardType: TextInputType.phone,
      borderRadius: 12,
      fillColor: Colors.white,
      borderColor: Colors.white,
    );
  }

  Widget _buildOtpField(BuildContext context) {
    return OtpTextField(
      numberOfFields: 6,
      borderColor: Colors.white,
      focusedBorderColor: Colors.white,
      styles: List.generate(
        6,
            (index) => Theme.of(context).textTheme.titleLarge?.copyWith(
          color: Colors.black,
          fontSize: 18.sp,
          fontWeight: FontWeight.w700,
        ),
      ),
      showFieldAsBox: true,
      filled: true,
      fillColor: Colors.white,
      onSubmit: (code) {
        otpCode = code;
      },
    );
  }

  Widget _buildVerifyButton(BuildContext context, BaseState<VerifyOtpEntity> state) {
    return Center(
      child: CustomElevatedButton(
        text: LocaleKeys.ok.tr(),
        onPressed: state.isLoading ? null : () => _verifyOtp(context), // Pass a function reference
        backgroundColor: const Color(0xFFF612567),
        isDisabled: state.isLoading,
      ),
    );
  }

  void _verifyOtp(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      context.read<VerifyOtpBloc>().add(
        VerifyOtpSubmittedEvent(
          phone: phoneController.text,
          otp: otpCode,
        ),
      );
    }
  }

}
