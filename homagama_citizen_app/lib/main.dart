import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'appointments_page.dart' as appointments;
import 'applications_page.dart' as applications;
import 'complaints_page.dart' as complaints;
import 'letters_page.dart' as letters;
import 'login_page.dart';
import 'payments_page.dart' as payments;
import 'services_page.dart' as services;

void main() {
  runApp(const HomagamaApp());
}
const Color maroon = Color(0xFF8C1538);
const Color pageBackground = Color(0xFFF8F7FA);
const Color textDark = Color(0xFF111827);
const Color textGrey = Color(0xFF6B7280);
const Color borderGrey = Color(0xFFE5E7EB);

class HomagamaApp extends StatelessWidget {
  const HomagamaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Homagama Citizen Portal',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pageBackground,
        colorScheme: ColorScheme.fromSeed(seedColor: maroon),
        fontFamily: 'Inter',
      ),
      home: const LoginPage(),
    );
  }
}

// HOME PAGE
class HomePage extends StatelessWidget {
  final String languageCode;

  const HomePage({super.key, this.languageCode = 'en'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              PortalHeader(languageCode: languageCode),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeroBanner(languageCode: languageCode),
                        const SizedBox(height: 22),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            if (constraints.maxWidth >= 720) {
                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 8,
                                    child: DigitalServicesSection(
                                      languageCode: languageCode,
                                    ),
                                  ),
                                  const SizedBox(width: 22),
                                  Expanded(
                                    flex: 4,
                                    child: StatusUpdatesSection(
                                      languageCode: languageCode,
                                    ),
                                  ),
                                ],
                              );
                            }

                            return Column(
                              children: [
                                DigitalServicesSection(
                                  languageCode: languageCode,
                                ),
                                const SizedBox(height: 24),
                                StatusUpdatesSection(
                                  languageCode: languageCode,
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 28),
                        NewsSection(languageCode: languageCode),
                      ],
                    ),
                  ),
                ),
              ),
              FooterSection(languageCode: languageCode),
            ],
          ),
        ),
      ),
    );
  }
}

// HEADER
class PortalHeader extends StatelessWidget {
  final String languageCode;
  final String currentSection;
  final bool showNavigation;

  const PortalHeader({
    super.key,
    this.languageCode = 'en',
    this.currentSection = 'dashboard',
    this.showNavigation = true,
  });

