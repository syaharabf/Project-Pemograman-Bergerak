import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';

import 'detail_sholat_page.dart';

void main() {
  runApp(const SakinahApp());
}

class SakinahApp extends StatelessWidget {
  const SakinahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sakinah App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        scaffoldBackgroundColor: const Color(0xFFF6F8F7),
        useMaterial3: true,
      ),
      home: const SakinahHome(),
    );
  }
}

class SholatItem {
  final String nama;
  final String jadwal;
  bool selesai;
  String statusWaktu;
  String cara;
  String lokasi;
  bool rawatib;
  String catatan;

  SholatItem({
    required this.nama,
    required this.jadwal,
    this.selesai = false,
    this.statusWaktu = 'Tepat Waktu',
    this.cara = 'Sendiri',
    this.lokasi = 'Rumah',
    this.rawatib = false,
    this.catatan = '',
  });

  Map<String, dynamic> toJson() => {
        'selesai': selesai,
        'statusWaktu': statusWaktu,
        'cara': cara,
        'lokasi': lokasi,
        'rawatib': rawatib,
        'catatan': catatan,
      };
}

class SunnahItem {
  final String id;
  final String nama;
  final String target;
  bool selesai;

  SunnahItem({
    required this.id,
    required this.nama,
    required this.target,
    this.selesai = false,
  });

  Map<String, dynamic> toJson() => {'selesai': selesai};
}

class SakinahHome extends StatefulWidget {
  const SakinahHome({super.key});

  @override
  State<SakinahHome> createState() => _SakinahHomeState();
}

class _SakinahHomeState extends State<SakinahHome> {
  static const _primary = Color(0xFF0F766E);

  int _tab = 0;
  String _lokasiAcuan = 'Madiun (Manual)';
  late String _tanggalKey;

  final List<SholatItem> _sholat = [
    SholatItem(nama: 'Subuh', jadwal: '04:22'),
    SholatItem(nama: 'Dzuhur', jadwal: '11:45'),
    SholatItem(nama: 'Ashar', jadwal: '15:02'),
    SholatItem(nama: 'Maghrib', jadwal: '17:58'),
    SholatItem(nama: 'Isya', jadwal: '19:09'),
  ];

  final List<SunnahItem> _sunnah = [
    SunnahItem(id: 'tilawah', nama: 'Tilawah Al-Quran', target: 'Target harian (juz/lembar)'),
    SunnahItem(id: 'dhuha', nama: 'Sholat Dhuha', target: 'Sunnah pagi'),
    SunnahItem(id: 'rawatib', nama: 'Sholat Rawatib', target: 'Qobliyah / Ba\'diyah'),
    SunnahItem(id: 'puasa', nama: 'Puasa Sunnah', target: 'Senin-Kamis / Ayyamul Bidh'),
  ];

  Map<String, int> _rekapHarian = {};

  @override
  void initState() {
    super.initState();
    _tanggalKey = _formatTanggal(DateTime.now());
    _muat();
  }

  String _formatTanggal(DateTime d) {
    const b = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
    return '${d.day} ${b[d.month - 1]} ${d.year}';
  }

  File _file() => File('${Directory.systemTemp.path}/sakinah_spec_v1.json');

  Future<void> _muat() async {
    try {
      final f = _file();
      if (!await f.exists()) return;
      final raw = jsonDecode(await f.readAsString()) as Map<String, dynamic>;
      setState(() {
        _lokasiAcuan = (raw['lokasiAcuan'] ?? _lokasiAcuan).toString();
        if (raw['rekap'] is Map) {
          _rekapHarian = Map<String, dynamic>.from(raw['rekap'] as Map).map(
            (k, v) => MapEntry(k, (v as num?)?.toInt() ?? 0),
          );
        }
        if (raw['tanggal'] == _tanggalKey) {
          final sMap = raw['sholat'] as Map<String, dynamic>?;
          if (sMap != null) {
            for (final s in _sholat) {
              final d = sMap[s.nama] as Map<String, dynamic>?;
              if (d != null) {
                s.selesai = d['selesai'] == true;
                s.statusWaktu = (d['statusWaktu'] ?? s.statusWaktu).toString();
                s.cara = (d['cara'] ?? s.cara).toString();
                s.lokasi = (d['lokasi'] ?? s.lokasi).toString();
                s.rawatib = d['rawatib'] == true;
                s.catatan = (d['catatan'] ?? '').toString();
              }
            }
          }
          final uMap = raw['sunnah'] as Map<String, dynamic>?;
          if (uMap != null) {
            for (final u in _sunnah) {
              final d = uMap[u.id] as Map<String, dynamic>?;
              if (d != null) u.selesai = d['selesai'] == true;
            }
          }
        }
      });
    } catch (_) {}
  }

