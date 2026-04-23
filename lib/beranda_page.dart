import 'package:flutter/material.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final List<Map<String, dynamic>> _anggaran = [
    {'nama': 'Makan',        'digunakan': 30000, 'total': 500000},
    {'nama': 'Transportasi', 'digunakan': 0,     'total': 100000},
    {'nama': 'Hiburan',      'digunakan': 0,     'total': 150000},
    {'nama': 'Kuliah',       'digunakan': 0,     'total': 100000},
  ];

  final List<Map<String, dynamic>> _transaksi = [
    {'nama': 'Makan Siang', 'tanggal': 'Senin, 2/3/26', 'jumlah': -30000},
  ];

  String _rupiah(int amount) {
    final neg = amount < 0;
    final s   = amount.abs().toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return '${neg ? '-' : ''}Rp.$buf';
  }

  String _rupiahShort(int amount) =>
      '${(amount / 1000).toStringAsFixed(0)}rb';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F0),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 18),
                  _buildSaldoCard(),
                  const SizedBox(height: 16),
                  _buildAnggaranCard(),
                  const SizedBox(height: 16),
                  _buildTransaksiCard(),
                ],
              ),
            ),
            Positioned(
              bottom: 16,
              right: 16,
              child: FloatingActionButton(
                onPressed: () {},
                backgroundColor: const Color(0xFF4A4A4A),
                shape: const CircleBorder(),
                elevation: 4,
                child: const Icon(Icons.add, color: Colors.white, size: 28),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hai,',            style: TextStyle(fontSize: 15, color: Colors.black87)),
            Text('(Nama Pengguna)', style: TextStyle(fontSize: 15, color: Colors.black87)),
          ],
        ),
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.grey[400],
          child: const Icon(Icons.person, color: Colors.white, size: 24),
        ),
      ],
    );
  }

  Widget _buildSaldoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Saldo',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Rp.70.000',
              style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _buildSaldoItem('Pemasukan',   'Rp.100.000')),
              const SizedBox(width: 12),
              Expanded(child: _buildSaldoItem('Pengeluaran', 'Rp.30.000')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSaldoItem(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 3),
          Text(value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  Widget _buildAnggaranCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Anggaran Bulan Ini',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              GestureDetector(
                onTap: () {},
                child: const Text('Lihat semua >',
                    style: TextStyle(fontSize: 11, color: Colors.grey)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ..._anggaran.map(
            (item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(item['nama'] as String,
                      style: const TextStyle(fontSize: 13)),
                  Text(
                    '${_rupiahShort(item['digunakan'] as int)} / ${_rupiahShort(item['total'] as int)}',
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransaksiCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Transaksi Terakhir',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              GestureDetector(
                onTap: () {},
                child: const Text('Lihat semua >',
                    style: TextStyle(fontSize: 11, color: Colors.grey)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ..._transaksi.map(
            (t) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t['nama'] as String,
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(t['tanggal'] as String,
                        style: const TextStyle(
                            fontSize: 11, color: Colors.grey)),
                  ],
                ),
                Text(
                  _rupiah(t['jumlah'] as int),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: (t['jumlah'] as int) < 0
                        ? Colors.red[700]
                        : Colors.green[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}