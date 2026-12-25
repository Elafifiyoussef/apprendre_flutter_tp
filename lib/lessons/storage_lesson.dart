import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageDemo extends StatefulWidget {
  const StorageDemo({super.key});

  @override
  State<StorageDemo> createState() => _StorageDemoState();
}

class _StorageDemoState extends State<StorageDemo> {
  final storage = SharedPreferencesAsync();
  int count = 0;

  // Étape 1 : relire au démarrage
  @override
  void initState() {
    super.initState();
    load();
  }

  // Étape 2 : lire
  Future<void> load() async {
    final saved = await storage.getInt('count') ?? 0;
    if (mounted) setState(() => count = saved);
  }

  // Étape 3 : enregistrer
  Future<void> add() async {
    setState(() => count++);
    await storage.setInt('count', count);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$count', style: TextStyle(fontSize: 120)),
        FilledButton(onPressed: add, child: Text('+ 1')),
      ],
    );
  }
}
