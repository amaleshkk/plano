import 'package:material_ui/material_ui.dart';
import 'package:plano/providers/settings_provider.dart';
import 'package:provider/provider.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const Color primaryColor = Color(0xFF222222);
  static const Color backgroundColor = Color(0xFF111111);

  static const List<String> availableFonts = [
    'ZenDots',
    'Delius',
    'DotMatrix',
    'Roboto',
    'Fredoka',
    'Pacifico',
  ];

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0.0,
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(10.0),
        children: [
          Container(
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Row(
              children: [
                Container(
                  height: 65.0,
                  width: 65.0,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                  child: const Icon(
                    Icons.checklist_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),

                SizedBox(width: 16),

                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Plano',
                      style: TextStyle(fontSize: 22.0, fontWeight: .bold),
                    ),
                    SizedBox(height: 4.0),
                    Text('Plan. Focus. Achieve.'),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 30.0),

          _sectionTitle(
            icon: Icons.text_fields_rounded,
            title: 'Font Settings',
          ),

          const SizedBox(height: 12.0),

          _settingsCard(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    crossAxisAlignment: .center,
                    mainAxisAlignment: .spaceEvenly,
                    children: [
                      Row(
                        children: [
                          _leadingIcon(Icons.font_download_rounded),
                          const SizedBox(width: 12.0),
                          Text(
                            'Font',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15.0,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 12.0),
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return DropdownButtonFormField<String>(
                              initialValue: settings.fontFamily,
                              isExpanded: true,
                              menuMaxHeight: constraints.maxWidth,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: backgroundColor,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                  borderSide: .none,
                                ),
                              ),
                              items: availableFonts.map((font) {
                                return DropdownMenuItem<String>(
                                  value: font,
                                  child: Text(
                                    font,
                                    style: TextStyle(fontFamily: font),
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  context
                                      .read<SettingsProvider>()
                                      .updateFontFamily(value);
                                }
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12.0),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30.0),

          _sectionTitle(icon: Icons.info_outline_rounded, title: 'About'),

          const SizedBox(height: 12.0),

          _settingsCard(
            child: FutureBuilder<PackageInfo>(
              future: PackageInfo.fromPlatform(),
              builder: (context, snapshot) {
                final version = snapshot.hasData
                    ? snapshot.data!.version
                    : '...';

                return ListTile(
                  // leading: _leadingIcon(Icons.apps_rounded),
                  title: const Text(
                    'Plano',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 22.0,
                    ),
                  ),
                  subtitle: Text('Version: $version'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle({required IconData icon, required String title}) {
    return Row(
      children: [
        Icon(icon, size: 25),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(fontSize: 18.0, fontWeight: .bold)),
      ],
    );
  }

  Widget _settingsCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: child,
    );
  }

  Widget _leadingIcon(IconData icon) {
    return Container(
      height: 42,
      width: 42,
      decoration: BoxDecoration(
        color: const Color(0xFFEAE8FA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: primaryColor),
    );
  }
}
