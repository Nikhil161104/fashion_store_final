import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/app_textstyles.dart';
import '../../utils/app_themes.dart';
import '../../controllers/auth_controller.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';
import '../main_app.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final AuthController _authController = Get.find<AuthController>();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                Text(
                  'Welcome Back!',
                  style: AppTextstyles.h1.copyWith(
                    color: AppThemes.darkGray,
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Sign in to continue shopping.',
                  style: AppTextstyles.bodyLarge.copyWith(
                    color: AppThemes.lightGray,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 40),

                _buildEmailField(),
                const SizedBox(height: 20),

                _buildPasswordField(),
                const SizedBox(height: 12),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Get.to(() => const ForgotPasswordScreen()),
                    child: Text(
                      'Forgot Password?',
                      style: AppTextstyles.buttonSmall.copyWith(
                        color: AppThemes.primaryOrange,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                _buildSignInButton(),
                const SizedBox(height: 20),

                _buildSignUpLink(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------ Email Field ------------------------
  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        hintText: 'Enter Email Here',
        hintStyle: AppTextstyles.bodyMedium.copyWith(
          color: AppThemes.lightGray.withOpacity(0.7),
        ),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppThemes.lightGray.withOpacity(0.3),
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(
            color: AppThemes.primaryOrange,
            width: 2,
          ),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email';
        }
        if (!GetUtils.isEmail(value)) {
          return 'Please enter a valid email';
        }
        return null;
      },
    );
  }

  // ------------------------ Password Field ------------------------
  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      decoration: InputDecoration(
        hintText: 'Password',
        hintStyle: AppTextstyles.bodyMedium.copyWith(
          color: AppThemes.lightGray.withOpacity(0.7),
        ),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppThemes.lightGray.withOpacity(0.3),
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          borderSide: BorderSide(
            color: AppThemes.primaryOrange,
            width: 2,
          ),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_off : Icons.visibility,
            color: AppThemes.lightGray,
          ),
          onPressed: () {
            setState(() => _obscurePassword = !_obscurePassword);
          },
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your password';
        }
        if (value.length < 6) {
          return 'Password must be at least 6 characters';
        }
        return null;
      },
    );
  }

  // ------------------------ Sign In Button ------------------------
  Widget _buildSignInButton() {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: _authController.isLoading.value
              ? null
              : () async {
                  if (_formKey.currentState!.validate()) {
                    bool success = await _authController
                        .signInWithEmailAndPassword(
                      _emailController.text.trim(),
                      _passwordController.text.trim(),
                    );

                    if (success) {
                      Get.snackbar(
                        'Success',
                        'Login successful!',
                        backgroundColor: AppThemes.primaryOrange,
                        colorText: Colors.white,
                        snackPosition: SnackPosition.BOTTOM,
                      );
                      Get.offAll(() => const MainApp());
                    }
                  }
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppThemes.primaryOrange,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: _authController.isLoading.value
              ? const CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                )
              : Text(
                  'Sign In',
                  style: AppTextstyles.buttonLarge.copyWith(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ),
    );
  }

  // ------------------------ Sign Up Link ------------------------
  Widget _buildSignUpLink() {
    return Center(
      child: TextButton(
        onPressed: () => Get.to(() => const RegisterScreen()),
        child: RichText(
          text: TextSpan(
            text: "Don't have an account? ",
            style: AppTextstyles.bodyMedium.copyWith(
              color: AppThemes.lightGray,
              fontSize: 14,
            ),
            children: [
              TextSpan(
                text: 'Sign Up',
                style: AppTextstyles.bodyMedium.copyWith(
                  color: AppThemes.primaryOrange,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
