import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/constants/app_shadow.dart';
import 'package:gymify/core/core_component/app_button.dart';
import 'package:gymify/core/core_component/custom_app_bar.dart';
import 'package:gymify/core/core_component/show_snack_bar.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/auth/domain/entities/verify_otp_entity.dart';
import 'package:gymify/modules/auth/presentation/blocs/verify_otp_bloc/verify_otp_bloc.dart';
import 'package:gymify/modules/auth/presentation/routes/login_route.dart';
import 'package:gymify/modules/home/presentation/routes/home_route.dart';

class VerifyCodeScreen extends StatefulWidget {
  final String phone;
  const VerifyCodeScreen({super.key, required this.phone});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final int _fieldCount = 6;
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  List<String> otp = [];
  @override
  void initState() {
    super.initState();
    _controllers = List.generate(_fieldCount, (_) => TextEditingController());
    _focusNodes = List.generate(_fieldCount, (_) => FocusNode());

    final code = _controllers.map((element) => otp.add(element.text)).join();
    print(code);
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    final code = _controllers.map((element) => otp.add(element.text)).join();
    print(code);
    super.didChangeDependencies();
  }

  void _onChanged(String value, int index) {
    if (value.length == 1 && index < _fieldCount - 1) {
      FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
    } else if (value.isEmpty && index > 0) {
      FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<VerifyOtpBloc>(),
      child: Scaffold(
        appBar: CustomAppBar(title: LocaleKeys.verifyOtp.tr()),
        body: BlocConsumer<VerifyOtpBloc, BaseState<VerifyOtpEntity>>(
          listener: _verifyOtpListener,
          builder: (context, state) {
            return Column(
              children: [
                SizedBox(height: 40.h),
                SizedBox(
                  width: 300.w,
                  child: Text(
                    LocaleKeys.checkWhatsappForVerificationCode.tr(),
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: AppColors.grey3,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
                SizedBox(
                  height: 50.h,

                  child: GestureDetector(
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      itemCount: 6,
                      physics: NeverScrollableScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      itemBuilder:
                          (context, index) => Container(
                            margin: EdgeInsets.symmetric(horizontal: 5.h),
                            width: 50.w,
                            height: 50.h,
                            decoration: BoxDecoration(
                              color: AppColors.dropDownColor,
                              borderRadius: BorderRadius.circular(5),
                              boxShadow: [AppShadows.verifyShadow],
                            ),
                            child: TextField(
                              keyboardType: TextInputType.number,
                              controller: _controllers[index],
                              focusNode: _focusNodes[index],

                              textAlign: TextAlign.center,
                              onChanged: (value) => _onChanged(value, index),
                            ),
                          ),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),

                AppButton(
                  isLoading: state.isLoading,
                  width: 342.w,
                  label: LocaleKeys.confirm.tr(),
                  onTap: () {
                    final otpCode = _controllers.map((c) => c.text).join();
                    context.read<VerifyOtpBloc>().add(
                      VerifyOtpEvent(phone: widget.phone, otp: otpCode),
                    );
                  },
                ),
                SizedBox(height: 40.h),
                Text(
                  LocaleKeys.didntReceiveCodeResend.tr(),
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: AppColors.red),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _verifyOtpListener(
    BuildContext context,
    BaseState<VerifyOtpEntity> state,
  ) {
    if (state.isError) {
      showSnackBar(context, state.errorMessage);
    }
    if (state.isSuccess) {
      // showSnackBar(context, state.data!.message);
      context.pushNamed(HomeRoute.name);
    }
  }
}
