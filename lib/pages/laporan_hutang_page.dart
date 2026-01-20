import 'package:flutter/material.dart';

// Model data Hutang
class Hutang {
  final String id;
  final String nama;
  final int nominal;
  final DateTime jatuhTempo;

  Hutang({
    required this.id,
    required this.nama,
    required this.nominal,
    required this.jatuhTempo,
  });

  String get formattedNominal {
    return 'Rp ${nominal.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}';
  }

  String get formattedDate {
    return '${jatuhTempo.day} ${_monthName(jatuhTempo.month)} ${jatuhTempo.year}';
  }

  static String _monthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }
}

class LaporanHutangPage extends StatefulWidget {
  const LaporanHutangPage({super.key});

  @override
  State<LaporanHutangPage> createState() => _LaporanHutangPageState();
}

class _LaporanHutangPageState extends State<LaporanHutangPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _summaryAnimationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  List<Hutang> hutangList = [];
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  // Controllers untuk form
  late TextEditingController _namaController;
  late TextEditingController _nominalController;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController();
    _nominalController = TextEditingController();
    _initializeAnimations();
    _loadInitialData();
  }

  void _initializeAnimations() {
    _summaryAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _summaryAnimationController,
        curve: Curves.easeIn,
      ),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, -0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _summaryAnimationController,
            curve: Curves.easeOutCubic,
          ),
        );

    _summaryAnimationController.forward();
  }

  void _loadInitialData() {
    // Data awal dummy
    hutangList = [
      Hutang(
        id: '1',
        nama: 'Bayu',
        nominal: 1500000,
        jatuhTempo: DateTime.now().add(const Duration(days: 5)),
      ),
      Hutang(
        id: '2',
        nama: 'Andi',
        nominal: 2000000,
        jatuhTempo: DateTime.now().add(const Duration(days: 10)),
      ),
      Hutang(
        id: '3',
        nama: 'Siti',
        nominal: 1000000,
        jatuhTempo: DateTime.now().add(const Duration(days: 15)),
      ),
    ];
  }

  int get totalHutang {
    return hutangList.fold(0, (sum, hutang) => sum + hutang.nominal);
  }

  Color _getColorByIndex(int index) {
    const colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
      Colors.teal,
      Colors.amber,
      Colors.pink,
    ];
    return colors[index % colors.length];
  }

  @override
  void dispose() {
    _summaryAnimationController.dispose();
    _namaController.dispose();
    _nominalController.dispose();
    super.dispose();
  }

  void _showAddHutangBottomSheet() {
    _namaController.clear();
    _nominalController.clear();
    _selectedDate = null;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tambah Hutang Baru',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              // Input Nama
              TextField(
                controller: _namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Peminjam',
                  hintText: 'Contoh: Budi Santoso',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Input Nominal
              TextField(
                controller: _nominalController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Nominal Hutang',
                  hintText: 'Contoh: 500000',
                  prefixIcon: const Icon(Icons.money),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Date Picker
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: Text(
                    _selectedDate == null
                        ? 'Pilih Tanggal Jatuh Tempo'
                        : 'Jatuh Tempo: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                  ),
                  trailing: const Icon(Icons.arrow_drop_down),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) {
                      setState(() {
                        _selectedDate = picked;
                      });
                    }
                  },
                ),
              ),
              const SizedBox(height: 24),
              // Tombol Simpan dan Batal
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Batal'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _tambahHutang,
                      child: const Text('Simpan'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _tambahHutang() {
    final nama = _namaController.text.trim();
    final nominal = int.tryParse(_nominalController.text.trim());

    if (nama.isEmpty || nominal == null || _selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mohon isi semua field dengan benar'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final newHutang = Hutang(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nama: nama,
      nominal: nominal,
      jatuhTempo: _selectedDate!,
    );

    setState(() {
      hutangList.insert(0, newHutang);
    });

    _listKey.currentState?.insertItem(
      0,
      duration: const Duration(milliseconds: 500),
    );

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Hutang "$nama" berhasil ditambahkan'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _hapusHutang(int index) {
    final hutang = hutangList[index];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Hutang'),
        content: Text(
          'Hapus hutang kepada ${hutang.nama} sebesar ${hutang.formattedNominal}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                hutangList.removeAt(index);
              });

              _listKey.currentState?.removeItem(
                index,
                (context, animation) => SizeTransition(
                  sizeFactor: animation,
                  child: _buildHutangCard(hutang, index),
                ),
                duration: const Duration(milliseconds: 500),
              );

              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Hutang ${hutang.nama} berhasil dihapus'),
                  backgroundColor: Colors.orange,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan Hutang'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showAddHutangBottomSheet,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Card Ringkasan Total Hutang dengan Animasi
              SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: _buildSummaryCard(),
                ),
              ),
              const SizedBox(height: 32),
              // Daftar Hutang Section
              const Text(
                'Daftar Hutang',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              // AnimatedList untuk daftar hutang
              if (hutangList.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Column(
                      children: [
                        Icon(Icons.inbox, size: 64, color: Colors.grey[300]),
                        const SizedBox(height: 16),
                        Text(
                          'Belum ada hutang',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                AnimatedList(
                  key: _listKey,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  initialItemCount: hutangList.length,
                  itemBuilder: (context, index, animation) {
                    return SlideTransition(
                      position: animation.drive(
                        Tween<Offset>(
                          begin: const Offset(-1, 0),
                          end: Offset.zero,
                        ),
                      ),
                      child: _buildHutangCard(hutangList[index], index),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddHutangBottomSheet,
        backgroundColor: Colors.red,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF6B6B), Color(0xFFEE5A6F)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total Hutang',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Rp ${totalHutang.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => '.')}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(16),
            child: const Icon(Icons.wallet, color: Colors.white, size: 40),
          ),
        ],
      ),
    );
  }

  Widget _buildHutangCard(Hutang hutang, int index) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Hutang kepada ${hutang.nama}')),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _getColorByIndex(index),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    hutang.nama[0].toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Nama dan Jatuh Tempo
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hutang.nama,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Jatuh tempo: ${hutang.formattedDate}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              // Nominal dan Delete Button
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    hutang.formattedNominal,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 4),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => _hapusHutang(index),
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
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
