import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/glass_card.dart';
import '../../services/api_service.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: () => context.push('/history')),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ApiService().logout();
              if (context.mounted) {
                context.go('/login');
              }
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/error-input'),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('New Search', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6C63FF),
      ).animate().scale(delay: 500.ms),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome back, Dev! 👋',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ).animate().slideX().fadeIn(),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.bolt, color: Colors.yellow),
                      SizedBox(width: 8),
                      Text('Quick Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _ActionItem(icon: Icons.paste, text: 'Paste Error', onTap: () => context.push('/error-input')),
                      _ActionItem(icon: Icons.image, text: 'Upload Image', onTap: () => context.push('/error-input')),
                      _ActionItem(icon: Icons.forum, text: 'Community', onTap: () {}),
                    ],
                  )
                ],
              ),
            ).animate().slideY().fadeIn(delay: 200.ms),
            const SizedBox(height: 24),
            const Text(
              'Recent Errors',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ).animate().fadeIn(delay: 400.ms),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    elevation: 0,
                    color: Colors.white.withOpacity(0.05),
                    child: ListTile(
                      leading: const Icon(Icons.bug_report, color: Colors.redAccent),
                      title: const Text('Null check operator used on null value'),
                      subtitle: const Text('Flutter • 2 hours ago'),
                      trailing: const Icon(Icons.chevron_right, color: Colors.white54),
                      onTap: () {},
                    ),
                  ).animate().slideX(delay: (500 + (index * 100)).ms).fadeIn();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const _ActionItem({required this.icon, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF6C63FF).withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: const Color(0xFF6C63FF), size: 32),
          ),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}