  void _showHelp(BuildContext context) {
    final isSinhala = languageCode == 'si';
    final isTamil = languageCode == 'ta';
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          isTamil
              ? 'உதவி மற்றும் கேள்விகள்'
              : (isSinhala ? 'උදව් සහ නිතර අසන ප්‍රශ්න' : 'Help & FAQ'),
        ),
        content: Text(
          isSinhala
              ? 'පුරවැසි සේවා, අයදුම්පත් හෝ ගෙවීම් පිළිබඳ සහාය සඳහා +94 11 285 5230 අමතන්න.'
              : (isTamil
                    ? 'குடிமக்கள் சேவைகள், விண்ணப்பங்கள் அல்லது கட்டணங்களுக்கு +94 11 285 5230 அழைக்கவும்.'
                    : 'For support with citizen services, applications or payments, call +94 11 285 5230.'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(isTamil ? 'மூடு' : (isSinhala ? 'වසන්න' : 'Close')),
          ),
        ],
      ),
    );
  }

  void _showProfile(BuildContext context) {
    final isSinhala = languageCode == 'si';
    final isTamil = languageCode == 'ta';
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          isTamil
              ? 'சரிபார்க்கப்பட்ட குடிமகன்'
              : (isSinhala ? 'සත්‍යාපිත පුරවැසියා' : 'Verified Citizen'),
        ),
        content: Text(
          isSinhala
              ? 'ජාතික හැඳුනුම්පත් අංකය: 199012345678\nදුරකථන අංකය: +94 71 234 5678'
              : (isTamil
                    ? 'தேசிய அடையாள அட்டை: 199012345678\nதொலைபேசி: +94 71 234 5678'
                    : 'NIC: 199012345678\n+94 71 234 5678'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute<void>(builder: (_) => const LoginPage()),
                (_) => false,
              );
            },
            child: Text(
              isSinhala
                  ? 'ඉවත් වන්න / ගිණුම මාරු කරන්න'
                  : 'Sign Out / Switch Account',
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(isTamil ? 'மூடு' : (isSinhala ? 'වසන්න' : 'Close')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final labelsByLang = {
      'en': {
        'portal': 'Citizen Portal',
        'verified': 'Verified Citizen',
        'language': 'English',
        'dashboard': 'Dashboard',
        'services': 'Services',
        'applications': 'Applications',
        'payments': 'Payments',
      },
      'si': {
        'portal': 'පුරවැසි ද්වාරය',
        'verified': 'සත්‍යාපිත පුරවැසියා',
        'language': 'සිංහල',
        'dashboard': 'උපකරණ පුවරුව',
        'services': 'සේවාවන්',
        'applications': 'අයදුම්පත්',
        'payments': 'ගෙවීම්',
      },
      'ta': {
        'portal': 'குடிமக்கள் நுழைவாயில்',
        'verified': 'சரிபார்க்கப்பட்ட குடிமகன்',
        'language': 'தமிழ்',
        'dashboard': 'முகப்பு',
        'services': 'சேவைகள்',
        'applications': 'விண்ணப்பங்கள்',
        'payments': 'கொடுப்பனவுகள்',
      },
    };
    final labels = labelsByLang[languageCode] ?? labelsByLang['en']!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 880;
        return Column(
          children: [
            Container(
              color: Colors.white,
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isWide ? 24 : 16,
                  vertical: 8,
                ),
                child: isWide
                    ? Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 14,
                        runSpacing: 8,
                        children: [
                          Image.asset(
                            'assets/logo.png',
                            width: 250,
                            height: 52,
                            fit: BoxFit.contain,
                          ),
                          _buildHeaderUtilities(context, labels),
                        ],
                      )
                    : Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Image.asset(
                                  'assets/logo.png',
                                  alignment: Alignment.centerLeft,
                                  width: 210,
                                  height: 46,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              IconButton(
                                tooltip: languageCode == 'si'
                                    ? 'උදව් සහ නිතර අසන ප්‍රශ්න'
                                    : (languageCode == 'ta'
                                          ? 'உதவி மற்றும் கேள்விகள்'
                                          : 'Help & FAQ'),
                                onPressed: () => _showHelp(context),
                                icon: const Icon(
                                  Icons.help_outline,
                                  color: textGrey,
                                  size: 20,
                                ),
                              ),
                              IconButton(
                                tooltip: labels['verified'],
                                onPressed: () => _showProfile(context),
                                icon: const Icon(
                                  Icons.account_circle_outlined,
                                  color: textGrey,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: _buildHeaderUtilities(context, labels),
                          ),
                        ],
                      ),
              ),
            ),
            if (showNavigation)
              if (isWide)
                _buildDesktopNavigation(context, labels)
              else
                _buildCompactNavigation(context, labels),
          ],
        );
      },
    );
  }

  Widget _buildHeaderUtilities(
    BuildContext context,
    Map<String, String> labels,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _socialIcon(
          FontAwesomeIcons.facebookF,
          const Color(0xFF1877F2),
          'social-facebook',
        ),
        const SizedBox(width: 6),
        _socialIcon(
          FontAwesomeIcons.youtube,
          const Color(0xFFFF0000),
          'social-youtube',
        ),
        const SizedBox(width: 6),
        _socialIcon(
          FontAwesomeIcons.instagram,
          const Color(0xFFE1306C),
          'social-instagram',
          gradient: const LinearGradient(
            colors: [Color(0xFFFEDA75), Color(0xFFD62976), Color(0xFF4F5BD5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        const SizedBox(width: 12),
        Container(width: 1, height: 24, color: borderGrey),
        const SizedBox(width: 8),
        _languageButton(context, 'English', 'en'),
        const Text('|', style: TextStyle(color: borderGrey)),
        _languageButton(context, 'සිංහල', 'si'),
        const Text('|', style: TextStyle(color: borderGrey)),
        _languageButton(context, 'தமிழ்', 'ta'),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFF6B7280),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(FontAwesomeIcons.whatsapp, color: Colors.white, size: 16),
              SizedBox(width: 5),
              Text(
                '+94 11 285 5230',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _socialIcon(
    FaIconData icon,
    Color brandColor,
    String key, {
    Gradient? gradient,
  }) {
    return _AnimatedSocialIcon(
      key: ValueKey(key),
      icon: icon,
      brandColor: brandColor,
      gradient: gradient,
    );
  }

  Widget _languageButton(BuildContext context, String label, String code) {
    return InkWell(
      onTap: () => Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => HomePage(languageCode: code)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 6),
        child: Text(
          label,
          style: TextStyle(
            color: languageCode == code ? textDark : textGrey,
            fontSize: 10,
            fontWeight: languageCode == code
                ? FontWeight.w700
                : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopNavigation(
    BuildContext context,
    Map<String, String> labels,
  ) {
    final linkLabels = [
      labels['dashboard']!,
      labels['services']!,
      labels['applications']!,
      labels['payments']!,
    ];
    const destinations = ['Dashboard', 'Services', 'Applications', 'Payments'];

    return Container(
      width: double.infinity,
      color: maroon,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 3),
        child: Row(
          children: [
            Flexible(
              flex: 2,
              child: Text(
                'Homagama Pradeshiya Sabha',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              flex: 3,
              child: Wrap(
                alignment: WrapAlignment.end,
                crossAxisAlignment: WrapCrossAlignment.center,
                runSpacing: 1,
                children: [
                  for (var index = 0; index < linkLabels.length; index++)
                    TextButton(
                      onPressed: () =>
                          _openDestination(context, destinations[index]),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 7),
                        minimumSize: const Size(0, 34),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        textStyle: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      child: Text(linkLabels[index]),
                    ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.verified_user,
                          color: textDark,
                          size: 13,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          labels['verified']!,
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: languageCode == 'si'
                        ? 'උදව් සහ නිතර අසන ප්‍රශ්න'
                        : (languageCode == 'ta'
                              ? 'உதவி மற்றும் கேள்விகள்'
                              : 'Help & FAQ'),
                    onPressed: () => _showHelp(context),
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(
                      Icons.help_outline,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  IconButton(
                    tooltip: labels['verified'],
                    onPressed: () => _showProfile(context),
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(
                      Icons.account_circle_outlined,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactNavigation(
    BuildContext context,
    Map<String, String> labels,
  ) {
    return Container(
      width: double.infinity,
      color: maroon,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          _AnimatedNavigationMenu(
            labels: labels,
            onSelected: (value) => _openDestination(context, value),
          ),
          Expanded(
            child: Text(
              labels[currentSection] ?? labels['dashboard']!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Icon(Icons.notifications_none, color: Colors.white),
        ],
      ),
    );
  }

  void _openDestination(BuildContext context, String destination) {
    final page = switch (destination) {
      'Dashboard' => HomePage(languageCode: languageCode),
      'Services' => services.ServicesPage(languageCode: languageCode),
      'Applications' => applications.ApplicationsPage(
        languageCode: languageCode,
      ),
      'Payments' => payments.PaymentsPage(languageCode: languageCode),
      _ => null,
    };
    if (page == null) return;

    final route = MaterialPageRoute<void>(builder: (_) => page);
    if (destination == 'Dashboard') {
      Navigator.of(context).pushReplacement(route);
    } else {
      Navigator.of(context).push(route);
    }
  }
}

class _AnimatedSocialIcon extends StatefulWidget {
  final FaIconData icon;
  final Color brandColor;
  final Gradient? gradient;

  const _AnimatedSocialIcon({
    super.key,
    required this.icon,
    required this.brandColor,
    this.gradient,
  });

  @override
  State<_AnimatedSocialIcon> createState() => _AnimatedSocialIconState();
}

class _AnimatedSocialIconState extends State<_AnimatedSocialIcon> {
  bool _hovered = false;
  bool _pressed = false;

  void _setHovered(bool hovered) {
    if (_hovered == hovered) return;
    setState(() => _hovered = hovered);
  }

  void _setPressed(bool pressed) {
    if (_pressed == pressed) return;
    setState(() => _pressed = pressed);
  }

  @override
  Widget build(BuildContext context) {
    final active = _hovered || _pressed;
    return MouseRegion(
      onEnter: (_) => _setHovered(true),
      onExit: (_) => _setHovered(false),
      child: GestureDetector(
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        child: AnimatedScale(
          scale: active ? 1.12 : 1,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutBack,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: active ? widget.brandColor : const Color(0xFF6B7280),
              gradient: active ? widget.gradient : null,
              shape: BoxShape.circle,
              boxShadow: active
                  ? [
                      BoxShadow(
                        color: widget.brandColor.withValues(alpha: 0.34),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: FaIcon(widget.icon, color: Colors.white, size: 15),
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedNavigationMenu extends StatefulWidget {
  final Map<String, String> labels;
  final ValueChanged<String> onSelected;

  const _AnimatedNavigationMenu({
    required this.labels,
    required this.onSelected,
  });

  @override
  State<_AnimatedNavigationMenu> createState() =>
      _AnimatedNavigationMenuState();
}

class _AnimatedNavigationMenuState extends State<_AnimatedNavigationMenu> {
  bool _isOpen = false;

  void _closeMenu() {
    if (_isOpen) {
      setState(() => _isOpen = false);
    }
  }

  PopupMenuItem<String> _menuItem(String value, String label, IconData icon) {
    return PopupMenuItem<String>(
      value: value,
      height: 48,
      padding: EdgeInsets.zero,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: maroon.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 17, color: maroon),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: widget.labels['dashboard'],
      color: Colors.white,
      elevation: 10,
      shadowColor: Colors.black.withValues(alpha: 0.25),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: borderGrey),
      ),
      offset: const Offset(0, 8),
      onOpened: () => setState(() => _isOpen = true),
      onCanceled: _closeMenu,
      onSelected: (value) {
        _closeMenu();
        widget.onSelected(value);
      },
      icon: AnimatedScale(
        scale: _isOpen ? 0.88 : 1,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: AnimatedRotation(
          turns: _isOpen ? 0.25 : 0,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          child: const Icon(Icons.menu_rounded, color: Colors.white),
        ),
      ),
      itemBuilder: (context) => [
        _menuItem(
          'Dashboard',
          widget.labels['dashboard']!,
          Icons.dashboard_rounded,
        ),
        _menuItem(
          'Services',
          widget.labels['services']!,
          Icons.design_services_rounded,
        ),
        _menuItem(
          'Applications',
          widget.labels['applications']!,
          Icons.assignment_rounded,
        ),
        _menuItem(
          'Payments',
          widget.labels['payments']!,
          Icons.payments_rounded,
        ),
      ],
    );
  }
}

// HERO BANNER
class HeroBanner extends StatelessWidget {
  final String languageCode;

  const HeroBanner({super.key, this.languageCode = 'en'});

  @override
  Widget build(BuildContext context) {
    final copy =
        {
          'en': {
            'greeting': 'Welcome, Verified Citizen',
            'description': 'Welcome to our Unified Digital Gateway. We are committed to providing a seamless, transparent, and efficient administrative experience for all citizens.',
            'active': 'Active Complaints',
            'pending': 'Pending Appointment',
          },
          'si': {
            'greeting': 'සාදරයෙන් පිළිගනිමු, සත්‍යාපිත පුරවැසියා',
            'description': 'අපගේ ඒකාබද්ධ ඩිජිටල් ද්වාරය වෙත සාදරයෙන් පිළිගනිමු. සියලුම පුරවැසියන් සඳහා විනිවිදභාවයෙන් යුත් කාර්යක්ෂම පරිපාලන සේවාවක් ලබා දීමට අපි කැපවී සිටිමු.',
            'active': 'සක්‍රිය පැමිණිලි',
            'pending': 'පොරොත්තු හමුවීම',
          },
          'ta': {
            'greeting': 'வணக்கம், Verified Citizen',
            'description': 'எங்கள் ஒருங்கிணைந்த டிஜிட்டல் சேவைத் தளத்திற்கு உங்களை வரவேற்கிறோம். அனைத்து குடிமக்களுக்கும் வெளிப்படையான மற்றும் திறமையான நிர்வாக அனுபவத்தை வழங்க நாங்கள் உறுதிபூண்டுள்ளோம்.',
            'active': 'செயலில் உள்ள புகார்கள்',
            'pending': 'நிலுவை சந்திப்பு',
          },
        }[languageCode] ??
        {
          'greeting': 'Ayubowan, Chaminda Perera',
          'description': 'Manage your administrative requirements, track active applications, and contribute to the Homagama community from your digital dashboard.',
          'active': 'Active Complaints',
          'pending': 'Pending Appointment',
        };
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF5F2FA), Color(0xFFEFEAF6), Color(0xFFE8E1F2)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE9DFF4)),
        boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 3)],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -10,
            top: 5,
            bottom: 0,
            child: Opacity(
              opacity: 0.08,
              child: const Text('🏢', style: TextStyle(fontSize: 120)),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 9,
                runSpacing: 8,
                children: [
                  const Text(
                    'CITIZEN PORTAL',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: maroon,
                      letterSpacing: 1,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: const Color(0x268C1538)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified_user, size: 14, color: maroon),
                        SizedBox(width: 5),
                        Text(
                          'Verified Citizen',
                          style: TextStyle(
                            fontSize: 11,
                            color: maroon,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 17),
              Text(
                copy['greeting']!,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                copy['description']!,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.6,
                  color: Color(0xFF4B5563),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: HeroStatisticCard(
                      number: '2',
                      label: copy['active']!,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: HeroStatisticCard(
                      number: '1',
                      label: copy['pending']!,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => appointments.AppointmentsPage(
                              languageCode: languageCode,
                              openMyBookings: true,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// HERO STATISTIC CARD
class HeroStatisticCard extends StatelessWidget {
  final String number;
  final String label;
  final VoidCallback? onTap;

  const HeroStatisticCard({
    super.key,
    required this.number,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      constraints: const BoxConstraints(minHeight: 62),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 3)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              color: maroon,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label.toUpperCase(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.bold,
              color: textGrey,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: card,
      ),
    );
  }
}

// DIGITAL SERVICES SECTION
class DigitalServicesSection extends StatelessWidget {
  final String languageCode;

  const DigitalServicesSection({super.key, this.languageCode = 'en'});

  @override
  Widget build(BuildContext context) {
    final copy =
        {
          'en': {
            'title': 'Quick Citizen Services',
            'viewAll': 'View Details',
            'complaints': 'Citizen Complaints',
            'complaintsDesc': 'Report local issues, road repairs, street lighting, or waste problems directly to municipal authorities.',
            'appointments': 'Facility Booking',
            'appointmentsDesc': 'Reserve public grounds, town halls, sports complexes, and community centers online.',
            'letters': 'Letter Requests',
            'lettersDesc': 'Apply for character certificates, residency proofs, valuation reports, and official documents.',
          },
          'si': {
            'title': 'ක්ෂණික පුරවැසි සේවාවන්',
            'viewAll': 'විස්තර බලන්න',
            'complaints': 'පුරවැසි පැමිණිලි',
            'complaintsDesc': 'මාර්ග අලුත්වැඩියා, වීදි පහන් හෝ කසළ ගැටලු සෘජුවම ප්‍රාදේශීය සභාව වෙත දැනුම් දෙන්න.',
            'appointments': 'පහසුකම් වෙන්කරවා ගැනීම',
            'appointmentsDesc':
                'නිලධාරීන් සමඟ හමුවීම් සහ සභාවේ පහසුකම් වෙන්කරවා ගන්න.',
            'letters': 'ලිපි සහ සහතික ඉල්ලීම්',
            'lettersDesc': 'චරිත සහතික, පදිංචිය තහවුරු කිරීමේ සහතික සහ නිල ලේඛන සඳහා අයදුම් කරන්න.',
          },
          'ta': {
            'title': 'விரைவான குடிமக்கள் சேவைகள்',
            'viewAll': 'விவரங்களைப் பார்க்க',
            'complaints': 'குடிமக்கள் முறைப்பாடுகள்',
            'complaintsDesc': 'சாலை பழுதுபார்க்கும் பணிகள், தெரு விளக்குகள் அல்லது கழிவுப் பிரச்சினைகளை நேரடியாக பிரதேச சபைக்குத் தெரியப்படுத்துங்கள்.',
            'appointments': 'சந்திப்புகள் & முன்பதிவுகள்',
            'appointmentsDesc': 'அதிகாரிகளுடன் சந்திப்பை திட்டமிடுங்கள்.',
            'letters': 'கடிதக் கோரிக்கைகள்',
            'lettersDesc': 'நன்னடத்தைச் சான்றிதழ்கள், வசிப்பிடச் சான்றிதழ்கள் மற்றும் அதிகாரபூர்வ ஆவணங்களுக்கு விண்ணப்பிக்கவும்.',
          },
        }[languageCode] ??
        {
          'title': 'Digital Services',
          'viewAll': 'View All Services',
          'complaints': 'Complaints',
          'complaintsDesc': 'Street lights, waste, or roads.',
          'appointments': 'Appointments & Reservations',
          'appointmentsDesc': 'Schedule a meet with officials.',
          'letters': 'Letters',
          'lettersDesc': 'Real-time application tracking.',
        };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                copy['title']!,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        services.ServicesPage(languageCode: languageCode),
                  ),
                );
              },
              child: Text(
                copy['viewAll']!,
                style: const TextStyle(
                  color: maroon,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 520 ? 3 : 1;
            final cards = [
              ServiceCard(
                icon: Icons.warning_amber_rounded,
                title: copy['complaints']!,
                description: copy['complaintsDesc']!,
                languageCode: languageCode,
                isComplaint: true,
                compact: columns == 3,
              ),
              ServiceCard(
                icon: Icons.calendar_month_outlined,
                title: copy['appointments']!,
                description: copy['appointmentsDesc']!,
                languageCode: languageCode,
                isComplaint: false,
                isAppointment: true,
                compact: columns == 3,
              ),
              ServiceCard(
                icon: Icons.description_outlined,
                title: copy['letters']!,
                description: copy['lettersDesc']!,
                languageCode: languageCode,
                isComplaint: false,
                isLetterRequest: true,
                compact: columns == 3,
              ),
            ];

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: cards.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: columns == 3 ? 136 : 116,
              ),
              itemBuilder: (context, index) => cards[index],
            );
          },
        ),
      ],
    );
  }
}

// SERVICE CARD
class ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String languageCode;
  final bool isComplaint;
  final bool isAppointment;
  final bool isLetterRequest;
  final bool compact;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.languageCode,
    required this.isComplaint,
    this.isAppointment = false,
    this.isLetterRequest = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => isComplaint
                  ? complaints.ComplaintsPage(languageCode: languageCode)
                  : isAppointment
                  ? appointments.AppointmentsPage(languageCode: languageCode)
                  : isLetterRequest
                  ? letters.LettersPage(languageCode: languageCode)
                  : services.ServicesPage(languageCode: languageCode),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderGrey),
          ),
          child: compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(icon, color: maroon, size: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Expanded(
                      child: Text(
                        description,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 9,
                          height: 1.35,
                          color: textGrey,
                        ),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(icon, color: maroon, size: 25),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            description,
                            style: const TextStyle(
                              fontSize: 11,
                              height: 1.4,
                              color: textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios,
                      color: textGrey,
                      size: 13,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

// STATUS UPDATES SECTION
class StatusUpdatesSection extends StatelessWidget {
  final String languageCode;

  const StatusUpdatesSection({super.key, this.languageCode = 'en'});

  static const List<Map<String, String>> updates = [
    {
      'time': 'Today, 09:45 AM',
      'title': 'Application #HMG-4521 Approved',
      'description': 'Your building permit request has been reviewed and approved by the engineering department.',
    },
    {
      'time': 'Yesterday, 04:20 PM',
      'title': 'Waste Collection Update',
      'description': 'Standard route delayed by 2 hours in Zone 04 due to heavy rain. Please keep bins secured.',
    },
    {
      'time': '2 days ago',
      'title': 'Appointment Reminder',
      'description': "Your meeting with the Chairman's Secretary is confirmed for Wednesday at 10:30 AM.",
    },
    {
      'time': '3 days ago',
      'title': 'Inquiry Resolved',
      'description': 'Ticket #CR-882: The street lamp on 4th Cross Lane has been replaced.',
    },
  ];

  String _localizedUpdate(int index, String field) {
    final english = updates[index][field]!;
    if (languageCode != 'ta') {
      if (languageCode == 'si') {
        const sinhala = [
          [
            'අද, පෙ.ව. 09:45',
            'අයදුම්පත #HMG-4521 අනුමත කරන ලදී',
            'ඔබගේ ගොඩනැගිලි බලපත්‍ර ඉල්ලීම ඉංජිනේරු අංශය විසින් සමාලෝචනය කර අනුමත කරන ලදී.',
          ],
          [
            'ඊයේ, ප.ව. 04:20',
            'කසළ එකතු කිරීමේ යාවත්කාලීනය',
            'අධික වැස්ස හේතුවෙන් 04 කලාපයේ සම්මත මාර්ගය පැය 2කින් ප්‍රමාද වී ඇත.',
          ],
          [
            'දින 2කට පෙර',
            'හමුවීම් මතක් කිරීම',
            'සභාපතිගේ ලේකම් සමඟ හමුව බදාදා පෙ.ව. 10:30 ට තහවුරු කර ඇත.',
          ],
          [
            'දින 3කට පෙර',
            'විමසුම විසඳා ඇත',
            'ටිකට් #CR-882: හතරවන මංතීරු තීරයේ වීදි පහන් පහළ ගාල් කර ඇත.',
          ],
        ];
        return sinhala[index][_fieldIndex(field)];
      }
      return english;
    }
    const tamil = [
      [
        'இன்று, மு.ப. 09:45',
        'விண்ணப்பம் #HMG-4521 அங்கீகரிக்கப்பட்டது',
        'உங்கள் கட்டிட அனுமதி கோரிக்கை பொறியியல் துறையால் மதிப்பாய்வு செய்யப்பட்டு அங்கீகரிக்கப்பட்டது.',
      ],
      [
        'நேற்று, பி.ப. 04:20',
        'கழிவு சேகரிப்பு புதுப்பிப்பு',
        'கடுமையான மழை காரணமாக 04 வது மண்டலத்தில் வழக்கமான சேகரிப்பு 2 மணி நேரம் தாமதமாக உள்ளது.',
      ],
      [
        '2 நாட்களுக்கு முன்பு',
        'நியமன நினைவூட்டல்',
        'தலைவரின் செயலாளர் சந்திப்பு புதன்கிழமை மு.ப. 10:30க்கு உறுதிசெய்யப்பட்டுள்ளது.',
      ],
      [
        '3 நாட்களுக்கு முன்பு',
        'விசாரணை தீர்க்கப்பட்டது',
        'டிக்கெட் #CR-882: 4வது குறுக்குத் தெருவின் தெரு விளக்கு மாற்றப்பட்டுள்ளது.',
      ],
    ];
    return tamil[index][_fieldIndex(field)];
  }

  int _fieldIndex(String field) =>
      field == 'time' ? 0 : (field == 'title' ? 1 : 2);

  @override
  Widget build(BuildContext context) {
    final labels =
        {
          'en': {
            'title': 'My Recent Activities',
            'history': 'View Notification History',
          },
          'si': {
            'title': 'මගේ මෑතකාලීන ක්‍රියාකාරකම්',
            'history': 'සියලු දැනුම්දීම් බලන්න',
          },
          'ta': {
            'title': 'எனது சமீபத்திய செயல்பாடுகள்',
            'history': 'அறிவிப்பு வரலாற்றைக் காண்க',
          },
        }[languageCode] ??
        {'title': 'Status Updates', 'history': 'View Notification History'};
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderGrey),
        boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 3)],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(17),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    labels['title']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                ),
                const Icon(Icons.history, color: textGrey, size: 20),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFF3F4F6)),
          Padding(
            padding: const EdgeInsets.all(17),
            child: Column(
              children: List.generate(
                updates.length,
                (index) => StatusTimelineItem(
                  time: _localizedUpdate(index, 'time'),
                  title: _localizedUpdate(index, 'title'),
                  description: _localizedUpdate(index, 'description'),
                  isLast: index == updates.length - 1,
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    languageCode == 'si'
                        ? 'සම්පූර්ණ දැනුම්දීම් ඉතිහාසය පෙන්වමින්.'
                        : 'Showing full notification history...',
                  ),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: const BoxDecoration(
                color: Color(0xFFF9FAFB),
                border: Border(top: BorderSide(color: Color(0xFFF3F4F6))),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(16),
                ),
              ),
              child: Text(
                labels['history']!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: maroon,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// TIMELINE ITEM
class StatusTimelineItem extends StatelessWidget {
  final String time;
  final String title;
  final String description;
  final bool isLast;

  const StatusTimelineItem({
    super.key,
    required this.time,
    required this.title,
    required this.description,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 2,
            margin: EdgeInsets.only(bottom: isLast ? 0 : 17),
            color: maroon,
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    time.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9CA3AF),
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 10,
                      height: 1.4,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// NEWS SECTION
class NewsSection extends StatefulWidget {
  final String languageCode;

  const NewsSection({super.key, this.languageCode = 'en'});

  @override
  State<NewsSection> createState() => _NewsSectionState();
}

class _NewsSectionState extends State<NewsSection> {
  int _newsOffset = 0;

  static const List<NewsItemData> _news = [
    NewsItemData(
      tag: 'Development',
      title: 'New Community Center Opening',
      description: 'The Phase II expansion of the Homagama Digital Center is now complete and open to all public members for digital literacy courses.',
      linkText: 'Read Full Story',
      tagColor: Color(0xFF0F3B7D),
      overlayColor: Color(0xCC172554),
    ),
    NewsItemData(
      tag: 'Public Notice',
      title: 'Town Hall Meeting: Road Planning',
      description: 'Join us this Friday at the Main Hall to discuss the proposed bypass route and provide your valuable community feedback.',
      linkText: 'Register Attendance',
      tagColor: Color(0xFFB34000),
      overlayColor: Color(0xCC451A03),
    ),
    NewsItemData(
      tag: 'Sustainability',
      title: 'Solar Initiative Phase 1',
      description: 'Homagama is moving towards a greener future with the installation of solar panels across 15 municipal office buildings.',
      linkText: 'View Roadmap',
      tagColor: Color(0xFF2E6B35),
      overlayColor: Color(0xCC064E3B),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final title = {
      'en': 'Latest Announcements',
      'si': 'නවීනතම නිවේදන',
      'ta': 'குடிமக்கள் செய்திகள் மற்றும் அறிவிப்புகள்',
    }[widget.languageCode]!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
            ),
            _newsNavigationButton(
              icon: Icons.chevron_left,
              onPressed: () => setState(() {
                _newsOffset = (_newsOffset - 1 + _news.length) % _news.length;
              }),
            ),
            const SizedBox(width: 4),
            _newsNavigationButton(
              icon: Icons.chevron_right,
              onPressed: () => setState(() {
                _newsOffset = (_newsOffset + 1) % _news.length;
              }),
            ),
          ],
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 700 ? 3 : 1;

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _news.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: columns == 1 ? 350 : 276,
              ),
              itemBuilder: (context, index) {
                return NewsCard(
                  item: _news[(_newsOffset + index) % _news.length],
                  languageCode: widget.languageCode,
                );
              },
            );
          },
        ),
      ],
    );
  }

  Widget _newsNavigationButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        border: Border.all(color: borderGrey),
        borderRadius: BorderRadius.circular(7),
      ),
      child: IconButton(
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        iconSize: 18,
        color: textGrey,
        icon: Icon(icon),
      ),
    );
  }
}

// NEWS DATA
class NewsItemData {
  final String tag;
  final String title;
  final String description;
  final String linkText;
  final Color tagColor;
  final Color overlayColor;

  const NewsItemData({
    required this.tag,
    required this.title,
    required this.description,
    required this.linkText,
    required this.tagColor,
    required this.overlayColor,
  });
}

// NEWS CARD
class NewsCard extends StatelessWidget {
  final NewsItemData item;
  final String languageCode;

  const NewsCard({super.key, required this.item, required this.languageCode});

  @override
  Widget build(BuildContext context) {
    final isSinhala = languageCode == 'si';
    final isTamil = languageCode == 'ta';
    final localizedTag = isTamil
        ? switch (item.tag) {
            'Development' => 'மேம்பாடு',
            'Public Notice' => 'பொது அறிவிப்பு',
            'Sustainability' => 'நிலைத்தன்மை',
            _ => item.tag,
          }
        : isSinhala
        ? switch (item.tag) {
            'Development' => 'සංවර්ධනය',
            'Public Notice' => 'පොදු දැනුම්දීම',
            'Sustainability' => 'තිරසාරත්වය',
            _ => item.tag,
          }
        : item.tag;
    final localizedTitle = isTamil
        ? switch (item.title) {
            'New Community Center Opening' => 'புதிய சமூக மைய திறப்பு',
            'Town Hall Meeting: Road Planning' =>
              'நகர மன்ற கூட்டம்: சாலை திட்டமிடல்',
            'Solar Initiative Phase 1' => 'சூரியத் திட்டம் - கட்டம் 1',
            _ => item.title,
          }
        : isSinhala
        ? switch (item.title) {
            'New Community Center Opening' =>
              'නව ප්‍රජා මධ්‍යස්ථානය විවෘත කිරීම',
            'Town Hall Meeting: Road Planning' =>
              'නගර ශාලා රැස්වීම: මාර්ග සැලසුම් කිරීම',
            'Solar Initiative Phase 1' =>
              'සූර්ය බලශක්ති සංවර්ධන ව්‍යාපාරය - 1 වටය',
            _ => item.title,
          }
        : item.title;
    final localizedDescription = isTamil
        ? switch (item.title) {
            'New Community Center Opening' => 'ஹோமகம டிஜிட்டல் மையத்தின் இரண்டாம் கட்ட விரிவாக்கம் முடிந்து அனைவருக்கும் திறக்கப்பட்டுள்ளது.',
            'Town Hall Meeting: Road Planning' => 'முன்மொழியப்பட்ட மாற்றுப் பாதை குறித்து விவாதிக்கவும் உங்கள் கருத்துகளை வழங்கவும் வெள்ளிக்கிழமை மைய மண்டபத்தில் சேருங்கள்.',
            'Solar Initiative Phase 1' => '15 நகரசபை அலுவலகங்களில் சூரியப் பலகைகள் நிறுவப்பட்டு ஹோமகம பச்சையான எதிர்காலத்தை நோக்கி நகருகிறது.',
            _ => item.description,
          }
        : isSinhala
        ? switch (item.title) {
            'New Community Center Opening' => 'හෝමාගම ඩිජිටල් කේන්ද්‍රයේ දෙවන අදියර පුළුල් කිරීම සම්පූර්ණ වී සියලුම පුරවැසියන් සඳහා විවෘත කර ඇත.',
            'Town Hall Meeting: Road Planning' => 'යෝජිත මංතීරු මාර්ගය සාකච්ඡා කිරීමට සහ ප්‍රජා අදහස් ලබා දීමට සිකුරාදා ප්‍රධාන ශාලාවේදී එක්වන්න.',
            'Solar Initiative Phase 1' => 'නාගරික කාර්යාල ගොඩනැගිලි 15ක් පුරා සූර්ය පැනල සවිකිරීමෙන් හෝමාගම වඩා හරිත අනාගතයක් කරා ගමන් කරයි.',
            _ => item.description,
          }
        : item.description;
    final localizedLink = isTamil
        ? switch (item.linkText) {
            'Read Full Story' => 'முழு செய்தியைக் காண்க',
            'Register Attendance' => 'பங்கேற்பை பதிவு செய்யவும்',
            'View Roadmap' => 'திட்ட வரைபடத்தை காண்க',
            _ => item.linkText,
          }
        : isSinhala
        ? switch (item.linkText) {
            'Read Full Story' => 'සම්පූර්ණ කතාව කියවන්න',
            'Register Attendance' => 'සහභාගීත්වය ලියාපදිංචි කරන්න',
            'View Roadmap' => 'සැලසුම් සිතියම බලන්න',
            _ => item.linkText,
          }
        : item.linkText;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderGrey),
        boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 3)],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 130,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/pradeshiyasabha.png', fit: BoxFit.cover),
                Container(color: item.overlayColor.withValues(alpha: 0.65)),
                Positioned(
                  top: 15,
                  left: 15,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: item.tagColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      localizedTag,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localizedTitle,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Expanded(
                    child: Text(
                      localizedDescription,
                      style: const TextStyle(
                        fontSize: 10,
                        height: 1.45,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            languageCode == 'si'
                                ? '$localizedTitle කියවමින්'
                                : 'Reading story: $localizedTitle',
                          ),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Expanded(
                          child: Text(
                            localizedLink,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: maroon,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.arrow_forward,
                          size: 13,
                          color: maroon,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FooterSection extends StatelessWidget {
  final String languageCode;

  const FooterSection({super.key, required this.languageCode});

  @override
  Widget build(BuildContext context) {
    final isSinhala = languageCode == 'si';
    final isTamil = languageCode == 'ta';
    final headingColor = Colors.white;
    final detailColor = const Color(0xFFD1D5DB);
    final headings = isTamil
        ? const ['தொடர்பு தகவல்', 'விரைவுச் சுட்டிகள்', 'முக்கிய சுட்டிகள்']
        : (isSinhala
              ? const ['සම්බන්ධීකරණ තොරතුරු', 'ක්ෂණික පිවිසුම්', 'වැදගත් සබැඳි']
              : const [
                  'Contact Information',
                  'Quick Links',
                  'Important Links',
                ]);

    return Container(
      width: double.infinity,
      color: const Color(0xFF171717),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 980),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 28, 28, 18),
            child: Column(
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 700;
                    final sections = [
                      _footerContact(
                        context,
                        title: headings[0],
                        headingColor: headingColor,
                        detailColor: detailColor,
                        isSinhala: isSinhala,
                        isTamil: isTamil,
                      ),
                      _footerLinkColumn(
                        context,
                        title: headings[1],
                        links: isTamil
                            ? const [
                                'முகப்பு',
                                'அறிமுகம்',
                                'RTI அதிகாரிகள்',
                                'காட்சியகம்',
                                'பதிவிறக்கங்கள்',
                                'தொடர்பு',
                              ]
                            : (isSinhala
                                  ? const [
                                      'මුල් පිටුව',
                                      'හැඳින්වීම',
                                      'RTI නිලධාරීන්',
                                      'ගැලරිය',
                                      'බාගත කිරීම්',
                                      'සම්බන්ධ වන්න',
                                    ]
                                  : const [
                                      'Home',
                                      'Introduction',
                                      'RTI Officers',
                                      'Gallery',
                                      'Downloads',
                                      'Contact Us',
                                    ]),
                        headingColor: headingColor,
                        detailColor: detailColor,
                      ),
                      _footerLinkColumn(
                        context,
                        title: headings[2],
                        links: isTamil
                            ? const [
                                'இலங்கை அரசு இணைய தளம்',
                                'நகர அபிவிருத்தி அதிகாரசபை',
                                'Government Information Center',
                                'பாதுகாப்பு அமைச்சு',
                                'தேசிய மற்றும் பிராந்திய அமைச்சகம்',
                                'ஆளுகை அமைச்சகம்',
                              ]
                            : const [
                                'ශ්‍රී ලංකා රජයේ නිල අන්තර්ජාල බිහිදොර',
                                'නාගරික සංවර්ධන අධිකාරිය',
                                'රාජ්‍ය තොරතුරු කේන්ද්‍රය',
                                'ආරක්ෂක අමාත්‍යාංශය',
                                'පළාත් පාලන හා පළාත් සභා අමාත්‍යාංශය',
                                'රාජ්‍ය පරිපාලන, පළාත් පාලන හා ප්‍රජාතන්ත්‍රීය පාලනය පිළිබඳ අමාත්‍යාංශය',
                              ],
                        headingColor: headingColor,
                        detailColor: detailColor,
                      ),
                    ];

                    if (isWide) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (var index = 0; index < sections.length; index++)
                            Expanded(
                              flex: index == 0 ? 1 : 1,
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: index == sections.length - 1 ? 0 : 32,
                                ),
                                child: sections[index],
                              ),
                            ),
                        ],
                      );
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var index = 0; index < sections.length; index++)
                          Padding(
                            padding: EdgeInsets.only(
                              bottom: index == sections.length - 1 ? 0 : 24,
                            ),
                            child: sections[index],
                          ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 22),
                const Divider(color: Color(0xFF303030), height: 1),
                const SizedBox(height: 14),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: 18,
                  runSpacing: 8,
                  children: [
                    Text(
                      isSinhala
                          ? 'හිමිකම් © 2025 හෝමාගම ප්‍රාදේශීය සභාව. සියලුම හිමිකම් ඇවිරිණි. පුරවැසි බලගැන්වීම සහ ඩිජිටල් පරිවර්තනය වෙනුවෙන් නිර්මාණය කර ඇත.'
                          : 'Copyright © 2025 Homagama Pradeshiya Sabha. All rights reserved. Designed for Citizen Empowerment & Digital Transformation.',
                      style: TextStyle(color: detailColor, fontSize: 9),
                    ),
                    Text(
                      'Concept, Design & Development by SLT',
                      style: TextStyle(color: detailColor, fontSize: 9),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _footerContact(
    BuildContext context, {
    required String title,
    required Color headingColor,
    required Color detailColor,
    required bool isSinhala,
    required bool isTamil,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _footerHeading(title, headingColor),
        const SizedBox(height: 12),
        Text(
          'හෝමාගම ප්‍රාදේශීය සභාව,\nඋසාවිය පාර,\nහෝමාගම',
          style: TextStyle(color: detailColor, fontSize: 10, height: 1.65),
        ),
        const SizedBox(height: 8),
        Text(
          '${isTamil ? 'தொலைபேசி' : (isSinhala ? 'දුරකථනය' : 'Phone')}: +94 11 285 5230 / +94 11 275 5108',
          style: TextStyle(color: detailColor, fontSize: 10),
        ),
        const SizedBox(height: 5),
        Wrap(
          children: [
            Text(
              '${isTamil ? 'மின்னஞ்சல்' : (isSinhala ? 'විද්‍යුත් තැපෑල' : 'Email')}: ',
              style: TextStyle(color: detailColor, fontSize: 10),
            ),
            Text(
              'homagamapradeshiyasabawa@gmail.com',
              style: TextStyle(color: detailColor, fontSize: 10),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _footerSocialIcon(FontAwesomeIcons.facebookF),
            const SizedBox(width: 8),
            _footerSocialIcon(FontAwesomeIcons.youtube),
            const SizedBox(width: 8),
            _footerSocialIcon(FontAwesomeIcons.instagram),
          ],
        ),
      ],
    );
  }

  Widget _footerLinkColumn(
    BuildContext context, {
    required String title,
    required List<String> links,
    required Color headingColor,
    required Color detailColor,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _footerHeading(title, headingColor),
        const SizedBox(height: 10),
        for (final link in links)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              link,
              style: TextStyle(color: detailColor, fontSize: 10, height: 1.3),
            ),
          ),
      ],
    );
  }

  Widget _footerHeading(String title, Color color) {
    return Text(
      title,
      style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.bold),
    );
  }

  Widget _footerSocialIcon(FaIconData icon) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF374151)),
        borderRadius: BorderRadius.circular(5),
      ),
      child: FaIcon(icon, color: const Color(0xFFD1D5DB), size: 16),
    );
  }
}
