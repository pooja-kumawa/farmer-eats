import 'package:farmer_eats/features/auth/view/signup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import 'forgot_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();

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
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Login Success")),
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

                    /// TITLE
                    Text(
                      "Welcome back!",
                      style: TextStyle(
                        fontSize: size.width * 0.07,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: size.height * 0.01),

                    /// CREATE ACCOUNT
                    Row(
                      children: [
                        const Text(
                          "New here? ",
                          style: TextStyle(color: Colors.grey),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (_) => const SignupScreen()));
                          },
                          child: const Text(
                            "Create account",
                            style: TextStyle(color: Color(0xFFDB6B5C)),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: size.height * 0.06),

                    /// EMAIL
                    /// EMAIL
                    TextField(
                      controller: email,
                      decoration: InputDecoration(
                        hintText: "Email Address",
                        hintStyle: const TextStyle(color: Colors.grey),
                        prefixIcon: const Icon(Icons.alternate_email),
                        filled: true,
                        fillColor: Colors.grey[200],

                        /// 🔥 SAME HEIGHT CONTROL
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.02),

                    TextField(
                      controller: pass,
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Password",
                        hintStyle: const TextStyle(color: Colors.grey),

                        prefixIcon: const Icon(Icons.lock_outline),

                        filled: true,
                        fillColor: Colors.grey[200],

                        /// ✅ SAME HEIGHT
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),

                        /// 🔥 ALWAYS VISIBLE FORGOT BUTTON
                        suffixIcon: Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => ForgotScreen()),
                              );
                            },
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              minimumSize: Size.zero, // 🔥 IMPORTANT
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              "Forgot?",
                              style: TextStyle(
                                color: Color(0xFFDB6B5C),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),

                        /// 🔥 WIDTH CONTROL (VERY IMPORTANT)
                        suffixIconConstraints: const BoxConstraints(
                          minWidth: 70,
                          maxWidth: 90,
                        ),
                      ),
                    ),
                    SizedBox(height: size.height * 0.04),

                    /// LOGIN BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFDB6B5C),
                          padding: EdgeInsets.symmetric(
                            vertical: size.height * 0.02,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40), // ellipse
                          ),
                        ),
                        onPressed: () {
                          if (email.text.isEmpty || pass.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text("Fill all fields")),
                            );
                            return;
                          }

                          context.read<AuthBloc>().add(
                            LoginEvent(email.text, pass.text),
                          );
                        },
                        child: state is AuthLoading
                            ? const CircularProgressIndicator(
                            color: Colors.white)
                            :  const Text(
                          "Login",
                          style: TextStyle(
                            color: Colors.white, // ✅ EXTRA SAFE
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: size.height * 0.05),

                    /// SOCIAL TEXT
                    const Center(
                      child: Text(
                        "or login with",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),

                    SizedBox(height: size.height * 0.04),

                    /// 🔥 SOCIAL BUTTONS (ELLIPSE + BIG)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        socialBtn("assets/google.png", size),
                        socialBtn("assets/apple.png", size),
                        socialBtn("assets/facebook.png", size),
                      ],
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

  /// 🔥 NEW SOCIAL BUTTON UI
  Widget socialBtn(String path, Size size) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: EdgeInsets.symmetric(
          vertical: size.height * 0.018,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40), // ellipse
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Center(
          child: Image.asset(
            path,
            height: 24,
          ),
        ),
      ),
    );
  }
}