import 'package:material_ui/material_ui.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'screens/community_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/link_inspector_screen.dart';
import 'screens/response_assistant_screen.dart';
import 'screens/scam_scanner_screen.dart';
import 'screens/scan_history_screen.dart';
import 'screens/testing_lab_screen.dart';
import 'services/shadow_api_service.dart';
import 'theme/shadow_theme.dart';
import 'widgets/shadow_shell.dart';

void main() {
  runApp(const ShadowApp());
}

class ShadowApp extends StatefulWidget {
  final ShadowApiService? service;

  const ShadowApp({super.key, this.service});

  @override
  State<ShadowApp> createState() => _ShadowAppState();
}

class _ShadowAppState extends State<ShadowApp> {
  late final ShadowApiService _apiService;
  late final bool _ownsService;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsService = widget.service == null;
    _apiService = widget.service ?? ShadowApiService();
    _apiService.initializeAuthAndLoad();
  }

  @override
  void dispose() {
    if (_ownsService) {
      _apiService.dispose();
    }
    super.dispose();
  }

  void _navigateTo(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openAuthDialog() {
    final client = _apiService.authClient;
    if (client == null) return;
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: ShadowTheme.bgSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: ShadowTheme.borderAccent),
          ),
          title: const Text(
            'SHADOW Account Sign In',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: ShadowTheme.textPrimary,
            ),
          ),
          content: SizedBox(
            width: 420,
            child: SignInWidget(
              client: client,
              onAuthenticated: () {
                if (ctx.mounted) Navigator.of(ctx).pop();
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Signed in successfully.')),
                );
              },
              onError: (err) {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Sign in error: $err')),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SHADOW — Digital Fraud Intelligence',
      theme: ShadowTheme.darkTheme,
      home: ListenableBuilder(
        listenable: _apiService,
        builder: (context, _) {
          final screens = [
            DashboardScreen(
              service: _apiService,
              onNavigate: _navigateTo,
            ),
            ScamScannerScreen(service: _apiService),
            LinkInspectorScreen(service: _apiService),
            CommunityScreen(service: _apiService),
            ResponseAssistantScreen(service: _apiService),
            ScanHistoryScreen(service: _apiService),
            TestingLabScreen(service: _apiService),
          ];

          return ShadowShell(
            selectedIndex: _selectedIndex,
            onSelectIndex: _navigateTo,
            isAuthenticated: _apiService.isAuthenticated,
            onAuthPressed: _apiService.isAuthenticated
                ? () => _apiService.signOut()
                : (_apiService.authClient != null ? _openAuthDialog : null),
            body: screens[_selectedIndex],
          );
        },
      ),
    );
  }
}
