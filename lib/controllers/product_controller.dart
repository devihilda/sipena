import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class ProductController extends GetxController {
  final tmp = GetStorage();

  final isLoading = false.obs;
  final products = [].obs;
  final searchQuery = ''.obs;
  final selectedCategory = 'ALL'.obs;

  final String baseUrl = 'http://127.0.0.1:8000/api/products';

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  List get categories {
    final result = ['ALL'];
    for (final item in products) {
      final kat = (item['kategori'] ?? 'Umum').toString();
      if (kat.isNotEmpty && !result.contains(kat)) {
        result.add(kat);
      }
    }
    return result;
  }

  List get filteredProducts {
    return products.where((item) {
      final q = searchQuery.value.toLowerCase();
      final kode = (item['kode_surat'] ?? '').toString().toLowerCase();
      final jenis = (item['jenis_surat'] ?? '').toString().toLowerCase();
      final penandatangan = (item['penandatangan'] ?? '')
          .toString()
          .toLowerCase();
      final kategori = (item['kategori'] ?? 'Umum').toString();

      final matchSearch =
          q.isEmpty ||
          kode.contains(q) ||
          jenis.contains(q) ||
          penandatangan.contains(q);
      final matchCategory =
          selectedCategory.value == 'ALL' || kategori == selectedCategory.value;

      return matchSearch && matchCategory;
    }).toList();
  }

  Future<void> fetchProducts() async {
    final token = (tmp.read('token') ?? '').toString();
    try {
      isLoading.value = true;
      final response = await http.get(
        Uri.parse(baseUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final rawList = decoded is Map && decoded['data'] is List
            ? decoded['data']
            : decoded is List
            ? decoded
            : [];
        products.assignAll(List.from(rawList));
      }
    } catch (e) {
      debugPrint('Error fetchProducts: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addProduct({
    required String kodeSurat,
    required String jenisSurat,
    required String kategori,
    required String penandatangan,
    required String status,
  }) async {
    final token = (tmp.read('token') ?? '').toString();
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'kode_surat': kodeSurat,
          'jenis_surat': jenisSurat,
          'kategori': kategori.isEmpty ? 'Umum' : kategori,
          'penandatangan': penandatangan,
          'status': status,
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        await fetchProducts();
        Get.snackbar('Berhasil', 'Jenis surat berhasil ditambahkan');
      }
    } catch (e) {
      Get.snackbar('Error', 'Gagal menambah data surat');
    }
  }

  Future<void> updateProduct({
    required dynamic id,
    required String kodeSurat,
    required String jenisSurat,
    required String kategori,
    required String penandatangan,
    required String status,
  }) async {
    final token = (tmp.read('token') ?? '').toString();
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/$id'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'kode_surat': kodeSurat,
          'jenis_surat': jenisSurat,
          'kategori': kategori.isEmpty ? 'Umum' : kategori,
          'penandatangan': penandatangan,
          'status': status,
        }),
      );

      if (response.statusCode == 200) {
        await fetchProducts();
        Get.snackbar('Berhasil', 'Data surat berhasil diperbarui');
      }
    } catch (e) {
      Get.snackbar('Error', 'Gagal memperbarui data surat');
    }
  }

  Future<void> deleteProduct(dynamic id) async {
    final token = (tmp.read('token') ?? '').toString();
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/$id'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        await fetchProducts();
        Get.snackbar('Berhasil', 'Data surat berhasil dihapus');
      }
    } catch (e) {
      Get.snackbar('Error', 'Gagal menghapus data surat');
    }
  }
}
