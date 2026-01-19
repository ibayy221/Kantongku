import 'package:flutter/material.dart';

class CatatanPengeluaran extends StatefulWidget {
  const CatatanPengeluaran({super.key});

  @override
  State<CatatanPengeluaran> createState() => _CatatanPengeluaranState();
}

class _CatatanPengeluaranState extends State<CatatanPengeluaran> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController jumlahController = TextEditingController();
  String kategoriTerpilih = 'Lainnya';
  DateTime tanggalTerpilih = DateTime.now();

  final List<String> kategoriList = [
    'Makanan',
    'Transportasi',
    'Hiburan',
    'Kesehatan',
    'Belanja',
    'Tagihan',
    'Lainnya',
  ];

  final List<Map<String, dynamic>> dataPengeluaran = [];

  int get total {
    int hasil = 0;
    for (var item in dataPengeluaran) {
      hasil += item['jumlah'] as int;
    }
    return hasil;
  }

  void tambah() {
    if (namaController.text.isEmpty || jumlahController.text.isEmpty) return;

    setState(() {
      dataPengeluaran.add({
        'nama': namaController.text,
        'jumlah': int.parse(jumlahController.text),
        'kategori': kategoriTerpilih,
        'tanggal': tanggalTerpilih,
      });
      dataPengeluaran.sort((a, b) => (b['tanggal'] as DateTime).compareTo(a['tanggal'] as DateTime));
    });

    namaController.clear();
    jumlahController.clear();
    kategoriTerpilih = 'Lainnya';
    tanggalTerpilih = DateTime.now();
  }

  void hapus(int index) {
    setState(() {
      dataPengeluaran.removeAt(index);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pengeluaran berhasil dihapus'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Color _getKategoriWarna(String kategori) {
    switch (kategori) {
      case 'Makanan':
        return Colors.orange;
      case 'Transportasi':
        return Colors.red;
      case 'Hiburan':
        return Colors.purple;
      case 'Kesehatan':
        return Colors.green;
      case 'Belanja':
        return Colors.pink;
      case 'Tagihan':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getKategoriIcon(String kategori) {
    switch (kategori) {
      case 'Makanan':
        return Icons.restaurant;
      case 'Transportasi':
        return Icons.directions_car;
      case 'Hiburan':
        return Icons.movie;
      case 'Kesehatan':
        return Icons.local_hospital;
      case 'Belanja':
        return Icons.shopping_bag;
      case 'Tagihan':
        return Icons.receipt;
      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            /// TOTAL
            Card(
              child: ListTile(
                title: const Text(
                  'Total Pengeluaran1',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: Text(
                  'Rp $total',
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// ICON & TITLE
            if (dataPengeluaran.isEmpty)
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.receipt_long,
                      size: 60,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Catat Pengeluaran',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),

            /// INPUT
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Pengeluaran',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: jumlahController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah (Rp)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: kategoriTerpilih,
              items: kategoriList.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  kategoriTerpilih = newValue!;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: tambah,
                child: const Text('Tambah'),
              ),
            ),

            const SizedBox(height: 12),

            /// LIST
            ...dataPengeluaran.map((item) {
              int index = dataPengeluaran.indexOf(item);
              return Dismissible(
                key: Key(index.toString()),
                onDismissed: (direction) {
                  hapus(index);
                },
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                child: Card(
                  child: ListTile(
                    leading: Icon(
                      _getKategoriIcon(item['kategori']),
                      color: _getKategoriWarna(item['kategori']),
                    ),
                    title: Text(item['nama']),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['tanggal'].toString().substring(0, 16),
                        ),
                        Text(
                          item['kategori'],
                          style: TextStyle(
                            color: _getKategoriWarna(item['kategori']),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    trailing: Text(
                      'Rp ${item['jumlah']}',
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}