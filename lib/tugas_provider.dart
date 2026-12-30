import 'package:flutter/foundation.dart';

import 'tugas.dart';

enum Status { initial, loading, success, error }

class TugasProvider extends ChangeNotifier {
  Status status = Status.initial;
  final List<Tugas> daftar = [];

  Future<void> muat() async {
    status = Status.loading;
    notifyListeners();
    try {
      await Future.delayed(const Duration(seconds: 2)); // simulasi memuat
      status = Status.success;
    } catch (_) {
      status = Status.error;
    }
    notifyListeners();
  }

  void tambah(Tugas t) {
    daftar.add(
      t.copyWith(id: DateTime.now().microsecondsSinceEpoch.toString()),
    );
    notifyListeners();
  }

  void ubah(Tugas t) {
    daftar[daftar.indexWhere((x) => x.id == t.id)] = t;
    notifyListeners();
  }

  void hapus(String id) {
    daftar.removeWhere((x) => x.id == id);
    notifyListeners();
  }
}
