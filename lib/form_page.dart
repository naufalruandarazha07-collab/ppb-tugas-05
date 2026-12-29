import 'package:material_ui/material_ui.dart';

import 'tugas.dart';

class FormPage extends StatefulWidget {
  final Tugas? awal;
  const FormPage({super.key, this.awal});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _key = GlobalKey<FormState>();
  late final _judul = TextEditingController(text: widget.awal?.judul);
  late final _desk = TextEditingController(text: widget.awal?.deskripsi);

  @override
  void dispose() {
    _judul.dispose();
    _desk.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_key.currentState!.validate()) return;
    Navigator.pop(
      context,
      Tugas(
        id: widget.awal?.id ?? '',
        selesai: widget.awal?.selesai ?? false,
        judul: _judul.text.trim(),
        deskripsi: _desk.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.awal == null ? 'Tambah' : 'Ubah')),
      body: Form(
        key: _key,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _judul,
              decoration: const InputDecoration(labelText: 'Judul'),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Judul wajib diisi' : null,
            ),
            TextFormField(
              controller: _desk,
              decoration: const InputDecoration(labelText: 'Deskripsi'),
              validator: (v) => v == null || v.trim().length < 5
                  ? 'Minimal 5 karakter'
                  : null,
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _simpan, child: const Text('Simpan')),
          ],
        ),
      ),
    );
  }
}
