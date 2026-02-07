import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TrustedContactsScreen extends StatefulWidget {
  const TrustedContactsScreen({super.key});

  @override
  State<TrustedContactsScreen> createState() => _TrustedContactsScreenState();
}

class _TrustedContactsScreenState extends State<TrustedContactsScreen> {
  final _name1 = TextEditingController();
  final _phone1 = TextEditingController();
  final _name2 = TextEditingController();
  final _phone2 = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    final prefs = await SharedPreferences.getInstance();
    _name1.text = prefs.getString('tc_name_1') ?? '';
    _phone1.text = prefs.getString('tc_phone_1') ?? '';
    _name2.text = prefs.getString('tc_name_2') ?? '';
    _phone2.text = prefs.getString('tc_phone_2') ?? '';
  }

  Future<void> _saveContacts() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('tc_name_1', _name1.text);
    await prefs.setString('tc_phone_1', _phone1.text);
    await prefs.setString('tc_name_2', _name2.text);
    await prefs.setString('tc_phone_2', _phone2.text);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Contactos guardados')),
      );
    }
  }

  Widget _contactCard(String title, TextEditingController name, TextEditingController phone) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Nombre completo'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Teléfono'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contactos de Confianza')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _contactCard('Contacto de Confianza 1', _name1, _phone1),
            _contactCard('Contacto de Confianza 2', _name2, _phone2),
            const Spacer(),
            E
