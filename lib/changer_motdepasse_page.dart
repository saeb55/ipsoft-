import 'package:flutter/material.dart';

class ChangerMotDePassePage extends StatefulWidget {
  const ChangerMotDePassePage({super.key});

  @override
  State<ChangerMotDePassePage> createState() => _ChangerMotDePassePageState();
}

class _ChangerMotDePassePageState extends State<ChangerMotDePassePage> {
  final _formKey = GlobalKey<FormState>();

  final _ancienController = TextEditingController();
  final _nouveauController = TextEditingController();
  final _confirmerController = TextEditingController();

  bool _obscureAncien = true;
  bool _obscureNouveau = true;
  bool _obscureConfirmer = true;

  @override
  void dispose() {
    _ancienController.dispose();
    _nouveauController.dispose();
    _confirmerController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      // Ici, tu peux appeler ta logique pour changer le mot de passe
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mot de passe modifié avec succès')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modifier mot de passe'),
        backgroundColor: Colors.blue.shade800,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildPasswordField(
                label: 'Ancien mot de passe',
                controller: _ancienController,
                obscureText: _obscureAncien,
                toggleObscure: () {
                  setState(() {
                    _obscureAncien = !_obscureAncien;
                  });
                },
              ),
              const SizedBox(height: 16),
              _buildPasswordField(
                label: 'Nouveau mot de passe',
                controller: _nouveauController,
                obscureText: _obscureNouveau,
                toggleObscure: () {
                  setState(() {
                    _obscureNouveau = !_obscureNouveau;
                  });
                },
              ),
              const SizedBox(height: 16),
              _buildPasswordField(
                label: 'Confirmer le mot de passe',
                controller: _confirmerController,
                obscureText: _obscureConfirmer,
                toggleObscure: () {
                  setState(() {
                    _obscureConfirmer = !_obscureConfirmer;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Veuillez confirmer le mot de passe';
                  if (value != _nouveauController.text) return 'Les mots de passe ne correspondent pas';
                  return null;
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Modifier'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required String label,
    required TextEditingController controller,
    required bool obscureText,
    required VoidCallback toggleObscure,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator ?? (value) {
        if (value == null || value.isEmpty) {
          return 'Veuillez entrer $label';
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: IconButton(
          icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility),
          onPressed: toggleObscure,
        ),
        border: const OutlineInputBorder(),
      ),
    );
  }
}
