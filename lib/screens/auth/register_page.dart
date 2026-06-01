
import 'package:flutter/material.dart';
import 'package:firebase1/screens/auth/widgets/auth_text_field.dart';
import 'package:firebase1/services/auth/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _displayNameController = TextEditingController();
  final _authService = AuthService();
  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _displayNameController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Les mots de passe ne correspondent pas"), backgroundColor: Color(0xFFEF4444)),
      );
      return;
    }

    setState(() => _loading = true);

    final error = await _authService.register(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      displayName: _displayNameController.text.trim(),
    );

    if (!mounted) return;
    setState(() => _loading = false);

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: const Color(0xFFEF4444)),
      );
    } else {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Compte créé avec succès !"), backgroundColor: Colors.green),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const indigo = Color(0xFF4F46E5);
    const indigoLight = Color(0xFFEEF2FF);
    const textPrimary = Color(0xFF111827);
    const textSecondary = Color(0xFF6B7280);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0, iconTheme: const IconThemeData(color: textPrimary)),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 64, height: 64,
                      decoration: BoxDecoration(color: indigoLight, borderRadius: BorderRadius.circular(16)),
                      child: const Icon(Icons.person_add_rounded, size: 36, color: indigo),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('Créer un compte', textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: textPrimary)),
                  const SizedBox(height: 8),
                  const Text('Rejoignez Taskflow', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: textSecondary)),
                  const SizedBox(height: 32),
                  AuthTextField(
                    controller: _emailController,
                    hint: 'votre@email.com',
                    label: 'Adresse email',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Icons.email_outlined,
                    validator: (v) => (v == null || !v.contains('@')) ? 'Email invalide' : null,
                  ),
                  const SizedBox(height: 16),
                  AuthTextField(
                    controller: _displayNameController,
                    hint: 'Votre nom',
                    label: 'Nom d\'affichage',
                    prefixIcon: Icons.person_outline,
                    validator: (v) => v!.isEmpty ? 'Veuillez entrer un nom' : null,
                  ),
                  const SizedBox(height: 16),
                  AuthTextField(
                    controller: _passwordController,
                    hint: '••••••••',
                    label: 'Mot de passe',
                    isPasswordd: true,
                    prefixIcon: Icons.lock_outlined,
                    validator: (v) => (v == null || v.length < 6) ? 'Minimum 6 caractères' : null,
                  ),
                  const SizedBox(height: 16),
                  AuthTextField(
                    controller: _confirmPasswordController,
                    hint: '••••••••',
                    label: 'Confirmer',
                    isPasswordd: true,
                    prefixIcon: Icons.lock_reset_rounded,
                    validator: (v) => v!.isEmpty ? 'Veuillez confirmer' : null,
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _loading ? null : _register,
                      style: ElevatedButton.styleFrom(backgroundColor: indigo, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      child: _loading 
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : const Text('S\'inscrire', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Déjà un compte ?', style: TextStyle(color: textSecondary)),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Se connecter', style: TextStyle(color: indigo, fontWeight: FontWeight.bold)),
                      ),
                    ],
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
