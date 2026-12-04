import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

final tmp = GetStorage();

class LoginController extends GetxController {
  var EmailController = TextEditingController();
  var PasswordController = TextEditingController();
  var isLoading = false.obs;

  void login() async {
    isLoading.value = true;

    if (EmailController.text.isEmpty || PasswordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Email dan Password tidak boleh kosong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      isLoading.value = false;
      return;
    }

    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': EmailController.text,
          'password': PasswordController.text,
        }),
      );

      final responseBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        tmp.write('token', responseBody['access_token']);
        tmp.write('username', responseBody['user']['name']);
        tmp.write('email', responseBody['user']['email']);
        Get.snackbar(
          "Success",
          "Selamat Datang, ${responseBody['user']['name']}",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offNamed('/dashboard');
      } else {
        final error = jsonDecode(response.body);
        Get.snackbar(
          'Error',
          'Login Gagal' + error['message'],
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      print(e);
    }
  }
}
