import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class DashboardController extends GetxController {
  final tmp = GetStorage();

  final isLoading = false.obs;
  final token = ''.obs;
  final username = ''.obs;
  final email = ''.obs;

  final totalUser = 0.obs;
  final totalSurat = 0.obs;
  final suratAktif = 0.obs;
  final totalKategori = 0.obs;

  // 0: Home, 1: Produk (Surat), 2: Profile
  final tabIndex = 0.obs;

  void changeTabIndex(int index) {
    tabIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
    token.value = (tmp.read('token') ?? '').toString();
    username.value = (tmp.read('username') ?? 'rania').toString();
    email.value = (tmp.read('email') ?? '').toString();
    dashboard();
  }

  Future<void> dashboard() async {
    final storedToken = (tmp.read('token') ?? '').toString();
    if (storedToken.isEmpty) return;

    final headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $storedToken',
    };

    try {
      isLoading.value = true;

      // 1. Ambil statistik dashboard dari /api/dashboard
      final dashRes = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/dashboard'),
        headers: headers,
      );
      if (dashRes.statusCode == 200) {
        final decoded = json.decode(dashRes.body);
        final data = decoded is Map && decoded['data'] is Map
            ? decoded['data']
            : decoded;
        if (data is Map) {
          totalUser.value =
              int.tryParse(
                (data['total_user'] ?? data['totalUser'] ?? 1).toString(),
              ) ??
              1;
        }
      }

      // 2. Ambil ringkasan data surat dari /api/products
      final prodRes = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/products'),
        headers: headers,
      );
      if (prodRes.statusCode == 200) {
        final decoded = json.decode(prodRes.body);
        final list = decoded is Map && decoded['data'] is List
            ? decoded['data'] as List
            : decoded is List
            ? decoded
            : [];
        totalSurat.value = list.length;
        int aktifCount = 0;
        final kategoriSet = <String>{};
        for (final item in list) {
          if (item is Map) {
            final st = (item['status'] ?? item['condition'] ?? 'Aktif')
                .toString()
                .toLowerCase();
            if (st == 'aktif') aktifCount++;
            final kat = (item['kategori'] ?? 'Umum').toString();
            if (kat.isNotEmpty) kategoriSet.add(kat);
          }
        }
        suratAktif.value = aktifCount;
        totalKategori.value = kategoriSet.length;
      }
    } catch (_) {
      // Abaikan jika offline
    } finally {
      isLoading.value = false;
    }
  }
}
