import 'package:flutter/material.dart';
import '../../../auth/view/login_screen.dart';
import '../../model/onboarding_model.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingModel model;
  final Size size;
  final int index;
  final int total;

  const OnboardingPage({
    super.key,
    required this.model,
    required this.size,
    required this.index,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        /// 🔹 IMAGE
        SizedBox(
          height: size.height * 0.6,
          width: double.infinity,
          child: Image.asset(
            model.image,
            fit: BoxFit.cover,
          ),
        ),

        /// 🔻 CURVED BOTTOM SHEET
        Positioned(
          top: size.height * 0.55,
          left: 0,
          right: 0,
          child: Container(
            height: size.height * 0.45,
            padding: EdgeInsets.all(size.width * 0.06),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(40),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                )
              ],
            ),
            child: Column(
              children: [
                /// TITLE
                Text(
                  model.title,
                  style: TextStyle(
                    fontSize: size.width * 0.06,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: size.height * 0.015),

                /// DESCRIPTION
                Text(
                  model.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: size.width * 0.04,
                    height: 1.5,
                    color: Colors.grey[700],
                  ),
                ),

                const Spacer(),

                /// DOTS
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(total, (i) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.all(4),
                      width: index == i
                          ? size.width * 0.03
                          : size.width * 0.02,
                      height: size.height * 0.01,
                      decoration: BoxDecoration(
                        color: index == i ? Colors.black : Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    );
                  }),
                ),

                SizedBox(height: size.height * 0.02),

                /// JOIN BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: model.color,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        vertical: size.height * 0.02,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      "Join the movement!",
                      style: TextStyle(
                        fontSize: size.width * 0.045,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                /// LOGIN
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  child: Text(
                    "Login",
                    style: TextStyle(
                      fontSize: size.width * 0.04,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}