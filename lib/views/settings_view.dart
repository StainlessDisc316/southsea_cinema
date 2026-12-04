import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/user_settings.dart';
import 'package:southsea_cinema/widgets/cinema_button.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String prefNumber = 'patron_number';
const String prefAddress = 'user_address';
const String prefEmail = 'user_email';
const String prefNewsEmail = 'news_email';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});
  

  @override
  State<SettingsView> createState() {
    return _SettingsViewState();
  }
}

class _SettingsViewState extends State<SettingsView> {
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
    _loadSettings();
  }

  @override
  void dispose() {
    patronNumberController.dispose();
    addressController.dispose();
    emailController.dispose();
    super.dispose();
  }
  
  Future<void>  _saveSettings() async {
    final String patronNumber = patronNumberController.text.trim();
    final String address = addressController.text.trim();
    final String email = emailController.text.trim();

    final SharedPreferencesAsync prefs = SharedPreferencesAsync();
    await prefs.setString(prefNumber, patronNumber);
    await prefs.setString(prefAddress, address);
    await prefs.setString(prefEmail, email);
    await prefs.setBool(prefNewsEmail, receiveNewsEmail);

    final UserSettings settings = UserSettings(
      patronNumber: patronNumber,
      address: address,
      email: email,
      receiveNewsEmail: receiveNewsEmail,
    );

    if (!mounted) {
        return;
      }

    setState(() {
      confirmationMessage = 'Settings saved for ${settings.patronNumber}';
    });
  }

  Future<void> _loadSettings() async {
    final SharedPreferencesAsync prefs = SharedPreferencesAsync();
    final String? savedNumber = await prefs.getString(prefNumber);
    final String? savedAddress = await prefs.getString(prefAddress);
    final String? savedEmail = await prefs.getString(prefEmail);
    final bool? savedNewsEmail = await prefs.getBool(prefNewsEmail);

    String number = '';
    if (savedNumber != null) {
      number = savedNumber;
    }

    String address = '';
    if (savedAddress != null) {
      address = savedAddress;
    }

    String email = '';
    if (savedEmail != null) {
      email = savedEmail;
    }

    bool newsEmail = false;
    if (savedNewsEmail != null) {
      newsEmail = savedNewsEmail;
    }
       if (!mounted) {
      return;
    }
    setState(() {
      patronNumberController.text = number;
      addressController.text = address;
      emailController.text = email;
      receiveNewsEmail = newsEmail;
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
                    onPressed: _saveSettings,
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