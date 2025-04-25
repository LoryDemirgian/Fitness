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
// import '../blocs/register/signup_event.dart' show SignUpButtonTappedEvent;
import '../components/appscaffold.dart';
import '../components/dropdown.dart';
import '../components/auth_text_form_field.dart';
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
      child: BlocListener<SignUpBloc, BaseState<void>>(
        listener: _testListener,
        child: AppImage(
          image: ImagesPaths.image,
          child: ListView(
            children: [
              ////////////////
              ///
              ///
              ///
              ///
              ///
              ///
              ///
              Align(
                alignment: Alignment.bottomCenter,
                child: BottomNavigationBar(items: []),
              ),
            ],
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

  void _testListener(BuildContext context, BaseState<void> state) {
    if (state.isError) {
      final errorMessage =
          state.errorMessage?.contains('email') ?? false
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
