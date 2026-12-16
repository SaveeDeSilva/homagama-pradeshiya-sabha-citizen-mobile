import 'package:flutter/material.dart';

import 'appointments_page.dart';
import 'complaints_page.dart';
import 'letters_page.dart';
import 'main.dart' as portal;

const Color maroon = Color(0xFF8C1538);
const Color pageBackground = Color(0xFFF9FAFB);

class ServicesPage extends StatefulWidget {
  final String languageCode;

  const ServicesPage({super.key, this.languageCode = 'en'});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  final TextEditingController _searchController = TextEditingController();

  String searchQuery = '';

  Map<String, String> get copy => widget.languageCode == 'ta'
      ? {
          'title': 'டிஜிட்டல் குடிமக்கள் சேவைகள்',
          'description': 'எங்கள் ஒருங்கிணைந்த நுழைவாயில் மூலம் அத்தியாவசிய நகராட்சி சேவைகளை அணுகுங்கள், விண்ணப்பங்களை கண்காணியுங்கள் மற்றும் பிரதேச சபையுடன் இணையுங்கள்.',
          'searchLabel': 'சேவைகளை வடிகட்டு',
          'searchHint': 'சேவைகளைத் தேடுங்கள்...',
          'noServices': 'No services found',
          'trySearch': 'Try searching with a different keyword.',
          'complaints': 'குடிமக்கள் முறைப்பாடுகள்',
          'complaintsDescription': 'சாலை பழுதுபார்க்கும் பணிகள், தெரு விளக்குகள் அல்லது கழிவுப் பிரச்சினைகளை நேரடியாக பிரதேச சபைக்குத் தெரியப்படுத்துங்கள்.',
          'appointments': 'Appointments & Reservations',
          'appointmentsDescription':
              'Schedule appointments with officials and reserve facilities offered by the Pradeshiya Sabha.',
          'letters': 'கடிதக் கோரிக்கைகள்',
          'lettersDescription': 'நன்னடத்தைச் சான்றிதழ்கள், வசிப்பிடச் சான்றிதழ்கள் மற்றும் அதிகாரபூர்வ ஆவணங்களுக்கு விண்ணப்பிக்கவும்.',
          'services': 'சேவைகள்',
          'selected': 'selected',
        }
      : widget.languageCode == 'si'
      ? {
          'title': 'ඩිජිටල් පුරවැසි සේවාවන්',
          'description': 'අපගේ ඒකාබද්ධ ද්වාරය හරහා අත්‍යවශ්‍ය නාගරික සේවාවන් වෙත පිවිසෙන්න, අයදුම්පත් නිරීක්ෂණය කරන්න සහ ප්‍රාදේශීය සභාව සමඟ සම්බන්ධ වන්න.',
          'searchLabel': 'සේවාවන් පෙරහන',
          'searchHint': 'සේවාවන් සොයන්න...',
          'noServices': 'සේවාවන් හමු නොවීය',
          'trySearch': 'වෙනත් වචනයක් භාවිතයෙන් සොයන්න.',
          'complaints': 'පුරවැසි පැමිණිලි',
          'complaintsDescription': 'මාර්ග අලුත්වැඩියා, වීදි පහන් හෝ කසළ ගැටලු සෘජුවම ප්‍රාදේශීය සභාව වෙත දැනුම් දෙන්න.',
          'appointments': 'පහසුකම් වෙන්කරවා ගැනීම',
          'appointmentsDescription':
              'නිලධාරීන් සමඟ හමුවීම් සහ සභාවේ පහසුකම් වෙන්කරවා ගන්න.',
          'letters': 'ලිපි සහ සහතික ඉල්ලීම්',
          'lettersDescription': 'චරිත සහතික, පදිංචිය තහවුරු කිරීමේ සහතික සහ නිල ලේඛන සඳහා අයදුම් කරන්න.',
          'services': 'සේවාවන්',
          'selected': 'තෝරා ගන්නා ලදී',
        }
      : {
          'title': 'Digital Citizen Services',
          'description': 'Access essential municipal services, track applications, and engage with the Homagama community through our unified portal.',
          'searchLabel': 'Filter assets',
          'searchHint': 'Search facilities...',
          'noServices': 'No services found',
          'trySearch': 'Try searching with a different keyword.',
          'complaints': 'Citizen Complaints',
          'complaintsDescription': 'Report local issues, road repairs, street lighting, or waste problems directly to municipal authorities.',
          'appointments': 'Facility Booking',
          'appointmentsDescription': 'Reserve public grounds, town halls, sports complexes, and community centers online.',
          'letters': 'Letter Requests',
          'lettersDescription': 'Apply for character certificates, residency proofs, valuation reports, and official documents.',
          'services': 'Services',
          'selected': 'selected',
        };

  List<Map<String, dynamic>> get services => [
    {
      'title': copy['complaints']!,
      'description': copy['complaintsDescription']!,
      'category': 'Complaints',
      'icon': Icons.report_problem_outlined,
    },
    {
      'title': copy['appointments']!,
      'description': copy['appointmentsDescription']!,
      'category': 'Appointments',
      'icon': Icons.calendar_month_outlined,
    },
    {
      'title': copy['letters']!,
      'description': copy['lettersDescription']!,
      'category': 'Letters',
      'icon': Icons.description_outlined,
    },
  ];

