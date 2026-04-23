import 'package:flutter/material.dart';

class LaporanPage extends StatefulWidget {
  const LaporanPage({super.key});

  @override
  State<LaporanPage> createState() => _LaporanPageState();
}

class _LaporanPageState extends State<LaporanPage> {
  // ── State ─────────────────────────────────────
  int _selectedPeriod = 0; // 0=Minggu, 1=Bulan, 2=3 Bulan, 3=6 Bulan
  final List<String> _periods = ['Minggu', 'Bulan', '3 Bulan', '6 Bulan'];

  // ── Data per periode ──────────────────────────
  // [label, pemasukan, pengeluaran]
  final Map<int, List<Map<String, dynamic>>> _chartData = {
    0: [ // Minggu: Sen-Min
      {'label': 'Sen', 'masuk': 100000, 'keluar': 30000},
      {'label': 'Sel', 'masuk': 0,      'keluar': 0},
      {'label': 'Rab', 'masuk': 0,      'keluar': 0},
      {'label': 'Kam', 'masuk': 0,      'keluar': 0},
      {'label': 'Jum', 'masuk': 0,      'keluar': 0},
      {'label': 'Sab', 'masuk': 0,      'keluar': 0},
      {'label': 'Min', 'masuk': 0,      'keluar': 0},
    ],
    1: [ // Bulan: Minggu 1-4
      {'label': 'M1', 'masuk': 500000, 'keluar': 200000},
      {'label': 'M2', 'masuk': 300000, 'keluar': 150000},
      {'label': 'M3', 'masuk': 200000, 'keluar': 80000},
      {'label': 'M4', 'masuk': 100000, 'keluar': 30000},
    ],
    2: [ // 3 Bulan
      {'label': 'Jan', 'masuk': 1200000, 'keluar': 800000},
      {'label': 'Feb', 'masuk': 900000,  'keluar': 600000},
      {'label': 'Mar', 'masuk': 700000,  'keluar': 300000},
    ],
    3: [ // 6 Bulan
      {'label': 'Okt', 'masuk': 1000000, 'keluar': 700000},
      {'label': 'Nov', 'masuk': 1100000, 'keluar': 500000},
      {'label': 'Des', 'masuk': 900000,  'keluar': 600000},
      {'label': 'Jan', 'masuk': 1200000, 'keluar': 800000},
      {'label': 'Feb', 'masuk': 900000,  'keluar': 600000},
      {'label': 'Mar', 'masuk': 700000,  'keluar': 300000},
    ],
  };

  // ── Persentase pengeluaran per kategori ───────
  final List<Map<String, dynamic>> _kategori = [
    {'nama': 'Makan',     'persen': 30},
    {'nama': 'Transport', 'persen': 0},
    {'nama': 'Hiburan',   'persen': 0},
    {'nama': 'Kuliah',    'persen': 0},
    {'nama': 'Kesehatan', 'persen': 0},
    {'nama': 'Belanja',   'persen': 0},
    {'nama': 'Lain-lain', 'persen': 0},
  ];

  // ── Helpers ───────────────────────────────────
  List<Map<String, dynamic>> get _currentData => _chartData[_selectedPeriod]!;

  double get _maxVal {
    double max = 1;
    for (final d in _currentData) {
      final m = (d['masuk'] as int).toDouble();
      final k = (d['keluar'] as int).toDouble();
      if (m > max) max = m;
      if (k > max) max = k;
    }
    return max;
  }

  // ── Build ─────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              const Text(
                'Laporan Keuangan',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Period tabs
              _buildPeriodTabs(),
              const SizedBox(height: 16),

              // Chart card
              _buildChartCard(),
              const SizedBox(height: 16),

              // Persentase card
              _buildPersentaseCard(),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // SECTION WIDGETS
  // ─────────────────────────────────────────────

  Widget _buildPeriodTabs() {
    return Row(
      children: List.generate(_periods.length, (i) {
        final active = _selectedPeriod == i;
        return GestureDetector(
          onTap: () => setState(() => _selectedPeriod = i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: active ? const Color(0xFF4A4A4A) : const Color(0xFFEEEEEE),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              _periods[i],
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: active ? Colors.white : Colors.black54,
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildChartCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pemasukan & Pengeluaran',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          // Bar chart
          SizedBox(
            height: 120,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: _currentData.map((d) {
                final masuk  = (d['masuk']  as int).toDouble();
                final keluar = (d['keluar'] as int).toDouble();
                final maxH   = 90.0;
                final mH = masuk  > 0 ? (masuk  / _maxVal * maxH).clamp(4.0, maxH) : 0.0;
                final kH = keluar > 0 ? (keluar / _maxVal * maxH).clamp(4.0, maxH) : 0.0;

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Bars
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // Pemasukan bar
                          if (masuk > 0)
                            Container(
                              width: 10,
                              height: mH,
                              margin: const EdgeInsets.only(right: 2),
                              decoration: BoxDecoration(
                                color: Colors.grey[400],
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(3)),
                              ),
                            ),
                          // Pengeluaran bar
                          if (keluar > 0)
                            Container(
                              width: 10,
                              height: kH,
                              decoration: BoxDecoration(
                                color: Colors.red[700],
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(3)),
                              ),
                            ),
                          // Placeholder bila keduanya 0
                          if (masuk == 0 && keluar == 0)
                            const SizedBox(width: 10, height: 0),
                        ],
                      ),
                      const SizedBox(height: 4),
                      // Label
                      Text(
                        d['label'] as String,
                        style: const TextStyle(fontSize: 10, color: Colors.black54),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 10),
          // Legend
          Row(
            children: [
              _legend(Colors.grey[400]!, 'Pemasukan'),
              const SizedBox(width: 16),
              _legend(Colors.red[700]!, 'Pengeluaran'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54)),
      ],
    );
  }

  Widget _buildPersentaseCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Persentase Pengeluaran',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ..._kategori.asMap().entries.map((entry) {
            final i    = entry.key;
            final item = entry.value;
            return Column(
              children: [
                if (i > 0)
                  Divider(height: 1, color: Colors.grey[300]),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          item['nama'] as String,
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                      Text(
                        '${item['persen']}%',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: (item['persen'] as int) > 0
                              ? Colors.black87
                              : Colors.black45,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}