class UserSettings {
  final String patronNumber;
  final String address;
  final String email;
  final bool receiveNewsEmail;

  const UserSettings({
    this.patronNumber = '',
    this.address = '',
    this.email = '',
    this.receiveNewsEmail = false,
  });
}
