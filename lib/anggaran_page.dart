import 'package:flutter/material.dart';

class AnggaranPage extends StatefulWidget {
  const AnggaranPage({super.key});

  @override
  State<AnggaranPage> createState() => _AnggaranPageState();
}

class _AnggaranPageState extends State<AnggaranPage> {
  // ── State bulan ───────────────────────────────
  int _bulan = 3; // Maret
  int _tahun = 2026;

  // ── Data anggaran ─────────────────────────────
  final List<Map<String, dynamic>> _anggaran = [
    {'label': 'Makan',     'icon': Icons.restaurant_outlined,      'terpakai': 30000,  'total': 500000},
    {'label': 'Transport', 'icon': Icons.directions_bus_outlined,  'terpakai': 0,      'total': 100000},
    {'label': 'Hiburan',   'icon': Icons.movie_outlined,           'terpakai': 0,      'total': 150000},
    {'label': 'Kuliah',    'icon': Icons.school_outlined,          'terpakai': 0,      'total': 100000},
    {'label': 'Kesehatan', 'icon': Icons.monitor_heart_outlined,   'terpakai': 0,      'total': 100000},
    {'label': 'Belanja',   'icon': Icons.shopping_cart_outlined,   'terpakai': 0,      'total': 200000},
    {'label': 'Lain-lain', 'icon': Icons.more_horiz,               'terpakai': 0,      'total': 150000},
  ];

  // ── Helpers ───────────────────────────────────
  int get _totalAnggaran =>
      _anggaran.fold(0, (sum, item) => sum + (item['total'] as int));

  int get _totalTerpakai =>
      _anggaran.fold(0, (sum, item) => sum + (item['terpakai'] as int));

  String _rupiah(int amount) {
    final s   = amount.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return 'Rp. $buf';
  }

  String get _namaBulan {
    const bulanList = [
      '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${bulanList[_bulan]} $_tahun';
  }

  void _prevBulan() {
    setState(() {
      if (_bulan == 1) { _bulan = 12; _tahun--; }
      else { _bulan--; }
    });
  }

  void _nextBulan() {
    setState(() {
      if (_bulan == 12) { _bulan = 1; _tahun++; }
      else { _bulan++; }
    });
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
            // ── Title ──
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Text(
                'Anggaran Bulanan',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            // ── Month Navigator ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildMonthNav(),
            ),
            const SizedBox(height: 16),

            // ── Summary Row ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildSummary(),
            ),
            const SizedBox(height: 16),

            // ── Category List ──
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: _anggaran.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) =>
                    _buildCategoryCard(_anggaran[index]),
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

  Widget _buildMonthNav() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: _prevBulan,
            child: const Icon(Icons.chevron_left, size: 22, color: Colors.black54),
          ),
          Text(
            _namaBulan,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          GestureDetector(
            onTap: _nextBulan,
            child: const Icon(Icons.chevron_right, size: 22, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _buildSummary() {
    return Row(
      children: [
        Expanded(child: _buildSummaryItem('Total Anggaran', _totalAnggaran)),
        const SizedBox(width: 16),
        Expanded(child: _buildSummaryItem('Terpakai', _totalTerpakai)),
      ],
    );
  }

  Widget _buildSummaryItem(String label, int amount) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          _rupiah(amount),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(Map<String, dynamic> item) {
    final terpakai = item['terpakai'] as int;
    final total    = item['total'] as int;
    final persen   = total > 0 ? terpakai / total : 0.0;
    final melebihi = terpakai > total;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Icon
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  item['icon'] as IconData,
                  size: 22,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(width: 12),

              // Label + nominal
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['label'] as String,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${_rupiah(terpakai)} dari ${_rupiah(total)}',
                      style: TextStyle(
                        fontSize: 12,
                        color: melebihi ? Colors.red[700] : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Progress bar
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: persen.clamp(0.0, 1.0),
              minHeight: 6,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                melebihi ? Colors.red : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}