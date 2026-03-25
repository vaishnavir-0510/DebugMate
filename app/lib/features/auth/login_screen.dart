import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../services/api_service.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/gradient_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isLogin = true;

  void _submit() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      }
      return;
    }
    setState(() => _isLoading = true);
    final api = ApiService();
    bool success = false;
    
    if (_isLogin) {
      success = await api.login(_emailController.text, _passwordController.text);
    } else {
      if (_nameController.text.isEmpty) {
        setState(() => _isLoading = false);
        if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Name required')));
        return;
      }
      success = await api.signup(_nameController.text, _emailController.text, _passwordController.text);
    }
    
    setState(() => _isLoading = false);
    
    if (success) {
      if (context.mounted) context.go('/dashboard');
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isLogin ? 'Login Failed. Invalid email or password.' : 'Signup Failed. Email may exist.'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1550439062-609e1531270e?ixlib=rb-4.0.3&auto=format&fit=crop&w=1920&q=80'),
                fit: BoxFit.cover,
                opacity: 0.1,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: GlassCard(
                width: 400,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.bug_report, size: 60, color: Color(0xFF00E5FF))
                        .animate()
                        .scale(delay: 200.ms, duration: 400.ms)
                        .shimmer(delay: 600.ms, color: Colors.white),
                    const SizedBox(height: 16),
                    Text(
                      'DebugMate',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ).animate().fadeIn(delay: 300.ms),
                    const SizedBox(height: 8),
                    Text(
                      _isLogin ? 'Welcome Back!' : 'Create an Account',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.white70,
                          ),
                    ).animate().fadeIn(delay: 400.ms),
                    const SizedBox(height: 32),
                    if (!_isLogin) ...[
                      TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          hintText: 'Full Name',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                      ).animate().slideX(begin: -0.2, end: 0).fadeIn(),
                      const SizedBox(height: 16),
                    ],
                    TextField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        hintText: 'Email',
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                    ).animate().slideX(begin: -0.2, end: 0, delay: 500.ms).fadeIn(delay: 500.ms),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        hintText: 'Password',
                        prefixIcon: Icon(Icons.lock_outline),
                      ),
                    ).animate().slideX(begin: 0.2, end: 0, delay: 600.ms).fadeIn(delay: 600.ms),
                    const SizedBox(height: 32),
                    GradientButton(
                      text: _isLogin ? 'Login' : 'Sign Up',
                      onPressed: _submit,
                      isLoading: _isLoading,
                    ).animate().slideY(begin: 0.2, end: 0, delay: 700.ms).fadeIn(delay: 700.ms),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _isLogin = !_isLogin;
                        });
                      },
                      child: Text(_isLogin ? "Don't have an account? Sign up" : "Already have an account? Login"),
                    ).animate().fadeIn(delay: 800.ms),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
