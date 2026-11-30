import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'version.dart';

// Crash and error reporting starts first, so nothing is missed (OBS-002).
Future<void> main() async {
  const dsn = String.fromEnvironment('SENTRY_DSN');
  if (dsn.isEmpty) return runApp(const App());
  await SentryFlutter.init((o) {
    o.dsn = dsn;
    o.release = releaseName('0.1.0', const String.fromEnvironment('GIT_COMMIT'));
  }, appRunner: () => runApp(const App()));
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        home: Scaffold(
          body: Center(
            // Replace with the app's first screen. A test crash for testers.
            child: ElevatedButton(onPressed: () => throw StateError('Test crash from the Debug button'), child: const Text('Send a test crash')),
          ),
        ),
      );
}
