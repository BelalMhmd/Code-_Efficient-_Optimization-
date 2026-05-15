import 'package:flutter/material.dart';
import 'package:project1/screen2.dart';

class OnBoardingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                "Build & Understand Code\nwith AI",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                ),
              ),
            ),

            Center(
              child: Image.asset(
                "assets/screen1-removebg-preview.png",
                height: 400,
                width: 500,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.grey.shade900
                      : const Color(0xFFF4F4F4),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [

                    Text(
                      "Let AI help you code faster, cleaner,\nand with fewer bugs.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: Theme.of(context).textTheme.bodyLarge!.color,
                      ),
                    ),

                    const SizedBox(height: 50),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            transitionDuration:
                                const Duration(milliseconds: 600),
                            pageBuilder:
                                (context, animation, secondaryAnimation) {
                              return const OnBoarding3();
                            },
                            transitionsBuilder: (context, animation,
                                secondaryAnimation, child) {
                              final fade =
                                  Tween(begin: 0.0, end: 1.0)
                                      .animate(animation);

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
                            horizontal: 45, vertical: 12),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.grey.shade700
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          "Next",
                          style: TextStyle(
                            fontSize: 18,
                            color: Theme.of(context)
                                .textTheme
                                .bodyLarge!
                                .color,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 50),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _indicator(context, true),
                        _indicator(context, false),
                        _indicator(context, false),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _indicator(BuildContext context, bool active) {

    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: active ? 12 : 8,
      height: active ? 12 : 8,
      decoration: BoxDecoration(
        color: active
            ? (isDark ? Colors.white : const Color(0xFF0A2957))
            : Colors.grey,
        shape: BoxShape.circle,
      ),
    );
  }
}