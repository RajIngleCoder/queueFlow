import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.surface,
      body: Column(
        children: [
          // Header Gradient
          Container(
            height: 200,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xff0058bc), Color(0xff0070eb)],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(left: 28, right: 28, bottom: 28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(Icons.blur_on, color: Colors.white),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'QueueFlow',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Welcome to the Flow',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Experience time differently.',
                      style: TextStyle(
                        fontSize: 12.8,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),

                  // Tabs
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 24),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: theme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => isLogin = true),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: isLogin ? Colors.white : Colors.transparent,
                                borderRadius: BorderRadius.circular(999),
                                boxShadow: isLogin ? [
                                  const BoxShadow(
                                    color: Color(0x0f1b1b1d),
                                    blurRadius: 16,
                                    offset: Offset(0, 2),
                                  )
                                ] : null,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: isLogin ? theme.primary : theme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => isLogin = false),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: !isLogin ? Colors.white : Colors.transparent,
                                borderRadius: BorderRadius.circular(999),
                                boxShadow: !isLogin ? [
                                  const BoxShadow(
                                    color: Color(0x0f1b1b1d),
                                    blurRadius: 16,
                                    offset: Offset(0, 2),
                                  )
                                ] : null,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'Sign Up',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: !isLogin ? theme.primary : theme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Forms
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: isLogin ? _buildLoginForm(theme) : _buildSignupForm(theme),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginForm(ColorScheme theme) {
    return Column(
      key: const ValueKey('login'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInputWrap(
          label: 'Phone Number',
          child: Row(
            children: [
              _buildPhonePrefix(theme),
              const SizedBox(width: 8),
              Expanded(
                child: _buildInput('Enter your number', theme, isNumber: true),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildInputWrap(
          label: 'Verification Code',
          child: _buildInput('6-digit OTP', theme, isNumber: true),
        ),
        const SizedBox(height: 16),
        _buildContinueBtn(theme),
        const SizedBox(height: 16),
        _buildDivider(theme),
        const SizedBox(height: 16),
        _buildGoogleBtn(theme),
        const SizedBox(height: 16),
        Center(
          child: Text(
            'By continuing, you agree to our Privacy Policy & Terms',
            style: TextStyle(
              fontSize: 11.5,
              color: theme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSignupForm(ColorScheme theme) {
    return Column(
      key: const ValueKey('signup'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInputWrap(
          label: 'Full Name',
          child: _buildInput('Raj Sharma', theme),
        ),
        const SizedBox(height: 16),
        _buildInputWrap(
          label: 'Phone Number',
          child: Row(
            children: [
              _buildPhonePrefix(theme),
              const SizedBox(width: 8),
              Expanded(
                child: _buildInput('Enter your number', theme, isNumber: true),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildInputWrap(
          label: 'Verification Code',
          child: _buildInput('6-digit OTP', theme, isNumber: true),
        ),
        const SizedBox(height: 16),
        _buildContinueBtn(theme, label: 'Create Account'),
        const SizedBox(height: 16),
        _buildDivider(theme),
        const SizedBox(height: 16),
        _buildGoogleBtn(theme),
      ],
    );
  }

  Widget _buildInputWrap({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }

  Widget _buildPhonePrefix(ColorScheme theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: theme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '+91 🇮🇳 ▾',
        style: TextStyle(
          fontSize: 14.4,
          fontWeight: FontWeight.w600,
          color: theme.onSurface,
        ),
      ),
    );
  }

  Widget _buildInput(String hint, ColorScheme theme, {bool isNumber = false}) {
    return TextFormField(
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: theme.outline),
        filled: true,
        fillColor: theme.surfaceContainerHigh,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.primary, width: 2),
        ),
      ),
    );
  }

  Widget _buildContinueBtn(ColorScheme theme, {String label = 'Continue'}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.primary,
          foregroundColor: theme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 14),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        ),
        onPressed: () => Navigator.pushReplacementNamed(context, '/main'),
        child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildDivider(ColorScheme theme) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: theme.surfaceContainerHigh)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'OR',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: theme.outline),
          ),
        ),
        Expanded(child: Container(height: 1, color: theme.surfaceContainerHigh)),
      ],
    );
  }

  Widget _buildGoogleBtn(ColorScheme theme) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.g_mobiledata, size: 32),
        label: const Text('Continue with Google', style: TextStyle(fontSize: 14.4)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: theme.onSurface,
          padding: const EdgeInsets.symmetric(vertical: 10),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        ),
        onPressed: () => Navigator.pushReplacementNamed(context, '/main'),
      ),
    );
  }
}
