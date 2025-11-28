import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScanQRPage extends StatelessWidget {
  const ScanQRPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Esta tela simula a leitura do QR. Em produção substitua por MobileScanner
    return Scaffold(
      appBar: AppBar(title: const Text('Scanner QR')),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('Simular leitura de QR code'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              // Simula que leu o QR e devolveu machineId 'm1'
              context.go('/checklist/m1');
            },
            child: const Text('Ler QR (simular máquina m1)'),
          ),
        ]),
      ),
    );
  }
}