  List<Map<String, dynamic>> get filteredServices {
    return services.where((service) {
      final matchesSearch =
          service['title'].toString().toLowerCase().contains(searchQuery) ||
          service['description'].toString().toLowerCase().contains(searchQuery);

      return matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void openService(Map<String, dynamic> service) {
    if (service['category'] == 'Complaints') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ComplaintsPage(languageCode: widget.languageCode),
        ),
      );
    } else if (service['category'] == 'Appointments') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              AppointmentsPage(languageCode: widget.languageCode),
        ),
      );
    } else if (service['category'] == 'Letters') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LettersPage(languageCode: widget.languageCode),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${service['title']} ${copy['selected']}'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBackground,
      body: SafeArea(
        child: Column(
          children: [
            portal.PortalHeader(languageCode: widget.languageCode),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 900),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 26, 20, 28),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                copy['title']!,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                copy['description']!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF6B7280),
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Divider(
                                height: 1,
                                color: Color(0xFFE5E7EB),
                              ),
                              const SizedBox(height: 26),
                              Text(
                                copy['searchLabel']!.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF4B5563),
                                  letterSpacing: 0.3,
                                ),
                              ),
                              const SizedBox(height: 7),
                              TextField(
                                controller: _searchController,
                                onChanged: (value) {
                                  setState(() {
                                    searchQuery = value.toLowerCase().trim();
                                  });
                                },
                                decoration: InputDecoration(
                                  hintText: copy['searchHint'],
                                  suffixIcon: searchQuery.isNotEmpty
                                      ? IconButton(
                                          onPressed: () {
                                            _searchController.clear();
                                            setState(() {
                                              searchQuery = '';
                                            });
                                          },
                                          icon: const Icon(Icons.close),
                                        )
                                      : const Icon(
                                          Icons.search,
                                          color: Color(0xFF6B7280),
                                          size: 18,
                                        ),
                                  filled: true,
                                  fillColor: const Color(0xFFF3F4F6),
                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 12,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide.none,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: const BorderSide(
                                      color: maroon,
                                      width: 1,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 22),
                              if (filteredServices.isEmpty)
                                _buildEmptyState()
                              else
                                LayoutBuilder(
                                  builder: (context, constraints) {
                                    int columns = 1;
                                    if (constraints.maxWidth >= 700) {
                                      columns = 3;
                                    } else if (constraints.maxWidth >= 500) {
                                      columns = 2;
                                    }

                                    return GridView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: filteredServices.length,
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: columns,
                                            crossAxisSpacing: 18,
                                            mainAxisSpacing: 18,
                                            mainAxisExtent: columns == 3
                                                ? 140
                                                : 190,
                                          ),
                                      itemBuilder: (context, index) {
                                        return _ServiceCard(
                                          service: filteredServices[index],
                                          compact: columns == 3,
                                          onTap: () => openService(
                                            filteredServices[index],
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    portal.FooterSection(languageCode: widget.languageCode),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 8,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/logo.png',
                    width: 42,
                    height: 42,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.account_balance,
                      color: maroon,
                      size: 38,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.languageCode == 'ta'
                        ? 'ஹோமகம பிரதேச சபை'
                        : 'Homagama Pradeshiya Sabha',
                    style: const TextStyle(
                      color: Color(0xFF374151),
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const Text(
                '+94 11 285 5230',
                style: TextStyle(
                  color: Color(0xFF4B5563),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          color: maroon,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).maybePop(),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                tooltip: 'Back to dashboard',
              ),
              Expanded(
                child: Text(
                  copy['services']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(Icons.verified_user, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Text(
                widget.languageCode == 'ta'
                    ? 'சரிபார்க்கப்பட்ட குடிமகன்'
                    : 'Verified Citizen',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

=======
>>>>>>> 810715d (Modified)
  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          const Icon(Icons.search_off, size: 42, color: Color(0xFF9CA3AF)),
          const SizedBox(height: 12),
          Text(
            copy['noServices']!,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            copy['trySearch']!,
            style: const TextStyle(color: Color(0xFF6B7280)),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final Map<String, dynamic> service;
  final bool compact;
  final VoidCallback onTap;

  const _ServiceCard({
    required this.service,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(compact ? 18 : 22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE5E7EB)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.035),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: compact ? 34 : 48,
              height: compact ? 34 : 48,
              decoration: BoxDecoration(
                color: const Color(0xFFF8E9EE),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                service['icon'] as IconData,
                color: maroon,
                size: compact ? 18 : 25,
              ),
            ),
            SizedBox(height: compact ? 16 : 18),
            Text(
              service['title'] as String,
              style: TextStyle(
                fontSize: compact ? 13 : 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            SizedBox(height: compact ? 5 : 9),
            Expanded(
              child: Text(
                service['description'] as String,
                style: TextStyle(
                  fontSize: compact ? 10 : 13,
                  color: Color(0xFF6B7280),
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
