import 'package:material_ui/material_ui.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const Color primaryColor = Color(0xFF222222);
  static const Color backgroundColor = Color(0xFF111111);

  static const List<String> availableFonts = ['Delius', 'Robot'];

  String getFontSizeLabel(double size) {
    if (size <= 0.9) return 'small';
    if (size >= 1.1) return 'large';
    return 'medium';
  }

  @override
  Widget build(BuildContext context) {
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
                    children: [
                      Row(children: [_leadingIcon(Icons.format_size_rounded)]),
                      const SizedBox(width: 12.0),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              'Font Size',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 15.0,
                              ),
                            ),
                            Text(
                              'Adjust text size',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  // const SizedBox(height: 5.0),
                  Row(
                    children: [
                      const SizedBox(width: 50.0),
                      const Text(
                        'A',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          thumbShape: RoundSliderThumbShape(
                            enabledThumbRadius: 10.0,
                          ),
                          overlayShape: RoundSliderOverlayShape(
                            overlayRadius: 24.0,
                          ),
                          thumbColor: Color(0xFF004D61),
                          activeTrackColor: Color(0xFF464B71),
                          inactiveTrackColor: Color(0xFF8D8E90),
                        ),
                        child: Slider(
                          value: 1.0,
                          min: 0.9,
                          max: 1.1,
                          divisions: 2,
                          inactiveColor: Color(0xFF8D8E90),
                          onChanged: (double newValue) {},
                        ),
                      ),
                      const Text(
                        'A',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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
            child: ListTile(
              // leading: _leadingIcon(Icons.apps_rounded),
              title: const Text(
                'Plano',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 22.0),
              ),
              subtitle: Column(
                crossAxisAlignment: .start,
                children: [Text('Version 1.0.0')],
              ),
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
