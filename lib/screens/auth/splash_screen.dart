import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/live_data.dart';
// import '../../core/theme.dart';
import '../../providers/session_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _slow = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 8), () {
      if (mounted) setState(() => _slow = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionProvider>();
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const FitLinkLogo(height: 110),
          const SizedBox(height: 28),
          SizedBox(
            width: 26,
            height: 26,
            child: CircularProgressIndicator(color: scheme.primary, strokeWidth: 2.5),
          ),
          if (session.profileError != null || _slow) ...[
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                session.profileError != null
                    ? friendlyError(session.profileError)
                    : 'Still loading your profile…',
                textAlign: TextAlign.center,
                style: TextStyle(color: scheme.onSurfaceVariant),
              ),
            ),
            if (session.isSignedIn)
              TextButton(
                onPressed: () => session.signOut(),
                child: const Text('Sign out'),
              ),
          ],
        ]),
      ),
    );
  }
}

class FitLinkLogo extends StatelessWidget {
  const FitLinkLogo({super.key, this.height = 80, this.isDark});
  final double height;
  final bool? isDark;

  @override
  Widget build(BuildContext context) {
    final dark = isDark ?? Theme.of(context).brightness == Brightness.dark;
    return Image.asset(
      dark
          ? 'assets/images/fitlink_logo_dark.png'
          : 'assets/images/fitlink_logo_light.png',
      height: height,
      fit: BoxFit.contain,
    );
  }
}