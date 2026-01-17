import 'dart:convert';
import 'dart:io';

import 'package:clipflow/constants.dart';
import 'package:clipflow/exceptions.dart';
import 'package:clipflow/models.dart';

class ClipflowStorage {
  final List<ClipItem> _items = [];

  List<ClipItem> get items => List.unmodifiable(_items);

  String get _filePath {
    final env = Platform.environment;
    final home = env['HOME'] ?? env['USERPROFILE'] ?? Directory.systemTemp.path;
    return '$home${Platform.pathSeparator}.clipflow${Platform.pathSeparator}history.json';
  }

  Future<void> save(ClipItem item) async {
    try {
      _items.insert(0, item);

      if (_items.length > kMaxHistorySize) {
        _items.removeRange(kMaxHistorySize, _items.length);
      }

      await _saveToFile();
    } on FileSystemException catch (e) {
      throw ClipflowException('Failed to save: ${e.message}');
    }
  }

  Future<void> _saveToFile() async {
    final file = File(_filePath);
    await file.parent.create(recursive: true);

    final json = _items.map((item) => item.toJson()).toList();
    final jsonString = const JsonEncoder.withIndent('  ').convert(json);
    await file.writeAsString(jsonString);
  }

  Future<void> load() async {
    try {
      final file = File(_filePath);

      if (!await file.exists()) {
        return;
      }

      final content = await file.readAsString();
      final List<dynamic> json = jsonDecode(content);

      _items.clear();
      _items.addAll(json.map((item) => ClipItem.fromJson(item)));
    } catch (e) {
      print('Could not load history: $e');
    }
  }

  Future<void> deleteItem(String id) async {
    _items.removeWhere((item) => item.id == id);
    await _saveToFile();
  }

  Future<void> clear() async {
    _items.clear();
    await _saveToFile();
  }
}
