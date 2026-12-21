import 'package:flutter/material.dart';

class DetailSholatResult {
  final bool selesai;
  final String statusWaktu; // 'Tepat Waktu' | 'Molor'
  final String cara; // 'Berjamaah' | 'Sendiri'
  final String lokasi; // 'Masjid' | 'Rumah' | 'Kampus'
  final bool rawatib;
  final String catatan;

  const DetailSholatResult({
    required this.selesai,
    required this.statusWaktu,
    required this.cara,
    required this.lokasi,
    required this.rawatib,
    required this.catatan,
  });
}

class DetailSholatPage extends StatefulWidget {
  final String nama;
  final String jadwal;
  final DetailSholatResult initial;

  const DetailSholatPage({
    super.key,
    required this.nama,
    required this.jadwal,
    required this.initial,
  });

  @override
  State<DetailSholatPage> createState() => _DetailSholatPageState();
}

class _DetailSholatPageState extends State<DetailSholatPage> {
  static const _primary = Color(0xFF0F766E);

  late String _statusWaktu;
  late String _cara;
  late String _lokasi;
  late bool _rawatib;
  late TextEditingController _catatan;

  @override
  void initState() {
    super.initState();
    _statusWaktu = widget.initial.statusWaktu;
    _cara = widget.initial.cara;
    _lokasi = widget.initial.lokasi;
    _rawatib = widget.initial.rawatib;
    _catatan = TextEditingController(text: widget.initial.catatan);
  }

  @override
  void dispose() {
    _catatan.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail ${widget.nama}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Jadwal acuan: ${widget.jadwal}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          const Text('Ketepatan Waktu', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'Tepat Waktu', label: Text('Tepat Waktu')),
              ButtonSegment(value: 'Molor', label: Text('Molor')),
            ],
            selected: {_statusWaktu},
            onSelectionChanged: (v) => setState(() => _statusWaktu = v.first),
          ),
          const SizedBox(height: 16),
          const Text('Cara Pelaksanaan', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'Berjamaah', label: Text('Berjamaah')),
              ButtonSegment(value: 'Sendiri', label: Text('Sendiri')),
            ],
            selected: {_cara},
            onSelectionChanged: (v) => setState(() => _cara = v.first),
          ),
          const SizedBox(height: 16),
          const Text('Lokasi', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['Masjid', 'Rumah', 'Kampus'].map((lok) {
              return ChoiceChip(
                label: Text(lok),
                selected: _lokasi == lok,
                selectedColor: const Color(0xFFCCFBF1),
                onSelected: (_) => setState(() => _lokasi = lok),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            activeThumbColor: _primary,
            title: const Text('Disertai Sholat Rawatib'),
            value: _rawatib,
            onChanged: (v) => setState(() => _rawatib = v),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _catatan,
            decoration: const InputDecoration(
              labelText: 'Catatan singkat (opsional)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: _primary,
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () {
              Navigator.pop(
                context,
                DetailSholatResult(
                  selesai: true,
                  statusWaktu: _statusWaktu,
                  cara: _cara,
                  lokasi: _lokasi,
                  rawatib: _rawatib,
                  catatan: _catatan.text.trim(),
                ),
              );
            },
            child: const Text('Simpan Status Sholat'),
          ),
        ],
      ),
    );
  }
}