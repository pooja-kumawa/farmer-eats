import 'package:flutter/material.dart';

class AuthContainer extends StatelessWidget {
  final Widget child;
  final String image;

  const AuthContainer({
    super.key,
    required this.child,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        /// 🔹 TOP IMAGE
        SizedBox(
          height: size.height * 0.55,
          width: double.infinity,
          child: Image.asset(
            image,
            fit: BoxFit.cover,
          ),
        ),

        /// 🔻 CURVED WHITE SHEET
        Positioned(
          top: size.height * 0.5,
          left: 0,
          right: 0,
          child: Container(
            height: size.height * 0.5,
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
            child: child,
          ),
        ),
      ],
    );
  }
}