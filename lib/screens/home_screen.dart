import 'trusted_contacts_screen.dart';
child: Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [

    // 🚨 BOTÓN DE EMERGENCIA
    ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
        minimumSize: const Size(double.infinity, 60),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const EmergencyScreen(),
          ),
        );
      },
      child: const Text(
        '🚨 ICE ME DETUVO',
        style: TextStyle(fontSize: 18),
      ),
    ),

    const SizedBox(height: 24),

    // 👥 CONTACTOS DE CONFIANZA
    InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const TrustedContactsScreen(),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: const [
            Icon(Icons.group, color: Colors.blue, size: 32),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                'Contactos de Confianza\nConfigura quién recibe alertas',
                style: TextStyle(fontSize: 16),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    ),
  ],
),
