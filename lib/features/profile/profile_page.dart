import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLogged = ref.watch(authProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const ListTile(leading: Icon(Icons.person), title: Text('Usuário de Teste')),
            const SizedBox(height: 12),
            Text('Status: ${isLogged ? "Logado" : "Deslogado"}'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => ref.read(authProvider.notifier).logout(),
              child: const Text('Sair (mock)'),
            ),
          ],
        ),
      ),
    );
  }
}
