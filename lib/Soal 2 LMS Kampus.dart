import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LmsKampusPage(),
  ));
}

class LmsKampusPage extends StatefulWidget {
  const LmsKampusPage({super.key});

  @override
  State<LmsKampusPage> createState() => _LmsKampusPageState();
}

class _LmsKampusPageState extends State<LmsKampusPage> {
  int _selectedIndex = 0; // 0: Jelajah, 1: Tersimpan
  bool _isLoading = false; // Untuk simulasi layar "Menghubungkan kembali..."
  int _jumlahKelas = 2; // 2 kelas -> 1 kelas -> 0 kelas

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FC),
      body: Column(
        children: [
          // Header Ungu LMS Kampus
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
            decoration: const BoxDecoration(
              color: Color(0xFF5B3CE6),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.school, color: Color(0xFF5B3CE6)),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'LMS Kampus',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Future of Learning',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Konten Utama
          Expanded(
            child: _selectedIndex == 0 ? _buildJelajahTab() : _buildTersimpanTab(),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF5B3CE6),
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Jelajah'),
          BottomNavigationBarItem(
            icon: const Icon(Icons.bookmark),
            label: 'Tersimpan ($_jumlahKelas)',
          ),
        ],
      ),
    );
  }

  // Tab 1: Jelajah (Error Koneksi & Loading)
  Widget _buildJelajahTab() {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.laptop_chromebook, size: 80, color: Color(0xFF5B3CE6)),
            const SizedBox(height: 20),
            const CircularProgressIndicator(color: Color(0xFF5B3CE6)),
            const SizedBox(height: 20),
            const Text(
              'Menghubungkan kembali...',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text('Memuat daftar kelas dari server...', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => setState(() => _isLoading = false),
              child: const Text('Batal'),
            )
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.cloud_off, size: 90, color: Colors.redAccent),
          const SizedBox(height: 16),
          const Text(
            'Tidak dapat memuat\nkelas dari server',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Periksa koneksi internetmu dan coba lagi.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5B3CE6),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => setState(() => _isLoading = true),
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
            ),
          ),
          const SizedBox(height: 12),
          const Text('Kelas tersimpan tetap dapat dibuka.', style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  // Tab 2: Tersimpan (2 Kelas, 1 Kelas, dan Kosong)
  Widget _buildTersimpanTab() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Kelas Tersimpan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Chip(label: Text('$_jumlahKelas kelas')),
            ],
          ),
          const SizedBox(height: 12),

          if (_jumlahKelas == 2) ...[
            // Banner Mode Offline
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF4D6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: const [
                  Icon(Icons.wifi_off, color: Colors.orange),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Mode Offline: Menampilkan informasi kelas dari penyimpanan lokal (SQLite).',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _buildKelasCard('Basis Data', 'Sinta', Icons.storage),
            _buildKelasCard('Pemrograman Flutter', 'Andi', Icons.flutter_dash),
          ] else if (_jumlahKelas == 1) ...[
            _buildKelasCard('Pemrograman Flutter', 'Andi', Icons.flutter_dash),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE3F5EC),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: const [
                  Icon(Icons.cloud_done, color: Colors.green),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Disimpan di perangkat. Informasi kelas favorit tersedia meskipun tanpa internet.',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.inventory_2_outlined, size: 80, color: Color(0xFF5B3CE6)),
                    const SizedBox(height: 16),
                    const Text(
                      'Belum ada kelas tersimpan',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Simpan kelas favorit dari tab Jelajah agar informasinya tersedia secara offline.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () => setState(() => _jumlahKelas = 2),
                      child: const Text('Reset 2 Kelas'),
                    )
                  ],
                ),
              ),
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildKelasCard(String judul, String dosen, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFECE9FC),
          child: Icon(icon, color: const Color(0xFF5B3CE6)),
        ),
        title: Text(judul, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(dosen),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.red),
          onPressed: () {
            setState(() {
              if (_jumlahKelas > 0) _jumlahKelas--;
            });
          },
        ),
      ),
    );
  }
}