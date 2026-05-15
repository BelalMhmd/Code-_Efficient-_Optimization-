import 'package:flutter/material.dart';
import 'package:project1/reseatpassword.dart';

class VerificationPage extends StatefulWidget {
  const VerificationPage({super.key});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController c1 = TextEditingController();
  final TextEditingController c2 = TextEditingController();
  final TextEditingController c3 = TextEditingController();
  final TextEditingController c4 = TextEditingController();

  final FocusNode f1 = FocusNode();
  final FocusNode f2 = FocusNode();
  final FocusNode f3 = FocusNode();
  final FocusNode f4 = FocusNode();

  @override
  void dispose() {
    c1.dispose();
    c2.dispose();
    c3.dispose();
    c4.dispose();

    f1.dispose();
    f2.dispose();
    f3.dispose();
    f4.dispose();

    super.dispose();
  }

  void verify() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResetPasswordPage(),
        ),
      );
    }
  }

  Widget codeBox({
    required TextEditingController controller,
    required FocusNode current,
    FocusNode? next,
    FocusNode? previous,
  }) {
    return SizedBox(
      width: 60,
      child: TextFormField(
        controller: controller,
        focusNode: current,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,

        onChanged: (value) {
          if (value.isNotEmpty) {
            next?.requestFocus();
          } else {
            previous?.requestFocus();
          }
        },

        validator: (value) {
          if (value == null || value.isEmpty) {
            return "";
          }
          return null;
        },

        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: const Color(0xffF2F2F2),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          errorStyle: const TextStyle(height: 0.01),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                const SizedBox(height: 30),

                Image.asset(
                  "assets/verification-removebg-preview.png",
                  width: double.infinity,
                  height: 350,
                  fit: BoxFit.cover,
                ),

                const SizedBox(height: 15),

                const Text(
                  "Verification",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff0D2B55),
                  ),
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    codeBox(controller: c1, current: f1, next: f2),
                    codeBox(controller: c2, current: f2, next: f3, previous: f1),
                    codeBox(controller: c3, current: f3, next: f4, previous: f2),
                    codeBox(controller: c4, current: f4, previous: f3),
                  ],
                ),

                const SizedBox(height: 25),

                const Text(
                  "Enter the 4-digit code sent to your email to verify your account.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Resend Code",
                  style: TextStyle(
                    color: Color(0xff1B5E9E),
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const Spacer(),

                GestureDetector(
                  onTap: verify,
                  child: Container(
                    height: 60,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(35)),
                      gradient: LinearGradient(
                        colors: [
                          Color(0xff0D2B55),
                          Color(0xffB0007A),
                        ],
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        "Verify",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}