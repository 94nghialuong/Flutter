import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_lamlai/provider/auth_provider.dart';
import 'login_account.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Thông tin cá nhân",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueGrey[700],
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_circle, size: 120, color: Colors.black54),
            const SizedBox(height: 16),

            Text(
              "${auth.user?.username ?? "Người dùng"}",
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 32),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 14,
                ),
              ),
              onPressed: () {
                context.read<AuthProvider>().logout();

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginAccount()),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text("Đăng xuất"),
            ),
          ],
        ),
      ),
    );
  }
}
