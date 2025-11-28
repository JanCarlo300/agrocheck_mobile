import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/inspections_provider.dart';
import '../../core/mock_data.dart';

class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inspections = ref.watch(inspectionsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Histórico de Inspeções')),
      body: inspections.isEmpty
          ? const Center(child: Text('Nenhuma inspeção salva.'))
          : ListView.builder(
              itemCount: inspections.length,
              itemBuilder: (_, i) {
                final insp = inspections[i];
                final machine = MockData.machines.firstWhere((m) => m.id == insp['machineId'], orElse: () => MockData.machines[0]);
                return ListTile(
                  title: Text('Inspeção - ${machine.name}'),
                  subtitle: Text('Data: ${insp['date']}'),
                  onTap: () => showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text('Inspeção - ${machine.name}'),
                      content: SizedBox(
                        width: double.maxFinite,
                        child: ListView(
                          shrinkWrap: true,
                          children: (insp['items'] as List).map<Widget>((it) {
                            return ListTile(
                              title: Text('${it['label']}'),
                              subtitle: Text('Resposta: ${it['answer'] ?? '-'}\nFoto: ${it['photoPath'] != null ? it['photoPath'] : '-'}'),
                            );
                          }).toList(),
                        ),
                      ),
                      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Fechar'))],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
