import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  bool sending = false;

  Future<Position> _getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw 'GPS desactivado';
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Future<List<String>> _getPhones() async {
    final prefs = await SharedPreferences.getInstance();
    final phones = <String>[];
    final p1 = prefs.getString('tc_phone_1');
    final p2 = prefs.getString('tc_phone_2');
    if (p1 != null && p1.isNotEmpty) phones.add(p1);
    if (p2 != null && p2.isNotEmpty) phones.add(p2);
    return phones;
  }

  Future<void> _sendAlert() async {
    setState(() => sending = true);

    try {
      final pos = await _getLocation();
      final phones = await _getPhones();

      if (phones.isEmpty) {
        throw 'No hay contactos configurados';
      }

      final mapUrl =
          'https://maps.google.com/?q=${pos.latitude},${pos.longitude}';

      final message =
          '🚨 Emergencia ICE\n'
          'Estoy siendo detenido.\n'
          'Ubicación:\n$mapUrl\n'
          'Por favor contacte a un abogado.';

      // WhatsApp
      for (final phone in phones) {
        final wa = Uri.parse(
            'https://wa.me/$phone?text=${Uri.encodeComponent(message)}');
        await launchUrl(wa, mode: LaunchMode.externalApplication);
      }

      // SMS
      final sms = Uri.parse(
          'sms:${phones.join(",")}?body=${Uri.encodeComponent(message)}');
      await launchUrl(sms);

    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Acción de Emergencia'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Mensaje de emergencia',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
              onPressed: sending ? null : _sendAlert,
              child: sending
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      '🚨 ICE ME DETUVO',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
