import 'package:flutter/material.dart';
import 'package:project1/singup.dart';

class OnboardingFour extends StatelessWidget {
  const OnboardingFour({super.key});

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: Column(
          children: [

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "AI helps you find and fix bugs",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : const Color(0xff0d1b3e),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Image.asset(
                  "assets/screen3-removebg-preview.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 5),

            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 0,
              ),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF1E1E1E)
                    : const Color(0xFFF4F4F4),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Text(
                    "Paste your code and let AI detect errors and suggest clean fixes.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isDark ? Colors.grey[300] : const Color(0xff0d1b3e),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  const SizedBox(height: 25),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          transitionDuration:
                              const Duration(milliseconds: 600),
                          pageBuilder: (context, animation, secondaryAnimation) {
                            return const SignUpScreen();
                          },
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) {
                            final fade =
                                Tween(begin: 0.0, end: 1.0).animate(animation);

                            final slide = Tween(
                              begin: const Offset(0.3, 0),
                              end: Offset.zero,
                            ).animate(animation);

                            return FadeTransition(
                              opacity: fade,
                              child: SlideTransition(
                                position: slide,
                                child: child,
                              ),
                            );
                          },
                        ),
                      );
                    },

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 50, vertical: 14),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.grey.shade800
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        "Next",
                        style: TextStyle(
                          fontSize: 18,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _dot(false, isDark),
                      _dot(false, isDark),
                      _dot(true, isDark),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _dot(bool active, bool isDark) {
    return Container(
      width: 10,
      height: 10,
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active
            ? (isDark ? Colors.white : const Color(0xff0d1b3e))
            : (isDark ? Colors.grey : const Color(0xffdfe2e7)),
      ),
    );
  }
}