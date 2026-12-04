import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class ProfileController extends GetxController {
  final tmp = GetStorage();

  final isLoading = false.obs;
  final id = ''.obs;
  final name = 'Devi Hilda Supardi'.obs;
  final email = ''.obs;
  final role = 'user'.obs;
  final createdAt = ''.obs;
  final updatedAt = ''.obs;

  // Sesuaikan port/URL backend Laravel kamu
  final String apiUrl = 'http://127.0.0.1:8000/api/user';

  String get initial {
    final trimmed = name.value.trim();
    if (trimmed.isEmpty) return 'D';
    return trimmed[0].toUpperCase();
  }

  @override
  void onInit() {
    super.onInit();
    name.value = tmp.read('username') ?? name.value;
    email.value = tmp.read('email') ?? '';
    fetchUser();
  }

  Future<void> fetchUser() async {
    final bearerToken = tmp.read('token');
    if (bearerToken == null || bearerToken.toString().isEmpty) return;

    try {
      isLoading.value = true;
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $bearerToken',
        },
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final user = decoded is Map && decoded['data'] is Map
            ? decoded['data']
            : decoded is Map && decoded['user'] is Map
            ? decoded['user']
            : decoded;

        if (user is Map) {
          if (user['id'] != null) id.value = user['id'].toString();
          if (user['name'] != null) name.value = user['name'].toString();
          if (user['email'] != null) email.value = user['email'].toString();
          if (user['role'] != null) role.value = user['role'].toString();
          if (user['created_at'] != null) {
            createdAt.value = user['created_at'].toString();
          }
          if (user['updated_at'] != null) {
            updatedAt.value = user['updated_at'].toString();
          }
        }
      }
    } catch (_) {
      // Tetap gunakan data lokal bila server belum menyala
    } finally {
      isLoading.value = false;
    }
  }
}