  Future<void> _simpan() async {
    try {
      final totalSelesai =
          _sholat.where((e) => e.selesai).length + _sunnah.where((e) => e.selesai).length;
      _rekapHarian[_tanggalKey] = totalSelesai;
      final payload = {
        'tanggal': _tanggalKey,
        'lokasiAcuan': _lokasiAcuan,
        'sholat': {for (final s in _sholat) s.nama: s.toJson()},
        'sunnah': {for (final u in _sunnah) u.id: u.toJson()},
        'rekap': _rekapHarian,
      };
      await _file().writeAsString(jsonEncode(payload));
    } catch (_) {}
  }

  Future<void> _editLokasi() async {
    final c = TextEditingController(text: _lokasiAcuan);
    final res = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Lokasi Acuan Jadwal'),
        content: TextField(
          controller: c,
          decoration: const InputDecoration(hintText: 'Contoh: Madiun / -7.6298, 111.5239'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: const Text('Simpan')),
        ],
      ),
    );
    if (res == null || res.isEmpty) return;
    setState(() => _lokasiAcuan = res);
    await _simpan();
  }

  Future<void> _bukaDetail(SholatItem item) async {
    final res = await Navigator.push<DetailSholatResult>(
      context,
      MaterialPageRoute(
        builder: (_) => DetailSholatPage(
          nama: item.nama,
          jadwal: item.jadwal,
          initial: DetailSholatResult(
            selesai: item.selesai,
            statusWaktu: item.statusWaktu,
            cara: item.cara,
            lokasi: item.lokasi,
            rawatib: item.rawatib,
            catatan: item.catatan,
          ),
        ),
      ),
    );
    if (res == null) return;
    setState(() {
      item.selesai = res.selesai;
      item.statusWaktu = res.statusWaktu;
      item.cara = res.cara;
      item.lokasi = res.lokasi;
      item.rawatib = res.rawatib;
      item.catatan = res.catatan;
    });
    await _simpan();
  }

  @override
  Widget build(BuildContext context) {
    final sholatDone = _sholat.where((e) => e.selesai).length;
    final sunnahDone = _sunnah.where((e) => e.selesai).length;
    final total = _sholat.length + _sunnah.length;
    final done = sholatDone + sunnahDone;
    final progress = total == 0 ? 0.0 : done / total;

    final pages = [
      _dashboardTab(sholatDone, sunnahDone, done, total, progress),
      _sunnahTab(),
      _statistikTab(sholatDone, sunnahDone, done, total),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sakinah App'),
        actions: [
          IconButton(
            tooltip: 'Lokasi Acuan',
            icon: const Icon(Icons.location_on_outlined),
            onPressed: _editLokasi,
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.checklist), label: 'Sunnah'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Statistik'),
        ],
      ),
    );
  }

  Widget _dashboardTab(int sholatDone, int sunnahDone, int done, int total, double progress) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: _primary,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$_tanggalKey  •  $_lokasiAcuan',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Text(
                  'Progres Ibadah: $done / $total (${(progress * 100).round()}%)',
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.white24,
                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF99F6E4)),
                ),
                const SizedBox(height: 8),
                Text(
                  'Wajib: $sholatDone/${_sholat.length}  •  Sunnah: $sunnahDone/${_sunnah.length}',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Sholat Wajib', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        ..._sholat.map((item) {
          final ringkasan = item.selesai
              ? '${item.statusWaktu} • ${item.cara} • ${item.lokasi}${item.rawatib ? ' • Rawatib' : ''}'
              : 'Jadwal ${item.jadwal} • Ketuk untuk catat detail';
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: Checkbox(
                value: item.selesai,
                activeColor: _primary,
                onChanged: (v) async {
                  setState(() => item.selesai = v ?? false);
                  await _simpan();
                },
              ),
              title: Text(item.nama, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(ringkasan, maxLines: 1, overflow: TextOverflow.ellipsis),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _bukaDetail(item),
            ),
          );
        }),
      ],
    );
  }

  Widget _sunnahTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Amalan Sunnah', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        ..._sunnah.map(
          (item) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: CheckboxListTile(
              value: item.selesai,
              activeColor: _primary,
              title: Text(item.nama, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(item.target),
              onChanged: (v) async {
                setState(() => item.selesai = v ?? false);
                await _simpan();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _statistikTab(int sholatDone, int sunnahDone, int done, int total) {
    final tepatWaktu = _sholat.where((e) => e.selesai && e.statusWaktu == 'Tepat Waktu').length;
    final berjamaah = _sholat.where((e) => e.selesai && e.cara == 'Berjamaah').length;
    final entries = _rekapHarian.entries.toList()..sort((a, b) => b.key.compareTo(a.key));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Rekap Hari Ini', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                Text('Total selesai: $done / $total'),
                Text('Sholat wajib: $sholatDone / ${_sholat.length} (Tepat waktu: $tepatWaktu, Berjamaah: $berjamaah)'),
                Text('Amalan sunnah: $sunnahDone / ${_sunnah.length}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Riwayat Tersimpan (Lokal)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        if (entries.isEmpty)
          const Text('Belum ada riwayat tersimpan.')
        else
          ...entries.map(
            (e) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(e.key),
                trailing: Text('${e.value} / $total'),
              ),
            ),
          ),
      ],
    );
  }
}