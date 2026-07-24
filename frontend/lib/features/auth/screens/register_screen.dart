import 'package:flutter/material.dart';

import '../../../shared/widgets/custom_form_field.dart';

import '../../../shared/widgets/primary_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();

  final TextEditingController _displayNameController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _displayNameController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  void _register() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration validation passed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomFormField(
                controller: _usernameController,
                hintText: 'Username',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter username';
                  }

                  if (value.length < 3) {
                    return 'Username must be at least 3 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              CustomFormField(
                controller: _displayNameController,
                hintText: 'Display Name',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter display name';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              CustomFormField(
                controller: _passwordController,
                hintText: 'Password',
                obscureText: true,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter password';
                  }

                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 24),

              PrimaryButton(text: 'Register', onPressed: _register),
            ],
          ),
        ),
      ),
    );
  }
}
