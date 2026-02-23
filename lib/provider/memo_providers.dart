import 'package:flutter/material.dart';
import 'package:memo_app/models/memo.dart';
import 'package:memo_app/services/database_services.dart';
class MemoProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  List<Memo> _memos = [];
  bool _isLoading = false;

  List<Memo> get memos => _memos;
  bool get isLoading => _isLoading;

  MemoProvider() {
    fetchMemos();
  }

  Future<void> fetchMemos() async {
    _isLoading = true;
    notifyListeners();

    _memos = await _dbService.getMemos();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addMemo(Memo memo) async {
    await _dbService.insertMemo(memo);
    await fetchMemos(); // Refresh the list
  }

  Future<void> updateMemo(Memo memo) async {
    await _dbService.updateMemo(memo);
    await fetchMemos(); // Refresh the list
  }

  Future<void> deleteMemo(int id) async {
    await _dbService.deleteMemo(id);
    await fetchMemos(); // Refresh the list
  }
}


