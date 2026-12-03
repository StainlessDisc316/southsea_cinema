class UserSettings {
  final String name;
  final String address;
  final String email;
  final bool receiveNewsEmail;

  const UserSettings({
    this.name = '',
    this.address = '',
    this.email = '',
    this.receiveNewsEmail = false,
  });
}
