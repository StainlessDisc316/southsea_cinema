import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/user_settings.dart';
import 'package:southsea_cinema/widgets/cinema_button.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() {
    return _SettingsScreenState();
  }
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController patronNumberController;
  late TextEditingController addressController;
  late TextEditingController emailController;
  bool receiveNewsEmail = false;
  String confirmationMessage = '';

  @override
  void initState() {
    super.initState();
    patronNumberController = TextEditingController();
    addressController = TextEditingController();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    patronNumberController.dispose();
    addressController.dispose();
    emailController.dispose();
    super.dispose();
  }
  
  void saveSettings() {
    final String patronNumber = patronNumberController.text.trim();
    final String address = addressController.text.trim();
    final String email = emailController.text.trim();

    final UserSettings settings = UserSettings(
      patronNumber: patronNumber,
      address: address,
      email: email,
      receiveNewsEmail: receiveNewsEmail,
    );

    setState(() {
      confirmationMessage = 'Settings saved for ${settings.patronNumber}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(appTitle, style: cinemaHeaderStyle),
        ),
        drawer: const NavDrawer(),
        body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'My Settings',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                controller: addressController,
                maxLines: 3,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Delivery address',
                  hintText: 'Enter delivery address',
                ),
              ),
                const SizedBox(height: 16),
                TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Email address',
                  hintText: 'Enter your email',
              ),
            ),
                const SizedBox(height: 16),
                TextField(
                  controller: patronNumberController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Patron number',
                    hintText: 'Enter your patron number',
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Expanded(
                      child: Text('Receive news via email'),
                    ),
                    Switch(
                      value: receiveNewsEmail,
                      onChanged: (bool value) {
                        setState(() {
                          receiveNewsEmail = value;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: CinemaButton(
                    label: 'Save Settings',
                    onPressed: saveSettings,
                  ),
                ),
                if (confirmationMessage.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    confirmationMessage,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ]
            )
        )
    );
  }
}