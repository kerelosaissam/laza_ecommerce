import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_ecommerce/features/cubit/logic.dart';
import 'package:laza_ecommerce/features/cubit/states.dart';
import 'package:laza_ecommerce/features/cubit/user_cubit.dart';
import 'package:laza_ecommerce/screens/LoginScreen.dart';
import 'package:laza_ecommerce/widgets/buttttonNavbar';
import 'package:laza_ecommerce/widgets/textformfield.dart';

class Signupscreen extends StatefulWidget {
  const Signupscreen({super.key});

  @override
  State<Signupscreen> createState() => _SignupscreenState();
}

class _SignupscreenState extends State<Signupscreen>
    with TickerProviderStateMixin {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _pulseController;
  late AnimationController _shakeController;

  // Animations
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideFromTop;
  late Animation<Offset> _slideFromBottom;
  late Animation<double> _pulseAnimation;
  late Animation<double> _shakeAnimation;

  // Form field animations
  late List<Animation<Offset>> _formFieldSlides;
  late List<Animation<double>> _formFieldFades;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    // Main controllers
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    // Basic animations
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideFromTop = Tween<Offset>(
      begin: const Offset(0, -1.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
    ));

    _slideFromBottom = Tween<Offset>(
      begin: const Offset(0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeOutBack),
    ));

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _shakeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticInOut),
    );

    // Form field staggered animations - FIXED: Ensure all intervals end <= 1.0
    _formFieldSlides = List.generate(4, (index) {
      return Tween<Offset>(
        begin: Offset(index.isEven ? -1.5 : 1.5, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _slideController,
        curve: Interval(
          0.2 + (index * 0.1), // Reduced increment to prevent exceeding 1.0
          0.6 + (index * 0.1), // Reduced increment to prevent exceeding 1.0
          curve: Curves.easeOutBack,
        ),
      ));
    });

    _formFieldFades = List.generate(4, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _fadeController,
          curve: Interval(
            0.3 + (index * 0.1), // Reduced increment
            0.7 + (index * 0.075), // Reduced increment to prevent exceeding 1.0
            curve: Curves.easeIn,
          ),
        ),
      );
    });
  }

  void _startAnimations() {
    _fadeController.forward();
    _slideController.forward();
    _pulseController.repeat(reverse: true);
  }

  void _triggerShakeAnimation() {
    _shakeController.reset();
    _shakeController.forward();
  }

  void _navigateToLogin() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const Loginscreen(),
        transitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(-1.0, 0.0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOutCubic,
            )),
            child: FadeTransition(
              opacity: animation,
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _pulseController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  Widget _buildAnimatedFormField({
    required int index,
    required Widget child,
  }) {
    return SlideTransition(
      position: _formFieldSlides[index],
      child: FadeTransition(
        opacity: _formFieldFades[index],
        child: AnimatedBuilder(
          animation: _shakeAnimation,
          builder: (context, child) {
            final shakeOffset = index == 0 ? _shakeAnimation.value * 10 : 0.0;
            return Transform.translate(
              offset: Offset(shakeOffset, 0),
              child: child,
            );
          },
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Center(
            child: BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state is AuthAuthenticated) {
                  context.read<UserCubit>().loadUser(state.user);
                  _navigateToLogin();
                } else if (state is AuthError) {
                  _triggerShakeAnimation();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                }
              },
              builder: (context, state) {
                return Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Animated Welcome Text
                      SlideTransition(
                        position: _slideFromTop,
                        child: FadeTransition(
                          opacity: _fadeAnimation,
                          child: AnimatedBuilder(
                            animation: _pulseAnimation,
                            builder: (context, child) {
                              return Transform.scale(
                                scale: _pulseAnimation.value,
                                child: const Text(
                                  "Welcome",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 40,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 5),
                      
                      // Animated Subtitle
                      SlideTransition(
                        position: _slideFromTop,
                        child: FadeTransition(
                          opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                            CurvedAnimation(
                              parent: _fadeController,
                              curve: const Interval(0.2, 1.0, curve: Curves.easeIn),
                            ),
                          ),
                          child: const Text(
                            "Please enter your data to continue",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 100),
          
                      // Animated Form Fields
                      _buildAnimatedFormField(
                        index: 0,
                        child: CoolTextFormField(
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
                      ),
                      
                      const SizedBox(height: 16),
          
                      _buildAnimatedFormField(
                        index: 1,
                        child: CoolTextFormField(
                          controller: usernameController,
                          labelText: "Username",
                          hintText: "Enter your username",
                          prefixIcon: Icons.person,
                          keyboardType: TextInputType.text,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Username is required";
                            }
                            if (value.length < 3) {
                              return "Username must be at least 3 characters";
                            }
                            return null;
                          },
                        ),
                      ),
                      
                      const SizedBox(height: 16),
          
                      _buildAnimatedFormField(
                        index: 2,
                        child: CoolTextFormField(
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
                              return "Password must be at least 6 chars";
                            }
                            return null;
                          },
                        ),
                      ),
                      
                      const SizedBox(height: 16),
          
                      _buildAnimatedFormField(
                        index: 3,
                        child: CoolTextFormField(
                          controller: confirmPasswordController,
                          labelText: "Confirm Password",
                          hintText: "Confirm your password",
                          prefixIcon: Icons.lock,
                          isPassword: true,
                          validator: (value) {
                            if (value != passwordController.text) {
                              return "Passwords do not match";
                            }
                            return null;
                          },
                        ),
                      ),
                      
                      const SizedBox(height: 10),
          
                      // Animated Login Link
                      SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(1.0, 0),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(
                          parent: _slideController,
                          curve: const Interval(0.7, 1.0, curve: Curves.easeOut),
                        )),
                        child: FadeTransition(
                          opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                            CurvedAnimation(
                              parent: _fadeController,
                              curve: const Interval(0.6, 1.0, curve: Curves.easeIn),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () => _navigateToLogin(),
                                child: const Text(
                                  "Already have an account?",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const Spacer(),
          
                      // Animated Terms Text
                      SlideTransition(
                        position: _slideFromBottom,
                        child: FadeTransition(
                          opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                            CurvedAnimation(
                              parent: _fadeController,
                              curve: const Interval(0.8, 1.0, curve: Curves.easeIn),
                            ),
                          ),
                          child: const Text(
                            "By connecting your account confirm that you agree \n                   with our Term and Condition",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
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
      ),
      
      // Animated Bottom Button
      bottomNavigationBar: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          return SlideTransition(
            position: _slideFromBottom,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: BottomActionButton(
                text: state is AuthLoading ? "Creating Account..." : "Sign Up",
                onPressed: state is AuthLoading
                    ? () {}
                    : () {
                        if (_formKey.currentState?.validate() ?? false) {
                          context.read<AuthCubit>().signUp(
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                            username: usernameController.text.trim(),
                          );
                        } else {
                          _triggerShakeAnimation();
                        }
                      },
              ),
            ),
          );
        },
      ),
    );
  }
}