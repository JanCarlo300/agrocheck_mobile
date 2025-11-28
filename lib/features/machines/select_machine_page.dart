import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/machine.dart';
import '../../providers/machines_provider.dart';

class SelectMachinePage extends ConsumerWidget {
  const SelectMachinePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final machines = ref.watch(machinesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Selecionar Máquina')),
      body: ListView.builder(
        itemCount: machines.length,
        itemBuilder: (context, index) {
          final m = machines[index];

          return Card(
            child: ListTile(
              leading: Image.network(m.imageUrl),
              title: Text(m.name),
              subtitle: Text(m.category),
              onTap: () {
                // Em breve, navega para a tela de checklist
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Selecionou: ${m.name}')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
