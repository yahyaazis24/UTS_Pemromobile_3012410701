import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SeminarHomePage(),
  ));
}

// 1. Halaman Utama (Temukan Acara)
class SeminarHomePage extends StatelessWidget {
  const SeminarHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FC),
      body: Column(
        children: [
          // Header Ungu
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
            decoration: const BoxDecoration(
              color: Color(0xFF5B3CE6),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Seminar Kampus', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    Text('Temukan seminar terbaik untukmu', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
                const Icon(Icons.notifications_none, color: Colors.white),
              ],
            ),
          ),

          // Pilihan Tab Seminar / Workshop
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5B3CE6), foregroundColor: Colors.white),
                    onPressed: () {},
                    icon: const Icon(Icons.calendar_today, size: 16),
                    label: const Text('Seminar'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.work_outline, size: 16),
                    label: const Text('Workshop'),
                  ),
                ),
              ],
            ),
          ),

          // Daftar Acara
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                const Text('Temukan Acara', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const Text('Pilih acara yang ingin kamu ikuti', style: TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 12),
                _buildAcaraCard(context, 'Seminar AI untuk Pemula', 'Seminar teknologi dari AI', Icons.computer),
                _buildAcaraCard(context, 'Workshop Flutter', 'Belajar membuat aplikasi', Icons.palette),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAcaraCard(BuildContext context, String judul, String sub, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFECE9FC),
                  child: Icon(icon, color: const Color(0xFF5B3CE6)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(judul, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFE3F5EC), borderRadius: BorderRadius.circular(20)),
                  child: const Text('• Pendaftaran Dibuka', style: TextStyle(color: Colors.green, fontSize: 12)),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const PilihTiketPage()));
                  },
                  child: const Text('Pilih acara >', style: TextStyle(color: Color(0xFF5B3CE6))),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// 2. Langkah 1 dari 2: Pilih Tiket
class PilihTiketPage extends StatelessWidget {
  const PilihTiketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Langkah 1 dari 2'),
        backgroundColor: const Color(0xFF5B3CE6),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pilih Tiket', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text('Periksa acara pilihanmu sebelum melanjutkan', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),

            // Card Acara Dipilih
            Card(
              color: const Color(0xFFECE9FC),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: const ListTile(
                leading: Icon(Icons.laptop_mac, color: Color(0xFF5B3CE6), size: 36),
                title: Text('ACARA DIPILIH', style: TextStyle(fontSize: 11, color: Color(0xFF5B3CE6))),
                subtitle: Text('Seminar AI untuk Pemula', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black)),
              ),
            ),
            const SizedBox(height: 20),

            const Text('Pilih Jenis Tiket', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),

            // Card Tiket Reguler
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: Color(0xFF5B3CE6), width: 1.5),
              ),
              child: ListTile(
                leading: const Icon(Icons.confirmation_number, color: Color(0xFF5B3CE6)),
                title: const Text('Tiket Reguler', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text('Akses mengikuti seminar'),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text('Gratis', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                    Icon(Icons.check_circle, color: Color(0xFF5B3CE6), size: 20),
                  ],
                ),
              ),
            ),
            const Spacer(),

            // Tombol Batal & Lanjut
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
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5B3CE6), foregroundColor: Colors.white),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const PeriksaDataPage()));
                    },
                    child: const Text('Lanjut ->'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// 3. Langkah 2 dari 2: Periksa Data
class PeriksaDataPage extends StatelessWidget {
  const PeriksaDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Langkah 2 dari 2'),
        backgroundColor: const Color(0xFF5B3CE6),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Periksa Data', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text('Pastikan data kamu sudah benar', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),

            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Ringkasan Pendaftaran', style: TextStyle(fontWeight: FontWeight.bold)),
                    Divider(),
                    Text('Acara yang dipilih:', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    Text('Seminar AI untuk Pemula', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    SizedBox(height: 10),
                    Text('Jenis Tiket:', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    Text('Reguler (Gratis)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFE3F5EC), borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: const [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 10),
                  Text('Data sudah diperiksa. Pendaftaran siap dikonfirmasi.'),
                ],
              ),
            ),
            const Spacer(),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Kembali'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5B3CE6), foregroundColor: Colors.white),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const PendaftaranBerhasilPage()));
                    },
                    child: const Text('Daftar ->'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// 4. Halaman Pendaftaran Berhasil
class PendaftaranBerhasilPage extends StatelessWidget {
  const PendaftaranBerhasilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFF1EB980),
                child: Icon(Icons.check, size: 48, color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Text('Pendaftaran Berhasil', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text(
                'Selamat! Pendaftaran seminar kamu telah berhasil diselesaikan.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),

              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: const ListTile(
                  leading: Icon(Icons.event, color: Color(0xFF5B3CE6)),
                  title: Text('ACARA TERDAFTAR', style: TextStyle(fontSize: 11, color: Colors.grey)),
                  subtitle: Text('Seminar AI untuk Pemula', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5B3CE6),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  child: const Text('Ke Beranda'),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFFECE9FC), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: const [
                    Icon(Icons.lightbulb, color: Colors.amber),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Info Penting: Tiket dan informasi acara telah dikirim ke email kamu.',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}