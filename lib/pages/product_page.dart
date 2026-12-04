import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/product_controller.dart';

class ProductPage extends StatelessWidget {
  ProductPage({super.key});

  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: SafeArea(
        child: Obx(() {
          final items = controller.filteredProducts;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header Manajemen Surat
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0F172A), Color(0xFF1E3A5F)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Manajemen Surat',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'SIPENA - Pengadilan Negeri Banjar Kelas II',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFFA7F3D0),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: controller.fetchProducts,
                            icon: const Icon(
                              Icons.refresh,
                              color: Colors.white,
                            ),
                            tooltip: 'Muat ulang data',
                          ),
                          const SizedBox(width: 4),
                          ElevatedButton.icon(
                            onPressed: () => _showFormDialog(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF10B981),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text(
                              'Tambah Jenis Surat',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Container Pencarian & Tabel Full Satu Layar
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          SizedBox(
                            width: 320,
                            child: TextField(
                              onChanged: (val) =>
                                  controller.searchQuery.value = val,
                              decoration: InputDecoration(
                                hintText: 'Cari kode atau jenis surat...',
                                hintStyle: const TextStyle(fontSize: 13),
                                prefixIcon: const Icon(Icons.search, size: 18),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          DropdownButtonHideUnderline(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: DropdownButton(
                                value: controller.selectedCategory.value,
                                items: controller.categories.map((cat) {
                                  final label = cat.toString();
                                  return DropdownMenuItem(
                                    value: label,
                                    child: Text(
                                      label == 'ALL'
                                          ? 'Filter : Semua Kategori Surat'
                                          : label,
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    controller.selectedCategory.value = val
                                        .toString();
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),
                      Text(
                        'Total Jenis Surat: ${items.length}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(height: 14),

                      if (controller.isLoading.value)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(24),
                            child: CircularProgressIndicator(
                              color: Color(0xFF10B981),
                            ),
                          ),
                        )
                      else if (items.isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(24),
                            child: Text(
                              'Data surat belum tersedia',
                              style: TextStyle(
                                color: Colors.grey,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        )
                      else
                        LayoutBuilder(
                          builder: (context, constraints) {
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  minWidth: constraints.maxWidth,
                                ),
                                child: DataTable(
                                  columnSpacing: 28,
                                  headingRowColor: WidgetStateProperty.all(
                                    const Color(0xFF0F172A),
                                  ),
                                  headingTextStyle: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                  columns: const [
                                    DataColumn(label: Text('No')),
                                    DataColumn(label: Text('Kode Surat')),
                                    DataColumn(label: Text('Jenis Surat')),
                                    DataColumn(label: Text('Penandatangan')),
                                    DataColumn(label: Text('Status')),
                                    DataColumn(label: Text('Aksi')),
                                  ],
                                  rows: List.generate(items.length, (index) {
                                    final item = items[index];
                                    final kode = _val(
                                      item['kode_surat'],
                                      item['category'],
                                    );
                                    final jenis = _val(
                                      item['jenis_surat'],
                                      item['item_name'],
                                    );
                                    final penanda = _val(
                                      item['penandatangan'],
                                      item['description'],
                                    );
                                    final status = _val(
                                      item['status'],
                                      item['condition'],
                                      fallback: 'Aktif',
                                    );
                                    final isAktif =
                                        status.toLowerCase() == 'aktif';

                                    return DataRow(
                                      color: WidgetStateProperty.all(
                                        index.isEven
                                            ? Colors.white
                                            : const Color(0xFFF8FAFC),
                                      ),
                                      cells: [
                                        DataCell(Text('${index + 1}')),
                                        DataCell(
                                          Text(
                                            kode,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF0F172A),
                                            ),
                                          ),
                                        ),
                                        DataCell(Text(jenis)),
                                        DataCell(Text(penanda)),
                                        DataCell(
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isAktif
                                                  ? const Color(0xFF10B981)
                                                  : Colors.grey,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            child: Text(
                                              status,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        ),
                                        DataCell(
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              _actionButton(
                                                label: 'Detail',
                                                color: const Color(0xFF1E3A8A),
                                                onTap: () => _showDetailDialog(
                                                  context,
                                                  item,
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              _actionButton(
                                                label: 'Edit',
                                                color: const Color(0xFFF59E0B),
                                                onTap: () => _showFormDialog(
                                                  context,
                                                  existing: item,
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              _actionButton(
                                                label: 'Hapus',
                                                color: const Color(0xFFE11D48),
                                                onTap: () => _confirmDelete(
                                                  context,
                                                  item,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                ),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  String _val(dynamic primary, dynamic secondary, {String fallback = '-'}) {
    final p = (primary ?? '').toString().trim();
    if (p.isNotEmpty) return p;
    final s = (secondary ?? '').toString().trim();
    if (s.isNotEmpty) return s;
    return fallback;
  }

  Widget _actionButton({
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  void _showDetailDialog(BuildContext context, dynamic item) {
    final kode = _val(item['kode_surat'], item['category']);
    final jenis = _val(item['jenis_surat'], item['item_name']);
    final penanda = _val(item['penandatangan'], item['description']);
    final status = _val(item['status'], item['condition'], fallback: 'Aktif');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(jenis),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kode Surat: $kode'),
            const SizedBox(height: 6),
            Text('Kategori: ${item['kategori'] ?? 'Umum'}'),
            const SizedBox(height: 6),
            Text('Penandatangan: $penanda'),
            const SizedBox(height: 6),
            Text('Status: $status'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showFormDialog(BuildContext context, {dynamic existing}) {
    final kodeC = TextEditingController(
      text: existing != null
          ? _val(existing['kode_surat'], existing['category'], fallback: '')
          : '',
    );
    final jenisC = TextEditingController(
      text: existing != null
          ? _val(existing['jenis_surat'], existing['item_name'], fallback: '')
          : '',
    );
    final kategoriC = TextEditingController(
      text: existing != null
          ? (existing['kategori'] ?? 'Kepegawaian').toString()
          : 'Kepegawaian',
    );
    final penandaC = TextEditingController(
      text: existing != null
          ? _val(
              existing['penandatangan'],
              existing['description'],
              fallback: '',
            )
          : '',
    );
    String statusVal = existing != null
        ? _val(existing['status'], existing['condition'], fallback: 'Aktif')
        : 'Aktif';

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(
            existing == null ? 'Tambah Jenis Surat' : 'Edit Jenis Surat',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: kodeC,
                  decoration: const InputDecoration(labelText: 'Kode Surat'),
                ),
                TextField(
                  controller: jenisC,
                  decoration: const InputDecoration(labelText: 'Jenis Surat'),
                ),
                TextField(
                  controller: kategoriC,
                  decoration: const InputDecoration(
                    labelText: 'Kategori Surat',
                  ),
                ),
                TextField(
                  controller: penandaC,
                  decoration: const InputDecoration(labelText: 'Penandatangan'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField(
                  initialValue: statusVal,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: const [
                    DropdownMenuItem(value: 'Aktif', child: Text('Aktif')),
                    DropdownMenuItem(
                      value: 'Tidak Aktif',
                      child: Text('Tidak Aktif'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => statusVal = v.toString());
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (jenisC.text.trim().isEmpty) return;
                Navigator.pop(ctx);
                if (existing == null) {
                  controller.addProduct(
                    kodeSurat: kodeC.text.trim(),
                    jenisSurat: jenisC.text.trim(),
                    kategori: kategoriC.text.trim(),
                    penandatangan: penandaC.text.trim(),
                    status: statusVal,
                  );
                } else {
                  controller.updateProduct(
                    id: existing['id'],
                    kodeSurat: kodeC.text.trim(),
                    jenisSurat: jenisC.text.trim(),
                    kategori: kategoriC.text.trim(),
                    penandatangan: penandaC.text.trim(),
                    status: statusVal,
                  );
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, dynamic item) {
    final jenis = _val(item['jenis_surat'], item['item_name']);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Data'),
        content: Text('Hapus data surat "$jenis"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              controller.deleteProduct(item['id']);
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
