import 'package:flutter/material.dart';
import 'facial_emotion_screen.dart'; // NextScreen ka import

class AuthenticationScreen extends StatefulWidget {
  const AuthenticationScreen({super.key});

  @override
  State<AuthenticationScreen> createState() => _AuthenticationScreenState();
}

class _AuthenticationScreenState extends State<AuthenticationScreen>
    with SingleTickerProviderStateMixin {
  bool isLogin = true;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Error messages for each field
  String? nameError;
  String? emailError;
  String? phoneError;
  String? passwordError;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool validateEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  bool validatePhone(String phone) {
    final phoneRegex = RegExp(r'^\d{10,15}$');
    return phoneRegex.hasMatch(phone);
  }

  bool validatePassword(String password) {
    final lengthCheck = password.length >= 8;
    final letterCheck = RegExp(r'[A-Za-z]').hasMatch(password);
    final numberCheck = RegExp(r'[0-9]').hasMatch(password);
    final symbolCheck = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);
    return lengthCheck && letterCheck && numberCheck && symbolCheck;
  }

  void validateAndSubmit() {
    setState(() {
      // Clear all errors initially
      nameError = null;
      emailError = null;
      phoneError = null;
      passwordError = null;

      bool valid = true;

      if (!isLogin) {
        if (nameController.text.trim().isEmpty) {
          nameError = 'Name is required';
          valid = false;
        }
        if (phoneController.text.trim().isEmpty) {
          phoneError = 'Phone number is required';
          valid = false;
        } else if (!validatePhone(phoneController.text.trim())) {
          phoneError = 'Enter a valid phone number (10-15 digits)';
          valid = false;
        }
      }

      if (emailController.text.trim().isEmpty) {
        emailError = 'Email is required';
        valid = false;
      } else if (!validateEmail(emailController.text.trim())) {
        emailError = 'Enter a valid email';
        valid = false;
      }

      if (passwordController.text.isEmpty) {
        passwordError = 'Password is required';
        valid = false;
      } else if (!validatePassword(passwordController.text)) {
        passwordError =
            'Password must be 8+ chars, include letters, numbers & symbols';
        valid = false;
      }

      if (true
          // valid
          ) {
        if (true
            // isLogin
            ) {
          // Dummy login validation for example
          if (true
              // emailController.text.trim() == 'test@example.com' &&
              //   passwordController.text == 'Test@1234'

              ) {
            // Login success
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Logging in...')));

            Future.delayed(const Duration(milliseconds: 500), () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const FacialEmotionScreen()),
              );
            });
          } else {
            // Account not found / wrong credentials
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Account not found or wrong credentials.'),
                backgroundColor: Colors.red,
              ),
            );
          }
        } else {
          // Sign up success
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Creating account...')));

          Future.delayed(const Duration(milliseconds: 500), () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const FacialEmotionScreen()),
            );
          });
        }
      }
    });
  }

  Widget errorText(String? error) {
    if (error == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 5, left: 5),
      child: Text(
        error,
        style: const TextStyle(color: Colors.red, fontSize: 13),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock_outline, size: 70, color: Colors.teal[400]),
                  const SizedBox(height: 20),
                  Text(
                    isLogin ? 'Welcome Back 👋' : 'Create Your Account 🎉',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal[900],
                    ),
                  ),
                  const SizedBox(height: 30),
                  if (!isLogin) ...[
                    TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: 'Name',
                        prefixIcon: const Icon(Icons.person),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      keyboardType: TextInputType.name,
                    ),
                    errorText(nameError),
                    const SizedBox(height: 15),
                  ],
                  if (!isLogin) ...[
                    TextField(
                      controller: phoneController,
                      decoration: InputDecoration(
                        labelText: 'Phone Number',
                        prefixIcon: const Icon(Icons.phone),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                    errorText(phoneError),
                    const SizedBox(height: 15),
                  ],
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: const Icon(Icons.email),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  errorText(emailError),
                  const SizedBox(height: 15),
                  TextField(
                    controller: passwordController,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    obscureText: true,
                  ),
                  errorText(passwordError),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    onPressed: validateAndSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF008080),
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 10,
                    ),
                    child: Text(
                      isLogin ? 'Login' : 'Sign Up',
                      style: const TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isLogin = !isLogin;

                        // Clear errors and fields on switch
                        nameError = null;
                        emailError = null;
                        phoneError = null;
                        passwordError = null;
                        nameController.clear();
                        emailController.clear();
                        phoneController.clear();
                        passwordController.clear();
                      });
                    },
                    child: Text(
                      isLogin
                          ? "Don't have an account? Sign Up"
                          : "Already have an account? Login",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.teal,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
