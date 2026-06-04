import 'package:flutter/material.dart';

import 'package:collectorplus_flutter/core/theme/app_colors.dart';
import 'package:collectorplus_flutter/shared/widgets/custom_text_input.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool isLoading = false;

  Future<void> signUpUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      final userName = userNameController.text.trim();
      final email = emailController.text.trim();
      final password = passwordController.text;
      final confirmPassword = confirmPasswordController.text;

      // 🔥 Your API call here
      debugPrint("Signup:");
      debugPrint(userName);
      debugPrint(email);
      debugPrint(password);
      debugPrint(confirmPassword);

      await Future.delayed(const Duration(seconds: 2));
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    userNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 40),

                  // HEADER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        flex: 6,
                        child: Text(
                          "Create an\nAccount",
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary100,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Image.asset(
                          'assets/images/collector-plus_icon.png',
                          width: 140,
                          height: 140,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // FORM
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        CustomTextInput(
                          controller: userNameController,
                          label: "Username",
                          hintText: "Enter Username",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Username is required";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        CustomTextInput(
                          controller: emailController,
                          label: "Email Address",
                          hintText: "Enter Email Address",
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Email is required";
                            }

                            final emailRegex = RegExp(
                              r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
                            );

                            if (!emailRegex.hasMatch(value)) {
                              return "Invalid email format";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        CustomTextInput(
                          controller: passwordController,
                          label: "Password",
                          hintText: "Enter Password",
                          isPassword: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Password is required";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        CustomTextInput(
                          controller: confirmPasswordController,
                          label: "Confirm Password",
                          hintText: "Enter Confirm Password",
                          isPassword: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Confirm password is required";
                            }

                            if (value != passwordController.text) {
                              return "Passwords do not match";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 30),

                        // SUBMIT BUTTON
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: signUpUser,
                            child: const Text("Submit"),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // NAV TO LOGIN
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Already have an account?"),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/login');
                              },
                              child: const Text("Sign In"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // LOADER
          if (isLoading)
            Container(
              color: Colors.black26,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }
}
