import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kantongku',
      theme: ThemeData(
        primaryColor: const Color.fromARGB(255, 46, 128, 70),
        textTheme: GoogleFonts.poppinsTextTheme(),
        appBarTheme: AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: const Color.fromARGB(255, 63, 117, 63),
          foregroundColor: Colors.white,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
                color: Color.fromARGB(255, 107, 128, 50), width: 2),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Kantongku - Pencatat Pengeluaran'),
        ),
        body: const CatatanPengeluaran(),
      ),
    );
  }
}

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
      dataPengeluaran.sort((a, b) =>
          (b['tanggal'] as DateTime).compareTo(a['tanggal'] as DateTime));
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
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            /// TOTAL CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 46, 129, 57),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color:
                        const Color.fromARGB(255, 42, 153, 79).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Pengeluaran',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Rp $total',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// ICON & TITLE (hanya saat kosong)
            if (dataPengeluaran.isEmpty)
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 80, 139, 68)
                          .withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.receipt_long,
                      size: 56,
                      color: Color.fromARGB(255, 24, 153, 99),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Catat Pengeluaran',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Mulai catat pengeluaran Anda',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),

            /// INPUT FORM
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Pengeluaran',
                prefixIcon: Icon(Icons.label_outline),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: jumlahController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah (Rp)',
                prefixIcon: Icon(Icons.money),
              ),
            ),
            const SizedBox(height: 12),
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
                prefixIcon: Icon(Icons.category),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: tambah,
                icon: const Icon(Icons.add),
                label: const Text(
                  'Tambah Pengeluaran',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// LIST PENGELUARAN
            if (dataPengeluaran.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Riwayat Pengeluaran',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...dataPengeluaran.map((item) {
                    int index = dataPengeluaran.indexOf(item);
                    return Dismissible(
                      key: Key(index.toString()),
                      onDismissed: (direction) {
                        hapus(index);
                      },
                      background: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey[200]!,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: _getKategoriWarna(item['kategori'])
                                    .withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                _getKategoriIcon(item['kategori']),
                                color: _getKategoriWarna(item['kategori']),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['nama'],
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Text(
                                        item['tanggal']
                                            .toString()
                                            .substring(0, 16),
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _getKategoriWarna(
                                                  item['kategori'])
                                              .withOpacity(0.2),
                                          borderRadius:
                                              BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          item['kategori'],
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: _getKategoriWarna(
                                                item['kategori']),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              'Rp ${item['jumlah']}',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
