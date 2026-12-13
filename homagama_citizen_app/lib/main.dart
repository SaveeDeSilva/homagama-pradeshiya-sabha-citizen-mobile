import 'package:flutter/material.dart';

import 'appointments_page.dart' as appointments;
import 'applications_page.dart' as applications;
import 'complaints_page.dart' as complaints;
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
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeroBanner(languageCode: languageCode),
                    const SizedBox(height: 28),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        if (constraints.maxWidth >= 700) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 8,
                                child: DigitalServicesSection(
                                  languageCode: languageCode,
                                ),
                              ),
                              const SizedBox(width: 24),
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
                            DigitalServicesSection(languageCode: languageCode),
                            const SizedBox(height: 28),
                            StatusUpdatesSection(languageCode: languageCode),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 32),
                    NewsSection(languageCode: languageCode),
                  ],
                ),
              ),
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

  const PortalHeader({super.key, this.languageCode = 'en'});

  void _showHelp(BuildContext context) {
    final isSinhala = languageCode == 'si';
    final isTamil = languageCode == 'ta';
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(isSinhala ? 'උදව් සහ නිතර අසන ප්‍රශ්න' : 'Help & FAQ'),
        content: Text(
          isSinhala
              ? 'පුරවැසි සේවා, අයදුම්පත් හෝ ගෙවීම් පිළිබඳ සහාය සඳහා +94 11 285 5230 අමතන්න.'
              : 'For support with citizen services, applications or payments, call +94 11 285 5230.',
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
        title: Text(isSinhala ? 'සත්‍යාපිත පුරවැසියා' : 'Verified Citizen'),
        content: Text(
          isSinhala
              ? 'ජාතික හැඳුනුම්පත් අංකය: 199012345678\nදුරකථන අංකය: +94 71 234 5678'
              : 'NIC: 199012345678\n+94 71 234 5678',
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

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Image.asset(
                'assets/logo.png',
                width: 42,
                height: 38,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      labels['portal']!,
                      style: const TextStyle(
                        color: maroon,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 3),
                    Row(
                      children: [
                        Icon(Icons.verified, color: maroon, size: 13),
                        SizedBox(width: 4),
                        Text(
                          labels['verified']!,
                          style: const TextStyle(fontSize: 10, color: textGrey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => _showHelp(context),
                icon: const Icon(Icons.help_outline, color: maroon),
              ),
              IconButton(
                onPressed: () => _showProfile(context),
                icon: const Icon(Icons.account_circle_outlined, color: maroon),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          child: Row(
            children: [
              const Icon(Icons.phone, color: maroon, size: 16),
              const SizedBox(width: 6),
              const Expanded(
                child: Text('+94 11 285 5230', style: TextStyle(fontSize: 11)),
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) => HomePage(languageCode: value),
                    ),
                  );
                },
                child: Row(
                  children: [
                    const Icon(Icons.language, color: maroon, size: 17),
                    const SizedBox(width: 4),
                    Text(
                      labels['language']!,
                      style: const TextStyle(fontSize: 11),
                    ),
                    const Icon(Icons.arrow_drop_down, color: maroon),
                  ],
                ),
                itemBuilder: (context) => [
                  PopupMenuItem(value: 'en', child: Text('English')),
                  PopupMenuItem(value: 'si', child: Text('සිංහල')),
                  PopupMenuItem(value: 'ta', child: Text('தமிழ்')),
                ],
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          color: maroon,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          child: Row(
            children: [
              PopupMenuButton<String>(
                icon: const Icon(Icons.menu, color: Colors.white),
                onSelected: (value) {
                  if (value == 'Services') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            services.ServicesPage(languageCode: languageCode),
                      ),
                    );
                  } else if (value == 'Applications') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => applications.ApplicationsPage(
                          languageCode: languageCode,
                        ),
                      ),
                    );
                  } else if (value == 'Payments') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            payments.PaymentsPage(languageCode: languageCode),
                      ),
                    );
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'Dashboard',
                    child: Text(labels['dashboard']!),
                  ),
                  PopupMenuItem(
                    value: 'Services',
                    child: Text(labels['services']!),
                  ),
                  PopupMenuItem(
                    value: 'Applications',
                    child: Text(labels['applications']!),
                  ),
                  PopupMenuItem(
                    value: 'Payments',
                    child: Text(labels['payments']!),
                  ),
                ],
              ),
              Expanded(
                child: Text(
                  labels['dashboard']!,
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
            'greeting': 'Ayubowan, Chaminda Perera',
            'description': 'Manage your administrative requirements, track active applications, and contribute to the Homagama community from your digital dashboard.',
            'active': 'Active Complaints',
            'pending': 'Pending Appointment',
          },
          'si': {
            'greeting': 'සාදරයෙන් පිළිගනිමු, Verified Citizen',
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
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.verified_user, size: 14, color: maroon),
                        const SizedBox(width: 5),
                        Text(
                          languageCode == 'ta'
                              ? 'சரிபார்க்கப்பட்ட குடிமகன்'
                              : 'Verified Citizen',
                          style: const TextStyle(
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

  const HeroStatisticCard({
    super.key,
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 94),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 13),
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
              fontSize: 29,
              fontWeight: FontWeight.w800,
              color: maroon,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label.toUpperCase(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: textGrey,
              letterSpacing: 0.6,
            ),
          ),
        ],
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
            'viewAll': 'View All Services',
            'complaints': 'Complaints',
            'complaintsDesc': 'Street lights, waste, or roads.',
            'appointments': 'Appointments & Reservations',
            'appointmentsDesc': 'Schedule a meet with officials.',
            'letters': 'Letters & Certificates',
            'lettersDesc': 'Apply for official documents and certificates.',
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
            final columns = constraints.maxWidth >= 600 ? 3 : 1;

            return GridView.count(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: columns == 1 ? 2.6 : 0.95,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ServiceCard(
                  icon: Icons.warning_amber_rounded,
                  title: copy['complaints']!,
                  description: copy['complaintsDesc']!,
                  languageCode: languageCode,
                  isComplaint: true,
                ),
                ServiceCard(
                  icon: Icons.calendar_month_outlined,
                  title: copy['appointments']!,
                  description: copy['appointmentsDesc']!,
                  languageCode: languageCode,
                  isComplaint: false,
                  isAppointment: true,
                ),
                ServiceCard(
                  icon: Icons.description_outlined,
                  title: copy['letters']!,
                  description: copy['lettersDesc']!,
                  languageCode: languageCode,
                  isComplaint: false,
                  isApplication: true,
                ),
              ],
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
  final bool isApplication;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.languageCode,
    required this.isComplaint,
    this.isAppointment = false,
    this.isApplication = false,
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
                  : isApplication
                  ? applications.ApplicationsPage(languageCode: languageCode)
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
          child: Row(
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
              const Icon(Icons.arrow_forward_ios, color: textGrey, size: 13),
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

  @override
  Widget build(BuildContext context) {
    final labels =
        {
          'en': {
            'title': 'Status Updates',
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
                const Text('⏱️', style: TextStyle(fontSize: 19)),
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
                  time: updates[index]['time']!,
                  title: updates[index]['title']!,
                  description: updates[index]['description']!,
                  isLast: index == updates.length - 1,
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Showing full notification history...'),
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
          Column(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: maroon,
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(width: 2, color: const Color(0xFFE5D4DB)),
                ),
            ],
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 21),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    time.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9CA3AF),
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 11,
                      height: 1.5,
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
class NewsSection extends StatelessWidget {
  final String languageCode;

  const NewsSection({super.key, this.languageCode = 'en'});

  static const List<NewsItemData> news = [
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
      'en': 'Civic News & Announcements',
      'si': 'නවීනතම නිවේදන',
      'ta': 'சமீபத்திய அறிவிப்புகள்',
    }[languageCode] ?? 'Civic News & Announcements';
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
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.chevron_left, color: textGrey),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.chevron_right, color: textGrey),
            ),
          ],
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 800 ? 3 : 1;

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: news.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: columns == 1 ? 380 : 430,
              ),
              itemBuilder: (context, index) {
                return NewsCard(item: news[index]);
              },
            );
          },
        ),
      ],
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

  const NewsCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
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
            height: 165,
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
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: item.tagColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      item.tag,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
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
              padding: const EdgeInsets.all(17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Expanded(
                    child: Text(
                      item.description,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.6,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Reading story: ${item.title}')),
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.linkText,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: maroon,
                          ),
                        ),
                        const SizedBox(width: 7),
                        const Icon(
                          Icons.arrow_forward,
                          size: 15,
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
