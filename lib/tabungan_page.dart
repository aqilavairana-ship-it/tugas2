import 'package:flutter/material.dart';

class TabunganPage extends StatefulWidget {
  const TabunganPage({super.key});

  @override
  State<TabunganPage> createState() => _TabunganPageState();
}

class _TabunganPageState extends State<TabunganPage> {
  // ── Data tabungan ─────────────────────────────
  final List<Map<String, dynamic>> _tabungan = [
    {
      'nama'   : 'iPhone 17 pro max',
      'icon'   : Icons.phone_iphone_outlined,
      'terkumpul': 1600000,
      'target' : 30000000,
    },
    {
      'nama'   : 'Liburan',
      'icon'   : Icons.flight_outlined,
      'terkumpul': 100000,
      'target' : 1000000,
    },
    {
      'nama'   : 'Tabungan Uang',
      'icon'   : Icons.attach_money,
      'terkumpul': 1000000,
      'target' : null, // tidak ada target
    },
  ];

  // ── Helpers ───────────────────────────────────
  int get _totalTabungan =>
      _tabungan.fold(0, (sum, t) => sum + (t['terkumpul'] as int));

  String _rupiah(int amount) {
    final s   = amount.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return 'Rp. $buf';
  }

  // ── Build ─────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Text(
                'Tabungan & Target',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: Column(
                  children: [
                    // Total card
                    _buildTotalCard(),
                    const SizedBox(height: 16),

                    // List tabungan
                    ..._tabungan.map((t) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildTabunganCard(t),
                        )),

                    const SizedBox(height: 8),

                    // Tambah target baru
                    _buildTambahButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // SECTION WIDGETS
  // ─────────────────────────────────────────────

  Widget _buildTotalCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Semua Tabungan',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 8),
          Text(
            _rupiah(_totalTabungan),
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabunganCard(Map<String, dynamic> item) {
    final terkumpul = item['terkumpul'] as int;
    final target    = item['target'] as int?;
    final punyaTarget = target != null;
    final persen    = punyaTarget ? (terkumpul / target!).clamp(0.0, 1.0) : null;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row: icon + nama + tombol +
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(item['icon'] as IconData,
                    size: 22, color: Colors.black87),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['nama'] as String,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _rupiah(terkumpul),
                      style: const TextStyle(
                          fontSize: 13, color: Colors.black87),
                    ),
                  ],
                ),
              ),
              // Target nominal (kanan atas)
              if (punyaTarget)
                Text(
                  _rupiah(target!),
                  style: const TextStyle(
                      fontSize: 12, color: Colors.black54),
                ),
              const SizedBox(width: 8),
              // Tombol +
              GestureDetector(
                onTap: () => _showTambahDialog(item),
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: Colors.black87,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add,
                      size: 18, color: Colors.white),
                ),
              ),
            ],
          ),

          // Progress bar (hanya jika ada target)
          if (punyaTarget) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: persen!,
                minHeight: 5,
                backgroundColor: Colors.grey[300],
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.black87),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTambahButton() {
    return GestureDetector(
      onTap: () => _showTambahTargetDialog(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: const Color(0xFFF0F0F0),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Center(
          child: Text(
            'Tambah target baru',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // DIALOGS
  // ─────────────────────────────────────────────

  void _showTambahDialog(Map<String, dynamic> item) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Tambah ke ${item['nama']}'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            hintText: 'Jumlah (Rp)',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
            onPressed: () {
              final jumlah = int.tryParse(controller.text) ?? 0;
              setState(() => item['terkumpul'] =
                  (item['terkumpul'] as int) + jumlah);
              Navigator.pop(ctx);
            },
            child: const Text('Simpan',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showTambahTargetDialog() {
    final namaCtrl   = TextEditingController();
    final targetCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Target Baru'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: namaCtrl,
              decoration: const InputDecoration(
                hintText: 'Nama tabungan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: targetCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Target nominal (Rp)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
            onPressed: () {
              final nama   = namaCtrl.text.trim();
              final target = int.tryParse(targetCtrl.text);
              if (nama.isNotEmpty) {
                setState(() {
                  _tabungan.add({
                    'nama'     : nama,
                    'icon'     : Icons.savings_outlined,
                    'terkumpul': 0,
                    'target'   : target,
                  });
                });
              }
              Navigator.pop(ctx);
            },
            child: const Text('Simpan',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}