import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';

class UserDetailPage extends StatelessWidget {
  const UserDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('User Detail')),

      body: Builder(
        builder: (_) {
          // -----------------------------
          // 🔵 ESTADO LOADING
          // -----------------------------
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // -----------------------------
          // 🔴 ESTADO ERROR
          // -----------------------------
          if (provider.errorMessage.isNotEmpty) {
            return Center(
              child: Text(provider.errorMessage, style: const TextStyle(color: Colors.red)),
            );
          }

          // -----------------------------
          // ⚪ SIN USUARIO SELECCIONADO
          // -----------------------------
          final user = provider.selectedUser;
          if (user == null) {
            return const Center(child: Text("No user selected"));
          }

          // -----------------------------
          // 🟢 MOSTRAR DETALLE
          // -----------------------------
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ID: ${user.id}', style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 10),

                Text('Name: ${user.name}', style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 10),

                Text('Email: ${user.email}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),

                Text('WebSite: ${user.website}', style: const TextStyle(fontSize: 18)),
              ],
            ),
          );
        },
      ),
    );
  }
}
