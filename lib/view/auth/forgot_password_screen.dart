import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/app_textstyles.dart';
import '../../utils/app_themes.dart';
import '../../controllers/auth_controller.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final AuthController _authController = Get.find<AuthController>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final spacingLarge = _responsiveSpacing(mediaQuery, factor: 0.05, min: 16, max: 48);
    final spacingMedium = _responsiveSpacing(mediaQuery, factor: 0.03, min: 12, max: 32);
    final spacingSmall = _responsiveSpacing(mediaQuery, factor: 0.015, min: 6, max: 16);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: spacingLarge),
                        // Back Button
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            onPressed: () => Get.back(),
                            icon: const Icon(
                              Icons.arrow_back_ios,
                              color: AppThemes.darkGray,
                            ),
                          ),
                        ),
                        SizedBox(height: spacingMedium),
                        // Title
                        Text(
                          'Reset Password',
                          style: AppTextstyles.h1.copyWith(
                            color: AppThemes.darkGray,
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: spacingSmall),
                        // Subtitle
                        Text(
                          'Enter your email to reset your password.',
                          style: AppTextstyles.bodyLarge.copyWith(
                            color: AppThemes.lightGray,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: spacingLarge),
                        // Email Field
                        _buildEmailField(),
                        SizedBox(height: spacingLarge),
                        // Send Reset Link Button
                        _buildSendResetLinkButton(),
                        const Spacer(),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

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
          borderSide: BorderSide(
            color: AppThemes.lightGray.withOpacity(0.3),
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppThemes.lightGray.withOpacity(0.3),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppThemes.primaryOrange,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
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

  Widget _buildSendResetLinkButton() {
    return Obx(() => SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _authController.isLoading.value
            ? null
            : () async {
                if (_formKey.currentState!.validate()) {
                  bool success = await _authController.sendPasswordResetEmail(
                    _emailController.text,
                  );
                  if (success) {
                    _showEmailSentDialog();
                  }
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppThemes.primaryOrange,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _authController.isLoading.value
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                'Send Reset Link',
                style: AppTextstyles.buttonLarge.copyWith(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    ));
  }

  void _showEmailSentDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title
                Text(
                  'Check Your Email',
                  style: AppTextstyles.h2.copyWith(
                    color: AppThemes.darkGray,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                // Message
                Text(
                  'We have sent password recovery instructions to your email.',
                  style: AppTextstyles.bodyMedium.copyWith(
                    color: AppThemes.lightGray,
                    fontSize: 14,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                // Done Button
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      Get.back(); // Go back to login screen
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppThemes.primaryOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'DONE',
                      style: AppTextstyles.buttonSmall.copyWith(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  double _responsiveSpacing(MediaQueryData mediaQuery, {required double factor, double min = 8, double max = 48}) {
    final base = mediaQuery.size.height * factor;
    return base.clamp(min, max);
  }
}
