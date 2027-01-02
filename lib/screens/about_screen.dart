import 'package:flutter/material.dart';

import '../services/app_version.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String? _version;

  @override
  void initState() {
    super.initState();
    AppVersion.get().then((value) {
      if (mounted) setState(() => _version = value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Column(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF14B8A6).withValues(alpha: 0.30),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Image.asset(
                      'assets/images/app_logo.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text('GeoAlarm', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text(
                  _version == null ? 'Version…' : 'Version $_version',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                'A location-based alarm that goes off when you arrive '
                'somewhere — so you can sleep through a bus ride without '
                'missing your stop, or be reminded of an errand the moment '
                'you are near enough to run it.\n\n'
                'It keeps watching in the background, so the alarm still fires '
                'when the app is closed. Supports Google Maps, Satellite, and '
                'OpenStreetMap map layers, with place search powered by '
                'OpenStreetMap (Photon/Nominatim) — no API keys or accounts '
                'required.\n\n'
                'No ads, no analytics, and no tracking SDKs. Your saved '
                'locations stay on your phone.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Owner',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: scheme.primaryContainer,
                child: Icon(Icons.person, color: scheme.onPrimaryContainer),
              ),
              title: const Text('Mithun'),
              subtitle: const Text('Personal build • com.mithun.geoalarm'),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Credits',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: scheme.primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                'Map data and search © OpenStreetMap contributors, available '
                'under the Open Database License.\n\n'
                'GeoAlarm is built from MIT-licensed open-source code '
                '(original copyright © 2026 Shahoriar Hossain), rebranded '
                'with custom name, package and artwork for Mithun.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.5,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
