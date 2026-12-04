import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class RegisterController extends GetxController {
  var FullNameController = TextEditingController();
  var EmailController = TextEditingController();
  var PasswordController = TextEditingController();

  void register() async {
    print('fullname: ${FullNameController.text}');
    print('email: ${EmailController.text}');
    print('password: ${PasswordController.text}');

    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name':
              FullNameController.text, // Diubah dari 'fullname' menjadi 'name'
          'email': EmailController.text,
          'password': PasswordController.text,
        }),
      );

      final responseBody = jsonDecode(response.body);

      // Ubah pengecekan dari 200 menjadi 201 (sesuai status code sukses dari Laravel)
      if (response.statusCode == 201) {
        Get.snackbar(
          "Success",
          "Selamat datang!, " + responseBody["user"]["name"],
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offNamed('/login');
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
