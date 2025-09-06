import 'package:flutter/material.dart';
import 'package:fluuter_plant_shop/services/api.dart';
import 'package:fluuter_plant_shop/widgets/custom_button.dart';
import 'package:fluuter_plant_shop/widgets/custom_container.dart';
import 'package:fluuter_plant_shop/widgets/custom_textfield.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> loginUser() async {
    if (_formkey.currentState!.validate()) {
      final res = await ApiService.login(
        emailController.text,
        passwordController.text,
      );

      if (!mounted) return;
      if (res['user'] != null) {
        context.go('/user', extra: res['user']);
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(res['message'])));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Shopping App'),
        actions: [
          TextButton(
            onPressed: () => context.go('/register'),
            child: const Text(
              'Register',
              style: TextStyle(color: Colors.white),
            ),
          ),
          TextButton(
            onPressed: () => context.go('/login'),
            child: const Text('Login', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: Center(
        child: CustomContainer(
          width: 400,
          child: Form(
            key: _formkey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomTextFormField(
                  label: 'Email',
                  controller: emailController,
                  hintText: 'Enter your Email',
                  decoration: const InputDecoration(),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email is required';
                    }
                    if (!value.contains('@')) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  label: 'Password',
                  controller: passwordController,
                  hintText: 'Enter password',
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Password is required';
                    }
                    return null;
                  },
                  decoration: const InputDecoration(),
                ),
                const SizedBox(height: 20),
                CustomButton(
                  label: 'Login',
                   onPressed: loginUser)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
