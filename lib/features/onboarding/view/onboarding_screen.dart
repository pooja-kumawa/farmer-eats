import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../auth/view/login_screen.dart';
import '../bloc/onboarding_bloc.dart';
import '../bloc/onboarding_event.dart';
import '../bloc/onboarding_state.dart';
import '../model/onboarding_model.dart';
import 'widgets/onboarding_page.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PageController controller = PageController();
    final size = MediaQuery.of(context).size;

    final pages = [
      OnboardingModel(
        image: 'assets/on_boarding1.jpg',
        title: "Quality",
        description:
        "Sell your farm fresh products directly to \n consumers, cutting out the middleman and \n reducing emissions of the global supply chain",
        color: Colors.green,
      ),
      OnboardingModel(
        image: 'assets/on_boarding2.jpg',
        title: "Convenient",
        description:
        "Our team of delivery drivers will make sure \n your orders are picked up on time and \n promptly delivered to your customers.",
        color: Colors.orange,
      ),
      OnboardingModel(
        image: 'assets/on_boarding3.jpg',
        title: "Local",
        description:
        "We love the earth and know you do too! Join us \n on reducing our local carbon footprint one order at a time",
        color: Colors.amber,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<OnboardingBloc, OnboardingState>(
          builder: (context, state) {
            final currentPage = pages[state.currentIndex];

            return Column(
              children: [
                /// 🔹 SCROLLABLE PART
                Expanded(
                  child: PageView.builder(
                    controller: controller,
                    itemCount: pages.length,
                    onPageChanged: (index) {
                      context
                          .read<OnboardingBloc>()
                          .add(PageChanged(index));
                    },
                    itemBuilder: (_, index) {
                      return OnboardingPage(
                        model: pages[index],
                        size: size,
                        index: index,
                        total: pages.length,
                      );
                    },
                  ),
                ),

                /// 🔻 FIXED BOTTOM
                Padding(
                  padding: EdgeInsets.all(size.width * 0.05),
                  child: Column(
                    children: [
                      /// DOTS
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(pages.length, (index) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.all(4),
                            width: state.currentIndex == index
                                ? size.width * 0.03
                                : size.width * 0.02,
                            height: size.height * 0.01,
                            decoration: BoxDecoration(
                              color: state.currentIndex == index
                                  ? Colors.black
                                  : Colors.grey,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          );
                        }),
                      ),

                      SizedBox(height: size.height * 0.02),

                      /// BUTTON
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: currentPage.color,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                              vertical: size.height * 0.02,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50), // 👈 ellipse shape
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
                      ),TextButton(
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
                            decoration: TextDecoration.underline, // 👈 underline
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}