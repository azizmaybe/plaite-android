import 'package:flutter/material.dart';
import 'auth/auth.dart';

enum AuthViewType { login, signUp, forgotPassword }

class AuthContainerView extends StatefulWidget {
  final Function() onAuthenticated;

  const AuthContainerView({super.key, required this.onAuthenticated});

  @override
  State<AuthContainerView> createState() => _AuthContainerViewState();
}

class _AuthContainerViewState extends State<AuthContainerView> {
  AuthViewType _currentView = AuthViewType.login;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: _currentView == AuthViewType.login
                    ? const Offset(-1.0, 0.0)
                    : const Offset(1.0, 0.0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: _buildCurrentView(),
      ),
    );
  }

  Widget _buildCurrentView() {
    switch (_currentView) {
      case AuthViewType.login:
        return LoginScreen(
          key: const ValueKey('login'),
          onShowSignUp: () => setState(() => _currentView = AuthViewType.signUp),
          onShowForgotPassword: () => setState(() => _currentView = AuthViewType.forgotPassword),
          onAuthenticated: widget.onAuthenticated,
        );
      case AuthViewType.signUp:
        return SignUpScreen(
          key: const ValueKey('signUp'),
          onShowLogin: () => setState(() => _currentView = AuthViewType.login),
          onAuthenticated: widget.onAuthenticated,
          onSignUpComplete: () => setState(() => _currentView = AuthViewType.login),
        );
      case AuthViewType.forgotPassword:
        return _buildForgotPassword();
    }
  }

  Widget _buildForgotPassword() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 40),
          IconButton(
            onPressed: () => setState(() => _currentView = AuthViewType.login),
            icon: const Icon(Icons.arrow_back),
            alignment: Alignment.centerLeft,
          ),
          const Text(
            'Forgot Password',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const Text(
            'Enter your email to reset your password',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 32),
          TextField(
            decoration: InputDecoration(
              labelText: 'Email',
              prefixIcon: const Icon(Icons.email),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Password reset link sent to your email')),
              );
              setState(() => _currentView = AuthViewType.login);
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Send Reset Link'),
          ),
        ],
      ),
    );
  }
}
