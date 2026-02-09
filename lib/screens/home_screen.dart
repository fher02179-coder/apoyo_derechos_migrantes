import 'package:flutter/material.dart';
import 'emergency_screen.dart';
import 'trusted_contacts_screen.dart';
import 'rights_screen.dart';
import 'checklist_screen.dart';
import 'resources_screen.dart';
import 'disclaimer_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void go(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Apoyo Migrante USA'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // 🔹 Header
          Text(
            'Tu red de apoyo legal y de emergencia',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Información clara, anónima y segura para inmigrantes en EE.UU.',
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: 24),

          // 🚨 Emergency Button (HERO)
          Center(
            child: Container(
              height: 180,
              width: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.red,
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withOpacity(0.4),
                    blurRadius: 24,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => go(context, const EmergencyScreen()),
                child: const Center(
                  child: Text(
                    '🚨\nICE ME\nDETUVO',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),

          // 🔹 Section title
          Text(
            'Servicios de apoyo',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // 🧩 Cards grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _HomeCard(
                icon: Icons.group,
                title: 'Contactos',
                subtitle: 'Personas de confianza',
                onTap: () =>
                    go(context, const TrustedContactsScreen()),
              ),
              _HomeCard(
                icon: Icons.gavel,
                title: 'Derechos',
                subtitle: 'Conozca sus derechos',
                onTap: () => go(context, const RightsScreen()),
              ),
              _HomeCard(
                icon: Icons.fact_check,
                title: 'Checklist',
                subtitle: 'Qué hacer ante ICE',
                onTap: () => go(context, const ChecklistScreen()),
              ),
              _HomeCard(
                icon: Icons.menu_book,
                title: 'Recursos',
                subtitle: 'Ayuda legal por estado',
                onTap: () => go(context, const ResourcesScreen()),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // ℹ️ Legal Disclaimer
          Card(
            child: ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Aviso Legal'),
              subtitle: const Text(
                'Información educativa – no sustituye asesoría legal',
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => go(context, const DisclaimerScreen()),
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

// 🧩 Home Card Widget
class _HomeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _HomeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 32),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
