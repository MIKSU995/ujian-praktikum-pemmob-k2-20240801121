import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: HalamanUtama()),
);

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  // 1. Penampung data & controller input (Selalu taruh di atas build!)
  final List<Map<String, dynamic>> daftarItem = [];
  final TextEditingController namaController = TextEditingController();
  final TextEditingController angkaController = TextEditingController();

  // 2. Fungsi Tambah Data (CREATE)
  void tambahData() {
    if (namaController.text.isEmpty || angkaController.text.isEmpty) return;

    setState(() {
      daftarItem.add({
        'nama': namaController.text,
        'nilai': int.tryParse(angkaController.text) ?? 0,
      });
    });

    namaController.clear();
    angkaController.clear();
  }

  // 3. Fungsi Hapus Data (DELETE)
  void hapusData(int index) {
    setState(() {
      daftarItem.removeAt(index);
    });
  }

  // Fungsi Edit Data 
  void ediData(int index, String namaBaru, int nilaiBaru) {
    setState(() {
      daftarItem[index] = {
        'nama': namaBaru,
        'nilai': nilaiBaru,
      };
    });
  };
} 

  // 4. Contoh Kalkulasi Otomatis
  int hitungTotal () {
    int total = 0;
    for (var item in daftarItem) {
      total += item['nilai'] as int;
    }
    return total;
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Studi Kasus Ujian')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Bagian Form Input
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: 'Nama Item'),
            ),
            TextField(
              controller: angkaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Harga / Jumlah'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: tambahData,
              child: const Text('Simpan Data'),
            ),
            const Divider(height: 24),

            // Info Total
            Text(
              'Total Keseluruhan: ${hitungTotal()}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Bagian Daftar Data (READ)
            Expanded(
              child: ListView.builder(
                itemCount: daftarItem.length,
                itemBuilder: (context, index) {
                  final item = daftarItem[index];
                  return Card(
                    child: ListTile(
                      title: Text(item['nama']),
                      subtitle: Text('Nilai: ${item['nilai']}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => hapusData(index),
                     ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}