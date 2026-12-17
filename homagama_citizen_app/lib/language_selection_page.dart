import 'package:flutter/material.dart';

import 'main.dart'
    show
        HomePage,
        PortalHeader,
        maroon,
        pageBackground,
        textDark,
        textGrey;

class LanguageSelectionPage extends StatelessWidget {
  const LanguageSelectionPage({super.key});

  void _selectLanguage(BuildContext context, String language, String code) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$language selected')));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => HomePage(languageCode: code)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBackground,
      body: SafeArea(
        child: Column(
          children: [
            const PortalHeader(),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 32,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: Column(
                      children: [
                        const Text(
                          'Select Your Preferred Language',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w800,
                            color: textDark,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'ඔබගේ මනාප භාෂාව තෝරන්න / உங்கள் விருப்பமான மொழியைத் தேர்ந்தெடுக்கவும்',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: textGrey,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 40),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final isWide = constraints.maxWidth >= 700;
                            final cards = [
                              _LanguageCard(
                                title: 'සිංහල',
                                subtitle: 'Sinhala',
                                onTap: () =>
                                    _selectLanguage(context, 'Sinhala', 'si'),
                              ),
                              _LanguageCard(
                                title: 'English',
                                subtitle: 'English',
                                onTap: () =>
                                    _selectLanguage(context, 'English', 'en'),
                              ),
                              _LanguageCard(
                                title: 'தமிழ்',
                                subtitle: 'Tamil',
                                onTap: () =>
                                    _selectLanguage(context, 'Tamil', 'ta'),
                              ),
                            ];

                            if (isWide) {
                              return Row(
                                children: [
                                  Expanded(child: cards[0]),
                                  const SizedBox(width: 20),
                                  Expanded(child: cards[1]),
                                  const SizedBox(width: 20),
                                  Expanded(child: cards[2]),
                                ],
                              );
                            }

                            return Column(
                              children: [
                                cards[0],
                                const SizedBox(height: 16),
                                cards[1],
                                const SizedBox(height: 16),
                                cards[2],
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _LanguageCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: maroon,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Color(0x338C1538),
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.92),
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
