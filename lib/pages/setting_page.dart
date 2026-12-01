import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../main.dart';


class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.grey,
        elevation: 0,
      ),
      body: Container(
        margin: const EdgeInsets.all(25),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // dark mode text
            const Text("Dark Mode"),

            // switch toggle
            CupertinoSwitch(
              value: themeNotifier.value == ThemeMode.dark,
              onChanged: (value) {
                themeNotifier.value =
                value ? ThemeMode.dark : ThemeMode.light;
              },
            ),

          ],
        ),
      ),
    );
  }
}
