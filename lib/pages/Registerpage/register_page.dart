import 'package:flutter/material.dart';
import 'package:fluuter_plant_shop/widgets/custom_container.dart';
import 'package:fluuter_plant_shop/widgets/custom_textfield.dart';
import '../../services/api.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/custom_button.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();


    Future<void> registerUser() async {
    if (_formkey.currentState!.validate()) {
      final res = await ApiService.register({
        'name': nameController.text,
        'email': emailController.text,
        'phone': phoneController.text,
        'password': passwordController.text,
      });

      if (!mounted) return; // Ensure widget is still in tree

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(res['message'])));

      if (res['message'] == 'User registered successfully') {
        context.go('/login');
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Plant Shopping '),
        actions: [
          CustomButton(
            label: 'Register',
            onPressed: () => context.go('/register'),
          ),
          CustomButton(label: 'Login', onPressed: () => context.go('/login')),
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
                  label: 'Name',
                  controller: nameController,
                  hintText: 'Enter You Name',
                  decoration: const InputDecoration(),
                  validator: (val) => val!.isEmpty ? 'Enter name' : null,
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  label: 'Email',
                  controller: emailController,
                  hintText: 'Enter you emial',
                  decoration: const InputDecoration(),
                  validator: (val) =>
                      val!.contains('@') ? null : 'Invalid email',
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  label: 'Contact',
                  controller: phoneController,
                  hintText: 'ENter Your Contact No',
                  decoration: const InputDecoration(),
                  validator: (val) => val!.length < 10 ? 'Invalid phone' : null,
                ),
                const SizedBox(height: 10),
                const SizedBox(height: 10),
                CustomTextFormField(
                  label: 'Password',
                  controller: passwordController,
                  hintText: 'Enter password',
                  // obscureText: true,
                  validator: (val) => val!.length < 6 ? 'Min 6 chars' : null,
                  decoration: const InputDecoration(),
                ),
                const SizedBox(height: 10),
                CustomTextFormField(
                  label: 'Confirm Password',
                  controller: confirmPasswordController,
                  hintText: 'Confirm password',
                  obscureText: true,
                  validator: (val) =>
                      val != passwordController.text ? 'Password mismatch' : null,
                  decoration: const InputDecoration(),
                ),
                const SizedBox(height: 20),
                CustomButton(
                  label: 'Register',
                  onPressed: registerUser,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
