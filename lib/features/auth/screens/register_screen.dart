import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nutrition/features/auth/screens/login_screen.dart';
import '../providers/auth_provider.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});
  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;

  void _onSignUp() {
    if (_passwordController.text != _confirmController.text) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Les mots de passe diffèrent")));
      return;
    }
    // Appel du provider pour ajouter l'utilisateur dans Firebase
    ref.read(authStateProvider.notifier).signUp(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    // Écoute des changements d'état (Success/Error)
    ref.listen<AsyncValue<User?>>(authStateProvider, (prev, next) {
      next.whenOrNull(
        data: (user) => user != null ? Navigator.pop(context) : null,
        error: (e, _) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString()))),
      );
    });

    return Scaffold(
      backgroundColor: const Color(0xFFC8E6C9), // Fond vert clair
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Image.asset('assets/logo.png', height: 100), // Logo NutriVision
                          const SizedBox(height: 16),
                          const Text(
                            "Sign up",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1B5E20),
                            ),
                          ),
                          const SizedBox(height: 30),
                          Container(
                            padding: const EdgeInsets.all(25),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(35),
                            ),
                            child: Column(
                              children: [
                                _buildField("Email", _emailController, Icons.email_outlined, false, false, null),
                                const SizedBox(height: 15),
                                _buildField(
                                  "Password",
                                  _passwordController,
                                  Icons.lock_outline,
                                  true,
                                  _passwordVisible,
                                  () => setState(() => _passwordVisible = !_passwordVisible),
                                ),
                                const SizedBox(height: 15),
                                _buildField(
                                  "Confirm password",
                                  _confirmController,
                                  Icons.lock_outline,
                                  true,
                                  _confirmPasswordVisible,
                                  () => setState(() => _confirmPasswordVisible = !_confirmPasswordVisible),
                                ),
                                const SizedBox(height: 25),
                                ElevatedButton(
                                  onPressed: authState.isLoading ? null : _onSignUp,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF1B5E20),
                                    minimumSize: const Size(double.infinity, 55),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                  ),
                                  child: authState.isLoading
                                      ? const CircularProgressIndicator(color: Colors.white)
                                      : const Text("Sign up", style: TextStyle(color: Colors.white)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          TextButton(
                            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen())),
                            child: const Text("Already have an account? Log in here", style: TextStyle(color: Color(0xFF1B5E20))),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController controller,
    IconData icon,
    bool isPass,
    bool isVisible,
    VoidCallback? onToggleVisibility,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          obscureText: isPass && !isVisible,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: const Color(0xFF2E7D32)),
            suffixIcon: isPass
                ? IconButton(
                    icon: Icon(
                      isVisible ? Icons.visibility : Icons.visibility_off,
                      color: const Color(0xFF2E7D32),
                    ),
                    onPressed: onToggleVisibility,
                  )
                : null,
            filled: true,
            fillColor: const Color(0xFFF1F8E9),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }
}