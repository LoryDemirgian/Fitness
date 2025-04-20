import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/base_state.dart';
import '../../domain/entities/forgotpasswordentity.dart';
import '../../domain/repository/forgotpasswordrepository.dart';
import '../blocs/forgotpassword/forgotpassword_bloc.dart';
import '../blocs/forgotpassword/forgotpassword_event.dart';

//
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
          return Scaffold(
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
}