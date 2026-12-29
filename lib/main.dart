import 'package:material_ui/material_ui.dart';

import 'tugas.dart';
import 'form_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'TugasKu', home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Tugas> daftar = [];

  Future<void> _bukaForm([int? i]) async {
    final hasil = await Navigator.push<Tugas>(
      context,
      MaterialPageRoute(
        builder: (_) => FormPage(awal: i == null ? null : daftar[i]),
      ),
    );
    if (hasil == null) return;
    setState(() => i == null ? daftar.add(hasil) : daftar[i] = hasil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TugasKu')),
      body: daftar.isEmpty
          ? const Center(child: Text('Belum ada tugas'))
          : ListView.builder(
              itemCount: daftar.length,
              itemBuilder: (_, i) {
                final t = daftar[i];
                return ListTile(
                  leading: Checkbox(
                    value: t.selesai,
                    onChanged: (v) =>
                        setState(() => daftar[i] = t.copyWith(selesai: v)),
                  ),
                  title: Text(t.judul),
                  subtitle: Text(t.deskripsi),
                  onTap: () => _bukaForm(i),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => setState(() => daftar.removeAt(i)),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _bukaForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}
