import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/mock_data.dart';
import '../../models/checklist_item.dart';
import '../../providers/inspections_provider.dart';
import '../../models/machine.dart';

import 'checklist_item_widget.dart';

class ChecklistPage extends ConsumerStatefulWidget {
  final String machineId;
  const ChecklistPage({super.key, required this.machineId});

  @override
  ConsumerState<ChecklistPage> createState() => _ChecklistPageState();
}

class _ChecklistPageState extends ConsumerState<ChecklistPage> {
  final Map<String, Map<String, dynamic>> answers = {};

  @override
  void initState() {
    super.initState();
    // inicializa answers com vazio para cada item
    for (final it in MockData.defaultChecklist) {
      answers[it.id] = {'value': null, 'photoPath': null};
    }
  }

  @override
  Widget build(BuildContext context) {
    final machine = MockData.machines.firstWhere((m) => m.id == widget.machineId, orElse: () => Machine(id: 'unknown', brand: 'Unknown', model: '', serial: ''));
    final items = MockData.defaultChecklist;
    return Scaffold(
      appBar: AppBar(title: Text('Checklist - ${machine.name}')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          ...items.map((it) => ChecklistItemWidget(
                item: it,
                initialAnswer: answers[it.id]!['value'],
                onChanged: (val) => answers[it.id]!['value'] = val,
                onPhotoTaken: (path) => answers[it.id]!['photoPath'] = path,
              )),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // valida fotos obrigatórias
              final missingPhoto = items.where((it) => it.photoRequired && (answers[it.id]!['photoPath'] == null)).toList();
              if (missingPhoto.isNotEmpty) {
                final labels = missingPhoto.map((e) => e.label).join(', ');
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Foto obrigatória faltando: $labels')));
                return;
              }
              // transforma em lista para salvar
              final payload = items.map((it) {
                return {
                  'itemId': it.id,
                  'label': it.label,
                  'answer': answers[it.id]!['value'],
                  'photoPath': answers[it.id]!['photoPath'],
                };
              }).toList();
              ref.read(inspectionsProvider.notifier).addInspection(widget.machineId, payload);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Inspeção salva localmente.')));
              context.pop(); // volta para lista de máquinas
            },
            child: const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Text('Finalizar e Salvar')),
          ),
        ],
      ),
    );
  }
}
