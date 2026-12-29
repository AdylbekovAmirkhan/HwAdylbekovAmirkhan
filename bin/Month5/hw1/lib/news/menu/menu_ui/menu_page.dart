import 'package:flutter/material.dart';
import 'package:hw1/auth/ui/page/auth_page.dart';
import 'package:hw1/core/di/injection.dart';
import 'package:hw1/core/di/services/local_storage_service.dart';
import 'package:hw1/core/di/services/secure_storage_service.dart';
import 'package:hw1/news/ui/widgets/menu_item_widget.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  Future<void> _showLogoutDialog(BuildContext context) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Выход',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          content: const Text(
            'Вы уверены?',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF4B5563),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                'Нет',
                style: TextStyle(color: Color(0xFF6B7280)),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A1A1A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Да'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      await getIt<SecureStorageService>().clearAll();
      await getIt<LocalStorageService>().setAuthorized(false);

      if (!context.mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const AuthPage()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Text(
                'Menu',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE5E7EB)),
            MenuItemWidget(
              icon: Icons.person_outline,
              title: 'Профиль',
              onTap: () {},
            ),
            const Divider(height: 1, indent: 56, color: Color(0xFFE5E7EB)),
            MenuItemWidget(
              icon: Icons.notifications_none,
              title: 'Уведомления',
              onTap: () {},
            ),
            const Divider(height: 1, indent: 56, color: Color(0xFFE5E7EB)),
            MenuItemWidget(
              icon: Icons.language,
              title: 'Язык приложения',
              onTap: () {},
            ),
            const Divider(height: 1, indent: 56, color: Color(0xFFE5E7EB)),
            MenuItemWidget(
              icon: Icons.info_outline,
              title: 'О приложении',
              onTap: () {},
            ),
            const Divider(height: 1, color: Color(0xFFE5E7EB)),
            const SizedBox(height: 16),
            const Divider(height: 1, color: Color(0xFFE5E7EB)),
            MenuItemWidget(
              icon: Icons.logout,
              title: 'Выйти',
              isDestructive: true,
              onTap: () => _showLogoutDialog(context),
            ),
            const Divider(height: 1, color: Color(0xFFE5E7EB)),
          ],
        ),
      ),
    );
  }
}
