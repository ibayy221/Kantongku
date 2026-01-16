import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const KantongkuApp());
}

class KantongkuApp extends StatelessWidget {
  const KantongkuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kantongku',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const KantongkuHome(),
    );
  }
}

class KantongkuHome extends StatefulWidget {
  const KantongkuHome({super.key});

  @override
  State<KantongkuHome> createState() => _KantongkuHomeState();
}

class _KantongkuHomeState extends State<KantongkuHome> {
  int totalSaldo = 0; // Saldo awal

  void updateSaldo(int nominalBaru) {
    setState(() {
      totalSaldo += nominalBaru;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DashboardPage(totalSaldo: totalSaldo, onSaldoUpdated: updateSaldo);
  }
}

class DashboardPage extends StatelessWidget {
  final int totalSaldo;
  final Function(int) onSaldoUpdated;

  const DashboardPage({
    super.key,
    required this.totalSaldo,
    required this.onSaldoUpdated,
  });

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder & Center digunakan agar tampilan tetap seperti "Aplikasi HP"
    // meskipun dibuka di browser layar lebar (Laptop/PC)
    return Scaffold(
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 480), // Lebar maks hp
          color: Colors.white,
          child: Column(
            children: [
              // 1. BAGIAN HEADER & SALDO (Mirip Dana/Gopay)
              _buildHeaderSection(context),

              // 2. BAGIAN MENU (GRID CARDS)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: GridView.count(
                    crossAxisCount: 2, // 2 Kartu per baris
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1.1, // Agar kartu agak kotak
                    children: [
                      _buildMenuCard(
                        icon: Icons.add_circle_outline,
                        color: Colors.orange,
                        label: "Catat\nPengeluaran",
                      ),
                      _buildMenuCard(
                        icon: Icons.savings_outlined,
                        color: Colors.blue,
                        label: "Target\nTabungan",
                      ),
                      _buildMenuCard(
                        icon: Icons.handshake_outlined,
                        color: Colors.purple,
                        label: "Catat\nHutang Teman",
                      ),
                      _buildMenuCard(
                        icon: Icons.pie_chart_outline,
                        color: Colors.redAccent,
                        label: "Laporan\nBulanan",
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Bagian Atas (Saldo)
  Widget _buildHeaderSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(25, 60, 25, 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF00BFA5), Color(0xFF00897B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Halo, Mahasiswa!",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              Icon(Icons.notifications_none, color: Colors.white),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Total Saldo Aktif",
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          TambahPemasukanPage(onPemasukanAdded: onSaldoUpdated),
                    ),
                  );
                },
                icon: const Icon(Icons.add, size: 18),
                label: const Text("Tambah Pemasukan"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF00BFA5),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            "Rp ${_formatRupiah(totalSaldo)}",
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          // Mini card untuk rincian dompet
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _MiniWalletInfo(label: "Cash", amount: "200rb"),
                _MiniWalletInfo(label: "Dana", amount: "500rb"),
                _MiniWalletInfo(label: "ATM", amount: "550rb"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatRupiah(int nominal) {
    return nominal.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }

  Widget _buildMenuCard({
    required IconData icon,
    required Color color,
    required String label,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 30),
          ),
          const SizedBox(height: 15),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

// Widget Kecil untuk Info Saldo per Dompet
class _MiniWalletInfo extends StatelessWidget {
  final String label;
  final String amount;

  const _MiniWalletInfo({required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          amount,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// Halaman Tambah Pemasukan
class TambahPemasukanPage extends StatefulWidget {
  final Function(int) onPemasukanAdded;

  const TambahPemasukanPage({super.key, required this.onPemasukanAdded});

  @override
  State<TambahPemasukanPage> createState() => _TambahPemasukanPageState();
}

class _TambahPemasukanPageState extends State<TambahPemasukanPage> {
  final TextEditingController _nominalController = TextEditingController();
  final TextEditingController _keteranganController = TextEditingController();

  void _onNominalChanged(String value) {
    String digitsOnly = value.replaceAll(RegExp(r'\D'), '');

    if (digitsOnly.isEmpty) {
      _nominalController.text = '';
      return;
    }

    String formatted = digitsOnly.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );

    _nominalController.value = TextEditingValue(
      text: formatted,
      selection: TextSelection.fromPosition(
        TextPosition(offset: formatted.length),
      ),
    );
  }

  int _getNominalAsInt() {
    String digitsOnly = _nominalController.text.replaceAll(RegExp(r'\D'), '');
    return int.tryParse(digitsOnly) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Tambah Pemasukan",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF00BFA5),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 480),
          color: Colors.white,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Nominal Pemasukan",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _nominalController,
                  keyboardType: TextInputType.number,
                  onChanged: _onNominalChanged,
                  decoration: InputDecoration(
                    hintText: "Masukkan jumlah uang",
                    prefixText: "Rp ",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintStyle: GoogleFonts.poppins(),
                  ),
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(height: 20),
                Text(
                  "Keterangan (Opsional)",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _keteranganController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: "Masukkan keterangan pemasukan",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintStyle: GoogleFonts.poppins(),
                  ),
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      int nominal = _getNominalAsInt();

                      if (nominal == 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Silakan isi nominal terlebih dahulu!",
                              style: GoogleFonts.poppins(),
                            ),
                          ),
                        );
                      } else {
                        widget.onPemasukanAdded(nominal);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Pemasukan Rp ${_nominalController.text} ditambahkan!",
                              style: GoogleFonts.poppins(),
                            ),
                          ),
                        );

                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00BFA5),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: Text(
                      "Simpan Pemasukan",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nominalController.dispose();
    _keteranganController.dispose();
    super.dispose();
  }
}
