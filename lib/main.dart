import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'tugas.dart';
import 'tugas_provider.dart';
import 'form_page.dart';

void main() => runApp(
  ChangeNotifierProvider(
    create: (_) => TugasProvider()..muat(),
    child: const MyApp(),
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'TugasKu', home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _bukaForm(BuildContext context, [Tugas? awal]) async {
    final p = context.read<TugasProvider>();
    final hasil = await Navigator.push<Tugas>(
      context,
      MaterialPageRoute(builder: (_) => FormPage(awal: awal)),
    );
    if (hasil == null) return;
    awal == null ? p.tambah(hasil) : p.ubah(hasil);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<TugasProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('TugasKu')),
      body: switch (p.status) {
        Status.initial ||
        Status.loading => const Center(child: CircularProgressIndicator()),
        Status.error => Center(
          child: TextButton(
            onPressed: p.muat,
            child: const Text('Gagal memuat. Coba lagi'),
          ),
        ),
        Status.success =>
          p.daftar.isEmpty
              ? const Center(child: Text('Belum ada tugas'))
              : ListView.builder(
                  itemCount: p.daftar.length,
                  itemBuilder: (_, i) {
                    final t = p.daftar[i];
                    return ListTile(
                      leading: Checkbox(
                        value: t.selesai,
                        onChanged: (v) => p.ubah(t.copyWith(selesai: v)),
                      ),
                      title: Text(t.judul),
                      subtitle: Text(t.deskripsi),
                      onTap: () => _bukaForm(context, t),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => p.hapus(t.id),
                      ),
                    );
                  },
                ),
      },
      floatingActionButton: p.status == Status.success
          ? FloatingActionButton(
              onPressed: () => _bukaForm(context),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
