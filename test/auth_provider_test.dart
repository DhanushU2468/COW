import 'package:cowcare/lib/domain/models/user.dart';
import 'package:cowcare/lib/presentation/providers/auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AuthNotifier initial state', () {
    final container = ProviderContainer();
    final authState = container.read(authProvider);

    expect(authState.isAuthenticated, false);
    expect(authState.user, null);
  });

  test('AuthNotifier login success', () {
    final container = ProviderContainer();
    final authNotifier = container.read(authProvider.notifier);

    authNotifier.login('test@example.com', 'password');

    final authState = container.read(authProvider);
    expect(authState.isAuthenticated, true);
    expect(authState.user?.email, 'test@example.com');
  });

  test('AuthNotifier logout', () {
    final container = ProviderContainer();
    final authNotifier = container.read(authProvider.notifier);

    authNotifier.login('test@example.com', 'password');
    authNotifier.logout();

    final authState = container.read(authProvider);
    expect(authState.isAuthenticated, false);
    expect(authState.user, null);
  });
}
