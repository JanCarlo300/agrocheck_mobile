import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/mock_data.dart';
import '../models/machine.dart';

final machinesProvider = Provider<List<Machine>>((ref) {
  return MockData.machines;
});
