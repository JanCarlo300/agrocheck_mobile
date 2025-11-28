import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';

final inspectionsProvider = StateNotifierProvider<InspectionsNotifier, List<Map<String, dynamic>>>(
  (ref) => InspectionsNotifier(),
);

class InspectionsNotifier extends StateNotifier<List<Map<String, dynamic>>> {
  InspectionsNotifier() : super([]);

  final _uuid = const Uuid();

  void addInspection(String machineId, List<Map<String, dynamic>> items) {
    final inspection = {
      'id': _uuid.v4(),
      'machineId': machineId,
      'date': DateTime.now().toIso8601String(),
      'items': items,
    };
    state = [...state, inspection];
  }

  void clearAll() {
    state = [];
  }
}
