import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/user_settings.dart';

void main() {
  test('UserSettings defaults to empty values and false newsletter', () {
    const UserSettings settings = UserSettings();
    expect(settings.name, isEmpty);
    expect(settings.address, isEmpty);
    expect(settings.email, isEmpty);
    expect(settings.receiveNewsEmail, isFalse);
  });

  test('UserSettings correctly stores configured values', () {
    const UserSettings settings = UserSettings(
      name: 'John Pork',
      address: '123 Pork St',
      email: 'john.pork@bacon.com',
      receiveNewsEmail: true,
    );
    expect(settings.name, 'John Pork');
    expect(settings.address, '123 Pork St');
    expect(settings.email, 'john.pork@bacon.com');
    expect(settings.receiveNewsEmail, isTrue);
  });
}