import 'package:flutter/material.dart';

class SysSettings extends StatelessWidget {
  const SysSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('System Settings'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        children: const [
          SwitchListTile(
            title: Text('Maintenance Mode'),
            value: false,
            onChanged: null,
          ),
          SwitchListTile(
            title: Text('Allow New Registrations'),
            value: true,
            onChanged: null,
          ),
          ListTile(
            title: Text('App Version'),
            subtitle: Text('1.0.0'),
          ),
        ],
      ),
    );
  }
}

