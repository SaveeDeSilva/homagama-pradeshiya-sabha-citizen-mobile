import 'package:flutter/material.dart';

import 'applications_page.dart';
import 'appointments_page.dart';
import 'complaints_page.dart';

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
          'description': 'Access essential municipal services, track applications and connect with Homagama Pradeshiya Sabha.',
          'searchLabel': 'Filter services',
          'searchHint': 'Search services...',
          'noServices': 'No services found',
          'trySearch': 'Try searching with a different keyword.',
          'complaints': 'Complaints',
          'complaintsDescription': 'Report issues related to street lights, waste collection, roads, and other municipal services.',
          'appointments': 'Appointments & Reservations',
          'appointmentsDescription': 'Schedule appointments with officials and reserve facilities offered by the Pradeshiya Sabha.',
          'letters': 'Letters',
          'lettersDescription': 'Apply for character certificates, proof of residence and official documents.',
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
          builder: (context) =>
              ApplicationsPage(languageCode: widget.languageCode),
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
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 28,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          copy['title']!,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          copy['description']!,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Color(0xFF6B7280),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          copy['searchLabel']!,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF4B5563),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _searchController,
                          onChanged: (value) {
                            setState(() {
                              searchQuery = value.toLowerCase().trim();
                            });
                          },
                          decoration: InputDecoration(
                            hintText: copy['searchHint'],
                            prefixIcon: const Icon(
                              Icons.search,
                              color: Color(0xFF6B7280),
                            ),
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
                                : null,
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 16,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFFE5E7EB),
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFFE5E7EB),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: maroon,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        if (filteredServices.isEmpty)
                          _buildEmptyState()
                        else
                          LayoutBuilder(
                            builder: (context, constraints) {
                              int columns = 1;
                              if (constraints.maxWidth >= 900) {
                                columns = 3;
                              } else if (constraints.maxWidth >= 600) {
                                columns = 2;
                              }

                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: filteredServices.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: columns,
                                      crossAxisSpacing: 18,
                                      mainAxisSpacing: 18,
                                      mainAxisExtent: 190,
                                    ),
                                itemBuilder: (context, index) {
                                  return _ServiceCard(
                                    service: filteredServices[index],
                                    onTap: () =>
                                        openService(filteredServices[index]),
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
            ),
          ],
        ),
      ),
    );
  }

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
  final VoidCallback onTap;

  const _ServiceCard({required this.service, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(22),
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
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFF8E9EE),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(service['icon'] as IconData, color: maroon, size: 25),
            ),
            const SizedBox(height: 18),
            Text(
              service['title'] as String,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 9),
            Expanded(
              child: Text(
                service['description'] as String,
                style: const TextStyle(
                  fontSize: 13,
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
