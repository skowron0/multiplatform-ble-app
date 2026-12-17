import 'dart:io' show Platform;

import 'package:flutter/material.dart';

void main() => runApp(const TestApp());

class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikacja testowa',
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aplikacja testowa')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.devices),
              title: Text('System: ${Platform.operatingSystem}'),
              subtitle: Text(Platform.operatingSystemVersion),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.touch_app),
              title: Text('Kliknięcia: $_taps'),
              trailing: FilledButton(
                onPressed: () => setState(() => _taps++),
                child: const Text('Kliknij'),
              ),
            ),
          ),
          // Placeholder: BLE scanning and connecting will be added here.
          const Card(
            child: ListTile(
              enabled: false,
              leading: Icon(Icons.bluetooth),
              title: Text('Bluetooth'),
              subtitle: Text('Jeszcze niedostępne'),
            ),
          ),
        ],
      ),
    );
  }
}
