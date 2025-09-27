import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce/features/cubit/logic.dart';
import 'package:laza_ecommerce/features/cubit/states.dart';
import 'package:laza_ecommerce/features/cubit/user_cubit.dart';
import 'package:laza_ecommerce/screens/homescreen.dart';
import 'package:laza_ecommerce/screens/signinscreen.dart';
import 'package:laza_ecommerce/widgets/buttttonNavbar';
import 'package:laza_ecommerce/widgets/textformfield.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // 🔹 Reusable animation function
  void navigateWithAnimation(BuildContext context, Widget page,
      {bool replace = false}) {
    final route = PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final offsetAnimation = Tween<Offset>(
          begin: const Offset(0.0, 0.1), // slide slightly from bottom
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        ));

        final fadeAnimation = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        );

        return FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: offsetAnimation,
            child: child,
          ),
        );
      },
    );

    if (replace) {
      Navigator.pushReplacement(context, route);
    } else {
      Navigator.push(context, route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthLoading) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Logging in..."),
              duration: Duration(seconds: 1),
            ),
          );
        } else if (state is AuthAuthenticated) {
          // Update UserCubit with the authenticated user data
          context.read<UserCubit>().loadUser(state.user);
          
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Login Success"),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 1),
            ),
          );

          // 🔹 Navigate with cool animation to Home
          navigateWithAnimation(context, const HomeScreen(), replace: true);
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.redAccent,
              duration: const Duration(seconds: 1),
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Center(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Text(
                        "Welcome",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 40,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "Please enter your data to continue",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 100),
                      CoolTextFormField(
                        controller: emailController,
                        labelText: "Email",
                        hintText: "Enter your email",
                        prefixIcon: Icons.email,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is required";
                          }
                          if (!value.contains("@")) {
                            return "Enter a valid email";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      CoolTextFormField(
                        controller: passwordController,
                        labelText: "Password",
                        hintText: "Enter your password",
                        prefixIcon: Icons.lock,
                        isPassword: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              // 🔹 Navigate with cool animation to SignUp
                              navigateWithAnimation(
                                  context, const Signupscreen());
                            },
                            child: const Text(
                              "Don't have an account?",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Text(
                        "By connecting your account confirm that you agree \n                   with our Terms and Conditions",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          bottomNavigationBar: BottomActionButton(
            text: state is AuthLoading ? "Loading..." : "Login",
            onPressed: () {
              if (state is! AuthLoading) {
                if (_formKey.currentState!.validate()) {
                  context.read<AuthCubit>().signIn(
                        email: emailController.text.trim(),
                        password: passwordController.text.trim(),
                      );
                }
              }
            },
          ),
        );
      },
    );
  }
}
