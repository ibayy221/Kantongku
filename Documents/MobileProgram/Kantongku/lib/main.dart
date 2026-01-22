import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const TabunganApp());
}

class TabunganApp extends StatelessWidget {
  const TabunganApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const HalamanTabungan(),
    );
  }
}

// Model untuk Celengan/Tabungan Goal
class TabunganGoal {
  final String id;
  final String nama;
  final double targetNominal;
  final double setoranAwal;
  final String kategori;
  final DateTime? targetTanggal;
  final DateTime dibuat;
  double tabunganTerkumpul;

  TabunganGoal({
    required this.id,
    required this.nama,
    required this.targetNominal,
    required this.setoranAwal,
    required this.kategori,
    this.targetTanggal,
    required this.dibuat,
    double? tabunganTerkumpul,
  }) : tabunganTerkumpul = tabunganTerkumpul ?? setoranAwal;

  double get persentaseProgress => (tabunganTerkumpul / targetNominal).clamp(0, 1);
  bool get selesai => tabunganTerkumpul >= targetNominal;
  
  String get kategoriIcon {
    switch (kategori) {
      case 'Elektronik':
        return '💻';
      case 'Kendaraan':
        return '🚗';
      case 'Perjalanan':
        return '✈️';
      case 'Pendidikan':
        return '📚';
      case 'Kesehatan':
        return '🏥';
      case 'Dana Darurat':
        return '🆘';
      default:
        return '💰';
    }
  }
}

class HalamanTabungan extends StatefulWidget {
  const HalamanTabungan({super.key});

  @override
  State<HalamanTabungan> createState() => _HalamanTabunganState();
}

class _HalamanTabunganState extends State<HalamanTabungan> {
  late List<TabunganGoal> _tabunganList;

  @override
  void initState() {
    super.initState();
    _tabunganList = [];
  }

  // Helper untuk format rupiah
  String formatRupiah(num nominal) {
    return NumberFormat.currency(locale: 'id', symbol: 'Rp ', decimalDigits: 0).format(nominal);
  }

