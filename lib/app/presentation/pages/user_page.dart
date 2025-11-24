import 'package:clean_architecture_flutter_provider/app/presentation/pages/user_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Provider (Controller)
import '../providers/user_provider.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ❌ YA NO VAMOS A CREAR PROVIDERS AQUÍ
    return const _UserPageView();
  }
}

class _UserPageView extends StatelessWidget {
  const _UserPageView({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Users')),

      body: Builder(
        builder: (_) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage.isNotEmpty) {
            return Center(
              child: Text(provider.errorMessage, style: const TextStyle(color: Colors.red, fontSize: 16)),
            );
          }

          if (provider.users.isEmpty) {
            return const Center(child: Text("No users found"));
          }

          return ListView.builder(
            itemCount: provider.users.length,
            itemBuilder: (_, index) {
              final user = provider.users[index];

              return ListTile(
                title: Text(user.name),
                subtitle: Text("${user.email} | WebSite: ${user.website}"),
                onTap: () async {
                  await provider.loadUserById(user.id);

                  Navigator.push(context, MaterialPageRoute(builder: (_) => const UserDetailPage()));
                },
              );
            },
          );
        },
      ),
    );
  }
}
