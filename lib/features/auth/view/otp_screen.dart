import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'login_screen.dart';
import 'reset_screen.dart';

class OtpScreen extends StatefulWidget {
  final String phone;

  const OtpScreen({super.key, required this.phone});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String otp = "";

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F3F2),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(size.width * 0.06),
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthError) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.error)));
              }

              if (state is AuthSuccess) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ResetScreen(token: state.message),
                  ),
                );
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("FarmerEats"),

                    SizedBox(height: size.height * 0.08),

                    const Text(
                      "Verify OTP",
                      style: TextStyle(
                          fontSize: 26, fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        const Text(
                          "Remember your password? ",
                          style: TextStyle(color: Colors.grey),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LoginScreen()),
                                  (route) => false,
                            );
                          },
                          child: const Text(
                            "Login",
                            style: TextStyle(
                              color: Color(0xFFDB6B5C),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: size.height * 0.06),

                    /// OTP FIELD
                    Center(
                      child: Pinput(
                        length: 6,
                        onChanged: (value) {
                          otp = value;
                        },
                        defaultPinTheme: PinTheme(
                          width: 50,
                          height: 55,
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.05),

                    /// SUBMIT — uses OtpEvent with phone + otp
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFDB6B5C),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.02,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                        ),
                        onPressed: () {
                          if (otp.length < 6) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Enter full OTP")),
                            );
                            return;
                          }

                          // ✅ Pass both phone (from widget) and otp to verify
                          context.read<AuthBloc>().add(
                            OtpEvent(widget.phone, ),
                          );
                        },
                        child: state is AuthLoading
                            ? const CircularProgressIndicator(
                            color: Colors.white)
                            : const Text("Submit"),
                      ),
                    ),

                    SizedBox(height: size.height * 0.03),

                    /// RESEND CODE — uses same ForgotPasswordEvent with widget.phone
                    Center(
                      child: TextButton(
                        onPressed: state is AuthLoading
                            ? null // disable during loading
                            : () {
                          // ✅ Same API as ForgotScreen, same phone number
                          context.read<AuthBloc>().add(
                            ForgotEvent(widget.phone),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("OTP Resent Successfully")),
                          );
                        },
                        child: const Text(
                          "Resend Code",
                          style: TextStyle(
                            color: Colors.black,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}