  void _tambahTabungan() {
    showDialog(
      context: context,
      builder: (context) => _DialogTambahTabungan(
        onTambah: (goal) {
          setState(() {
            _tabunganList.add(goal);
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double totalSaldo = _tabunganList.fold(0, (sum, item) => sum + item.tabunganTerkumpul);
    double totalTarget = _tabunganList.fold(0, (sum, item) => sum + item.targetNominal);

    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        title: const Text('Celengan Tabungan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green[700],
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // --- HEADER SALDO ---
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green[700],
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        const Text('Total Terkumpul', style: TextStyle(color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 6),
                        Text(
                          formatRupiah(totalSaldo),
                          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const Text('Total Target', style: TextStyle(color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 6),
                        Text(
                          formatRupiah(totalTarget),
                          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // --- LABEL CELENGAN SAYA ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Celengan Saya (${_tabunganList.length})', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                TextButton(onPressed: () {}, child: const Text('Lihat Semua')),
              ],
            ),
          ),

          // --- LIST CELENGAN ---
          Expanded(
            child: _tabunganList.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.savings, size: 64, color: Colors.grey[300]),
                        const SizedBox(height: 16),
                        Text(
                          'Belum Ada Celengan',
                          style: TextStyle(fontSize: 18, color: Colors.grey[500], fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Mulai dengan membuat target tabungan pertamamu',
                          style: TextStyle(fontSize: 14, color: Colors.grey[400]),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    itemCount: _tabunganList.length,
                    itemBuilder: (context, index) {
                      final goal = _tabunganList[index];
                      return Card(
                        elevation: 0,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Header dengan kategori dan nama
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Text(
                                          goal.kategoriIcon,
                                          style: const TextStyle(fontSize: 24),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                goal.nama,
                                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              Text(
                                                goal.kategori,
                                                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (goal.selesai)
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.green[100],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        'Selesai',
                                        style: TextStyle(fontSize: 12, color: Colors.green[700], fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 12),

                              // Progress bar
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: goal.persentaseProgress,
                                  minHeight: 8,
                                  backgroundColor: Colors.grey[300],
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    goal.selesai ? Colors.green[700]! : Colors.green[500]!,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Detail nominal dan persentase
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Terkumpul',
                                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                                      ),
                                      Text(
                                        formatRupiah(goal.tabunganTerkumpul),
                                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${(goal.persentaseProgress * 100).toStringAsFixed(0)}%',
                                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
                                      ),
                                      const Text(
                                        'Progress',
                                        style: TextStyle(fontSize: 10, color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        'Target',
                                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                                      ),
                                      Text(
                                        formatRupiah(goal.targetNominal),
                                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              // Target tanggal (jika ada)
                              if (goal.targetTanggal != null) ...[
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Target: ${DateFormat('dd MMM yyyy').format(goal.targetTanggal!)}',
                                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // Tombol Tambah Celengan
      floatingActionButton: FloatingActionButton(
        onPressed: _tambahTabungan,
        backgroundColor: Colors.green[700],
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

// Dialog untuk Tambah Tabungan
class _DialogTambahTabungan extends StatefulWidget {
  final Function(TabunganGoal) onTambah;

  const _DialogTambahTabungan({required this.onTambah});

  @override
  State<_DialogTambahTabungan> createState() => _DialogTambahTabunganState();
}

class _DialogTambahTabunganState extends State<_DialogTambahTabungan> {
  late TextEditingController _namaController;
  late TextEditingController _targetNominalController;
  late TextEditingController _setoranAwalController;
  late TextEditingController _targetTanggalController;

  String _selectedCategory = 'Dana Darurat';
  DateTime? _selectedDate;

  final List<String> _categories = [
    'Elektronik',
    'Kendaraan',
    'Perjalanan',
    'Pendidikan',
    'Kesehatan',
    'Dana Darurat',
  ];

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController();
    _targetNominalController = TextEditingController();
    _setoranAwalController = TextEditingController();
    _targetTanggalController = TextEditingController();
  }

  @override
  void dispose() {
    _namaController.dispose();
    _targetNominalController.dispose();
    _setoranAwalController.dispose();
    _targetTanggalController.dispose();
    super.dispose();
  }

  void _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 1095)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _targetTanggalController.text = DateFormat('dd MMM yyyy').format(picked);
      });
    }
  }

  bool _isFormValid() {
    return _namaController.text.isNotEmpty &&
        _targetNominalController.text.isNotEmpty &&
        _setoranAwalController.text.isNotEmpty;
  }

  void _simpanTabungan() {
    if (!_isFormValid()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harap isi semua field yang wajib')),
      );
      return;
    }

    final goal = TabunganGoal(
      id: DateTime.now().toString(),
      nama: _namaController.text,
      targetNominal: double.parse(_targetNominalController.text),
      setoranAwal: double.parse(_setoranAwalController.text),
      kategori: _selectedCategory,
      targetTanggal: _selectedDate,
      dibuat: DateTime.now(),
      tabunganTerkumpul: double.parse(_setoranAwalController.text),
    );

    widget.onTambah(goal);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tambah Celengan Baru',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Nama Celengan
              TextField(
                controller: _namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Celengan/Tujuan *',
                  hintText: 'Contoh: Beli Laptop, Dana Darurat',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.edit),
                ),
              ),
              const SizedBox(height: 16),

              // Target Nominal
              TextField(
                controller: _targetNominalController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Target Nominal *',
                  hintText: 'Contoh: 10000000',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.attach_money),
                ),
              ),
              const SizedBox(height: 16),

              // Setoran Awal
              TextField(
                controller: _setoranAwalController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Setoran Awal *',
                  hintText: 'Contoh: 500000',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.account_balance_wallet),
                ),
              ),
              const SizedBox(height: 16),

              // Kategori
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: InputDecoration(
                  labelText: 'Kategori Tabungan *',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.category),
                ),
                items: _categories
                    .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                    .toList(),
                onChanged: (value) {
                  setState(() => _selectedCategory = value!);
                },
              ),
              const SizedBox(height: 16),

              // Target Tanggal
              GestureDetector(
                onTap: _selectDate,
                child: TextField(
                  controller: _targetTanggalController,
                  enabled: false,
                  decoration: InputDecoration(
                    labelText: 'Target Tanggal (Opsional)',
                    hintText: 'Pilih tanggal target',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    prefixIcon: const Icon(Icons.calendar_today),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Tombol Aksi
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        side: BorderSide(color: Colors.grey[300]!),
                      ),
                      child: const Text('Batal'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _isFormValid() ? _simpanTabungan : null,
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Simpan'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}