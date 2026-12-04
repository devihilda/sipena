import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/login_controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi Controller
    final LoginController controller = Get.put(LoginController());

    return Scaffold(
      appBar: AppBar(title: const Text('Login Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Halaman Login',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 49),
            TextField(
              controller: controller.EmailController,
              decoration: const InputDecoration(labelText: 'Username / Email'),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: controller.PasswordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.login();
              },
              child: const Text('Login'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.login();
                Get.offNamed('/dashboard');
              },
              child: const Text('Ke Dashboard (Masuk)'),
            ),
            TextButton(
              onPressed: () => Get.toNamed('/register'),
              child: const Text('Register'),
            ),
          ],
        ),
      ),
    );
  }
}
