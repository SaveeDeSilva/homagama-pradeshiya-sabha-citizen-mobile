import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color complaintMaroon = Color(0xFF8C1538);
const Color complaintBackground = Color(0xFFF8F7FA);
const Color complaintText = Color(0xFF111827);
const Color complaintGrey = Color(0xFF6B7280);

class ComplaintsPage extends StatefulWidget {
  final String languageCode;

  const ComplaintsPage({super.key, this.languageCode = 'en'});

  @override
  State<ComplaintsPage> createState() => _ComplaintsPageState();
}

class _ComplaintsPageState extends State<ComplaintsPage> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _pageScrollController = ScrollController();
  final GlobalKey _myComplaintsKey = GlobalKey();

  String selectedStatus = 'All Status';
  String selectedCategory = 'All Categories';
  String _selectedTab = 'overview';
  bool get _isSinhala => widget.languageCode == 'si';

  String _text(String english, String sinhala) =>
      _isSinhala ? sinhala : english;

  final List<Map<String, dynamic>> complaints = [
    {
      'id': 'CMP-2026-025',
      'title': 'Cracked municipal retaining wall near bus halt',
      'titleSi': 'බස් නැවතුම අසල නගර සභා රැඳවුම් බැම්මේ ඉරිතැලීමක්',
      'category': 'Building Maintenance & Public Safety',
      'categorySi': 'ගොඩනැගිලි නඩත්තුව සහ මහජන ආරක්ෂාව',
      'date': 'Feb 28, 2026',
      'dateSi': '2026 පෙබරවාරි 28',
      'status': 'PENDING',
      'description': 'A cracked retaining wall near the bus halt needs an urgent inspection.',
      'descriptionSi':
          'බස් නැවතුම අසල ඉරිතලා ඇති රැඳවුම් බැම්ම කඩිනමින් පරීක්ෂා කළ යුතුය.',
      'location': '123, High Level Rd, Homagama',
      'locationSi': '123, හයිලෙවල් මාර්ගය, හෝමාගම',
      'applicantName': 'A.B. Perera',
      'applicantNameSi': 'ඒ.බී. පෙරේරා',
      'contactMobile': '077 123 4567',
      'incidentDate': 'Feb 26, 2026',
      'incidentDateSi': '2026 පෙබරවාරි 26',
      'statusNote': 'Awaiting initial assessment and dispatch to the Building Maintenance field unit.',
      'statusNoteSi': 'මූලික ඇගයීම සහ ගොඩනැගිලි නඩත්තු ක්ෂේත්‍ර ඒකකයට යොමු කිරීම සඳහා රැඳී සිටී.',
      'officer': 'Zonal Intake Officer',
      'officerSi': 'කලාපීය පැමිණිලි භාර නිලධාරී',
      'officerTimestamp': 'Feb 28, 2026 at 10:15 AM',
      'officerTimestampSi': '2026 පෙබරවාරි 28 පෙ.ව. 10:15',
      'officerRemarks': 'Complaint logged into public ledger. Assigned to Civil Works Engineering Division.',
      'officerRemarksSi': 'පැමිණිල්ල මහජන ලේඛනයට ඇතුළත් කර ඇත. සිවිල් ඉංජිනේරු අංශයට යොමු කර ඇත.',
    },
    {
      'id': 'CMP-2026-018',
      'title': 'Garbage compactor missed commercial lane collection',
      'titleSi': 'වාණිජ මාවතේ කසළ එකතු කිරීමේ වාහනය පැමිණ නැත',
      'category': 'Waste Collection & Garbage',
      'categorySi': 'කසළ එකතු කිරීම',
      'date': 'Feb 20, 2026',
      'dateSi': '2026 පෙබරවාරි 20',
      'status': 'IN PROGRESS',
      'description': 'Garbage truck has not visited our secondary lane for 5 days. Waste accumulation on roadside.',
      'descriptionSi': 'දින 5ක් පුරා කසළ රථය අපගේ අතුරු මාවතට පැමිණ නැත. මාර්ගය අසල කසළ එකතු වී ඇත.',
      'location': '45, Katuwana Rd, Homagama',
      'locationSi': '45, කටුවන මාර්ගය, හෝමාගම',
      'applicantName': 'S. Silva',
      'applicantNameSi': 'එස්. සිල්වා',
      'contactMobile': '071 987 6543',
      'incidentDate': 'Feb 19, 2026',
      'incidentDateSi': '2026 පෙබරවාරි 19',
      'statusBanner': 'In Progress & Under Remediation',
      'statusBannerSi': 'ක්‍රියාත්මකයි සහ පිළියම් යෙදෙමින් පවතී',
      'statusBannerNote': 'A field inspection crew from the Waste Collection division has been assigned.',
      'statusBannerNoteSi':
          'කසළ එකතු කිරීමේ අංශයෙන් ක්ෂේත්‍ර පරීක්ෂණ කණ්ඩායමක් යොදවා ඇත.',
      'lifecycleStep1Description':
          'Complaint registered in the municipal gateway on Feb 20, 2026.',
      'lifecycleStep1DescriptionSi':
          '2026 පෙබරවාරි 20 දින පැමිණිල්ල නගර සභා පද්ධතියේ ලියාපදිංචි කර ඇත.',
      'lifecycleStep2Description':
          'Allocated to Health Inspector - Zone 02 for site inspection.',
      'lifecycleStep2DescriptionSi':
          'ස්ථාන පරීක්ෂාව සඳහා සෞඛ්‍ය පරීක්ෂක - කලාප 02 වෙත යොමු කර ඇත.',
      'lifecycleStep3Description':
          'Field technical team is actively addressing the reported issue.',
      'lifecycleStep3DescriptionSi':
          'ක්ෂේත්‍ර තාක්ෂණික කණ්ඩායම වාර්තා කළ ගැටලුවට පිළියම් යොදමින් සිටී.',
      'officer': 'Sanitation Overseer',
      'officerSi': 'සනීපාරක්ෂක අධීක්ෂක',
      'officerTimestamp': 'Feb 21, 2026 at 02:30 PM',
      'officerTimestampSi': '2026 පෙබරවාරි 21 ප.ව. 02:30',
      'officerRemarks':
          'Special collection vehicle route scheduled for tomorrow morning.',
      'officerRemarksSi': 'විශේෂ කසළ එකතු කිරීමේ රථයේ ගමන් මාර්ගය හෙට උදෑසන සඳහා සැලසුම් කර ඇත.',
      'statusNote': 'Remediation is underway. A field team has been assigned for inspection and repair.',
      'statusNoteSi': 'පිළියම් යෙදීම සිදු වෙමින් පවතී. පරීක්ෂාව සහ අලුත්වැඩියාව සඳහා ක්ෂේත්‍ර කණ්ඩායමක් යොදවා ඇත.',
    },
    {
      'id': 'CMP-2026-008',
      'title': 'Dangerous pothole at Galwila Junction',
      'titleSi': 'ගල්විල හන්දියේ අනතුරුදායක මාර්ග වළක්',
      'category': 'Road Damage & Potholes',
      'categorySi': 'මාර්ග හානි සහ වළවල්',
      'date': 'Feb 10, 2026',
      'dateSi': '2026 පෙබරවාරි 10',
      'status': 'RESOLVED',
      'description': 'A large pothole near the central junction was causing traffic and safety concerns.',
      'descriptionSi': 'මධ්‍යම හන්දිය අසල විශාල මාර්ග වළක් නිසා වාහන තදබදය සහ ආරක්ෂක ගැටලු ඇති විය.',
      'location': 'Galwila Junction, Homagama',
      'locationSi': 'ගල්විල හන්දිය, හෝමාගම',
      'statusNote': 'Resolved and validated by the Zonal Redressal Officer.',
      'statusNoteSi': 'කලාපීය සහන නිලධාරියා විසින් විසඳා තහවුරු කර ඇත.',
    },
    {
      'id': 'CMP-2026-002',
      'title': 'Three consecutive LED street lamps not functioning',
      'titleSi': 'අඛණ්ඩ LED වීදි පහන් තුනක් ක්‍රියා නොකරයි',
      'category': 'Street Lighting Failure',
      'categorySi': 'වීදි ආලෝකකරණ දෝෂය',
      'date': 'Jan 25, 2026',
      'dateSi': '2026 ජනවාරි 25',
      'status': 'RESOLVED',
      'description': 'Three street lamps have not worked since the weekend, creating a safety concern.',
      'descriptionSi': 'සති අන්තයේ සිට වීදි පහන් තුනක් ක්‍රියා නොකිරීමෙන් ආරක්ෂක ගැටලුවක් ඇති විය.',
      'location': 'Station Rd, Homagama',
      'locationSi': 'ස්ටේෂන් මාර්ගය, හෝමාගම',
      'statusNote': 'Resolved and validated by the Zonal Redressal Officer.',
      'statusNoteSi': 'කලාපීය සහන නිලධාරියා විසින් විසඳා තහවුරු කර ඇත.',
    },
  ];

  String _complaintValue(Map<String, dynamic> complaint, String field) {
    if (_isSinhala) {
      return (complaint['${field}Si'] ?? complaint[field]).toString();
    }
    return complaint[field].toString();
  }

  String _statusLabel(String status) {
    if (!_isSinhala) {
      switch (status) {
        case 'PENDING':
          return 'Pending';
        case 'IN PROGRESS':
          return 'In Progress';
        case 'RESOLVED':
          return 'Resolved';
        case 'REJECTED':
          return 'Rejected';
        default:
          return 'All Status';
      }
    }
    switch (status) {
      case 'PENDING':
        return 'අපේක්ෂිත';
      case 'IN PROGRESS':
        return 'ක්‍රියාත්මකයි';
      case 'RESOLVED':
        return 'විසඳා ඇත';
      case 'REJECTED':
        return 'ප්‍රතික්ෂේප කර ඇත';
      default:
        return 'සියලු තත්ත්වයන්';
    }
  }

  String _categoryLabelForFilter(String category) {
    return switch (category) {
      'Building Maintenance' => _text(
        'Building Maintenance',
        'ගොඩනැගිලි නඩත්තුව',
      ),
      'Waste Collection' => _text('Waste Collection', 'කසළ එකතු කිරීම'),
      'Road Damage' => _text('Road Damage', 'මාර්ග හානි'),
      'Street Lighting' => _text('Street Lighting', 'වීදි ආලෝකකරණය'),
      'Water Supply' => _text(
        'Water Supply & Drainage',
        'ජල සැපයුම සහ ජලාපවහනය',
      ),
      _ => _text('All Categories', 'සියලු වර්ග'),
    };
  }

  String _categoryFilterValue(String category) {
    return switch (category) {
      'Building Maintenance & Public Safety' => 'Building Maintenance',
      'Waste Collection & Garbage' => 'Waste Collection',
      'Road Damage & Potholes' => 'Road Damage',
      'Street Lighting Failure' => 'Street Lighting',
      'Water Supply & Drainage' => 'Water Supply',
      _ => category,
    };
  }

  List<Map<String, dynamic>> get filteredComplaints {
    return complaints.where((complaint) {
      final query = _searchController.text.toLowerCase();

      final searchableText = [
        complaint['title'],
        complaint['titleSi'],
        complaint['id'],
        complaint['category'],
        complaint['categorySi'],
        complaint['description'],
        complaint['descriptionSi'],
        complaint['location'],
        complaint['locationSi'],
      ].join(' ').toLowerCase();
      final matchesSearch = searchableText.contains(query);

      final matchesStatus =
          selectedStatus == 'All Status' ||
          complaint['status'] == selectedStatus;
      final matchesCategory =
          selectedCategory == 'All Categories' ||
          _categoryFilterValue(complaint['category'].toString()) ==
              selectedCategory;

      return matchesSearch && matchesStatus && matchesCategory;
    }).toList();
  }

  void _selectTab(String tab) {
    setState(() => _selectedTab = tab);
    if (tab == 'submit') {
      openComplaintForm();
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_pageScrollController.hasClients) return;
      if (tab == 'overview') {
        _pageScrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
        return;
      }
      final target = _myComplaintsKey.currentContext;
      if (target != null) {
        Scrollable.ensureVisible(
          target,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          alignment: 0,
        );
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _pageScrollController.dispose();
    super.dispose();
  }

  Color statusColor(String status) {
    switch (status) {
      case 'RESOLVED':
        return Colors.green;
      case 'IN PROGRESS':
        return Colors.blue;
      case 'REJECTED':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  void openComplaintForm() {
    Navigator.of(context)
        .push<void>(
          MaterialPageRoute(
            builder: (formContext) => ComplaintForm(
              languageCode: widget.languageCode,
              onSubmit: (complaint) {
                setState(() {
                  complaints.insert(0, complaint);
                });
                Navigator.of(formContext).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _text(
                        'Your complaint has been submitted.',
                        'ඔබගේ පැමිණිල්ල ඉදිරිපත් කර ඇත.',
                      ),
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              },
            ),
          ),
        )
        .then((_) {
          if (mounted) setState(() => _selectedTab = 'overview');
        });
  }

  void openComplaintDetails(Map<String, dynamic> complaint) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final height = MediaQuery.sizeOf(dialogContext).height;

        return Dialog(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SizedBox(
              width: double.infinity,
              height: height * 0.84,
              child: Column(
                children: [
                  _dossierHeader(complaint),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (complaint['statusBanner'] != null) ...[
                            _dossierStatusBanner(complaint),
                            const SizedBox(height: 14),
                          ],
                          _dossierInformation(complaint),
                          const SizedBox(height: 17),
                          Text(
                            _text(
                              'PROCESSING & REDRESSAL LIFECYCLE',
                              'සැකසීමේ සහ සහන ක්‍රියාවලිය',
                            ),
                            style: const TextStyle(
                              color: complaintText,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          _lifecycleTimeline(complaint),
                          const SizedBox(height: 14),
                          Text(
                            _text(
                              'OFFICER REMARKS & AUDIT LOG',
                              'නිලධාරී සටහන් සහ විගණන ලේඛනය',
                            ),
                            style: const TextStyle(
                              color: complaintText,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          _officerRemarks(complaint),
                        ],
                      ),
                    ),
                  ),
                  _dossierActions(dialogContext),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _dossierHeader(Map<String, dynamic> complaint) {
    final color = statusColor(complaint['status'].toString());
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 13, 12, 14),
      color: complaintMaroon,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  complaint['id'].toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _complaintValue(complaint, 'category').toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.82),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _statusLabel(complaint['status'].toString()),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                tooltip: _text('Close', 'වසන්න'),
                visualDensity: VisualDensity.compact,
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.white, size: 20),
              ),
            ],
          ),
          Text(
            _complaintValue(complaint, 'title'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: Colors.white70,
                size: 13,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  _complaintValue(complaint, 'location'),
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dossierInformation(Map<String, dynamic> complaint) {
    final applicantName =
        complaint['applicantName${_isSinhala ? 'Si' : ''}'] ??
        _text('Citizen', 'පුරවැසියා');
    final contactMobile =
        complaint['contactMobile'] ?? _text('Not provided', 'සඳහන් කර නැත');
    final incidentDate =
        complaint['incidentDate${_isSinhala ? 'Si' : ''}'] ??
        _complaintValue(complaint, 'date');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFB),
        border: Border.all(color: const Color(0xFFE7E9ED)),
        borderRadius: BorderRadius.circular(9),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final fieldWidth = constraints.maxWidth >= 500
              ? (constraints.maxWidth - 20) / 3
              : constraints.maxWidth;
          return Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              SizedBox(
                width: fieldWidth,
                child: detailRow(
                  _text('Applicant Name', 'අයදුම්කරුගේ නම'),
                  applicantName.toString(),
                ),
              ),
              SizedBox(
                width: fieldWidth,
                child: detailRow(
                  _text('Contact Mobile', 'සම්බන්ධතා ජංගම දුරකථනය'),
                  contactMobile.toString(),
                ),
              ),
              SizedBox(
                width: fieldWidth,
                child: detailRow(
                  _text('Incident Date', 'සිද්ධිය වූ දිනය'),
                  incidentDate.toString(),
                ),
              ),
              SizedBox(
                width: constraints.maxWidth,
                child: detailRow(
                  _text('Location / Address', 'ස්ථානය / ලිපිනය'),
                  _complaintValue(complaint, 'location'),
                ),
              ),
              SizedBox(
                width: constraints.maxWidth,
                child: detailRow(
                  _text('Full Description', 'සම්පූර්ණ විස්තරය'),
                  _complaintValue(complaint, 'description'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _dossierText(
    Map<String, dynamic> complaint,
    String field,
    String englishFallback,
    String sinhalaFallback,
  ) {
    return (complaint['$field${_isSinhala ? 'Si' : ''}'] ??
            complaint[field] ??
            _text(englishFallback, sinhalaFallback))
        .toString();
  }

  Widget _dossierStatusBanner(Map<String, dynamic> complaint) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF5FF),
        border: Border.all(color: const Color(0xFFB7D4FF)),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.settings_outlined,
            size: 15,
            color: Color(0xFF315EA8),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _dossierText(
                    complaint,
                    'statusBanner',
                    'In Progress & Under Remediation',
                    'ක්‍රියාත්මකයි සහ පිළියම් යෙදෙමින් පවතී',
                  ),
                  style: const TextStyle(
                    color: Color(0xFF244F93),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _dossierText(
                    complaint,
                    'statusBannerNote',
                    'A field inspection crew has been assigned.',
                    'ක්ෂේත්‍ර පරීක්ෂණ කණ්ඩායමක් යොදවා ඇත.',
                  ),
                  style: const TextStyle(
                    color: Color(0xFF315EA8),
                    fontSize: 10,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _lifecycleTimeline(Map<String, dynamic> complaint) {
    final status = complaint['status'].toString();
    final completedSteps = switch (status) {
      'RESOLVED' => 4,
      'IN PROGRESS' => 2,
      _ => 1,
    };
    final activeStep = switch (status) {
      'RESOLVED' => -1,
      'IN PROGRESS' => 2,
      _ => 1,
    };
    final steps = [
      (
        title: _text(
          'Incident Lodged & Intake',
          'පැමිණිල්ල භාරගෙන ලියාපදිංචි කිරීම',
        ),
        description: _dossierText(
          complaint,
          'lifecycleStep1Description',
          'Complaint registered in the municipal gateway.',
          'පැමිණිල්ල නගර සභා පද්ධතියේ ලියාපදිංචි කර ඇත.',
        ),
      ),
      (
        title: _text(
          'Zonal Desk Review & Officer Allocation',
          'කලාපීය සමාලෝචනය සහ නිලධාරී පැවරීම',
        ),
        description: _dossierText(
          complaint,
          'lifecycleStep2Description',
          'Awaiting review and department allocation.',
          'සමාලෝචනය සහ අදාළ අංශයට පැවරීම සඳහා රැඳී සිටී.',
        ),
      ),
      (
        title: _text(
          'Field Inspection & Redressal Work',
          'ක්ෂේත්‍ර පරීක්ෂාව සහ සහන කටයුතු',
        ),
        description: _dossierText(
          complaint,
          'lifecycleStep3Description',
          'Pending technical investigation.',
          'තාක්ෂණික පරීක්ෂණය අපේක්ෂාවෙන් ඇත.',
        ),
      ),
      (
        title: _text(
          'Final Resolution & Ledger Sign-off',
          'අවසාන විසඳුම සහ ලේඛන අනුමැතිය',
        ),
        description: _dossierText(
          complaint,
          'lifecycleStep4Description',
          'Awaiting final verification and sign-off.',
          'අවසන් තහවුරු කිරීම සහ අනුමැතිය අපේක්ෂාවෙන් ඇත.',
        ),
      ),
    ];

    return Column(
      children: List.generate(steps.length, (index) {
        final isComplete = index < completedSteps;
        final isActive = index == activeStep;
        final color = isComplete
            ? Colors.green
            : isActive
            ? Colors.orange
            : const Color(0xFFD8DDE5);

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 24,
                child: Column(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isComplete ? color : Colors.white,
                        border: Border.all(color: color, width: 1.5),
                      ),
                      child: Icon(
                        isComplete
                            ? Icons.check
                            : isActive
                            ? Icons.schedule
                            : Icons.circle,
                        size: isComplete ? 13 : 9,
                        color: isComplete ? Colors.white : color,
                      ),
                    ),
                    if (index < steps.length - 1)
                      Expanded(
                        child: Container(
                          width: 1.5,
                          color: const Color(0xFFE5E7EB),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${index + 1}. ${steps[index].title}',
                        style: TextStyle(
                          color: isActive ? complaintText : color,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        steps[index].description,
                        style: const TextStyle(
                          color: complaintGrey,
                          fontSize: 10,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _officerRemarks(Map<String, dynamic> complaint) {
    final officer =
        complaint['officer${_isSinhala ? 'Si' : ''}'] ??
        _text('Zonal Officer', 'කලාපීය නිලධාරී');
    final timestamp =
        complaint['officerTimestamp${_isSinhala ? 'Si' : ''}'] ??
        _complaintValue(complaint, 'date');
    final remarks =
        complaint['officerRemarks${_isSinhala ? 'Si' : ''}'] ??
        complaint['statusNote${_isSinhala ? 'Si' : ''}'] ??
        _text(
          'No officer remarks have been recorded yet.',
          'නිලධාරී සටහන් තවම ඇතුළත් කර නැත.',
        );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFB),
        border: Border.all(color: const Color(0xFFE7E9ED)),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 3,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.person, size: 13, color: complaintGrey),
                  const SizedBox(width: 4),
                  Text(
                    officer.toString(),
                    style: const TextStyle(
                      color: complaintGrey,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                timestamp.toString(),
                style: const TextStyle(color: complaintGrey, fontSize: 9),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            remarks.toString(),
            style: const TextStyle(
              color: complaintText,
              fontSize: 11,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _dossierActions(BuildContext dialogContext) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      decoration: const BoxDecoration(
        color: Color(0xFFFAFAFB),
        border: Border(top: BorderSide(color: Color(0xFFE7E9ED))),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: 8,
        runSpacing: 8,
        children: [
          OutlinedButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(_text('Close Dossier', 'විස්තර වසන්න')),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _text(
                      'Tracking pass download is not available yet.',
                      'ලුහුබැඳීමේ පත්‍රය බාගත කිරීම තවම සක්‍රීය කර නැත.',
                    ),
                  ),
                ),
              );
            },
            icon: const Icon(Icons.download, size: 15),
            label: Text(
              _text(
                'Download Official Tracking Pass',
                'නිල ලුහුබැඳීමේ පත්‍රය බාගන්න',
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: complaintMaroon,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: complaintGrey, fontSize: 12),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              color: complaintText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = filteredComplaints;

    return Scaffold(
      backgroundColor: complaintBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: complaintText,
        elevation: 0,
        title: Text(
          _text('Complaints', 'පැමිණිලි'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          _buildPageTabs(),
          Expanded(
            child: SingleChildScrollView(
              controller: _pageScrollController,
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: complaintMaroon,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _text('Citizen Complaints', 'පුරවැසි පැමිණිලි'),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 9),
                        Text(
                          _text(
                            'Report issues in your community and follow the progress of your complaints.',
                            'ඔබගේ ප්‍රදේශයේ ගැටලු වාර්තා කර පැමිණිලිවල ප්‍රගතිය අනුගමනය කරන්න.',
                          ),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: openComplaintForm,
                            icon: const Icon(Icons.add),
                            label: Text(
                              _text(
                                'Submit a Complaint',
                                'පැමිණිල්ලක් ඉදිරිපත් කරන්න',
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: complaintMaroon,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(9),
                              ),
                            ),
                          ),
                        ),
                        Center(
                          child: TextButton.icon(
                            onPressed: () => _selectTab('my'),
                            icon: const Icon(Icons.list_alt, size: 18),
                            label: Text(
                              _text('View My Complaints', 'මගේ පැමිණිලි බලන්න'),
                            ),
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  Text(
                    _text('Quick Services', 'ඉක්මන් සේවා'),
                    style: const TextStyle(
                      color: complaintText,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final reportIssue = _quickServiceCard(
                        icon: Icons.warning_amber_rounded,
                        title: _text(
                          'Report an Issue',
                          'ගැටලුවක් වාර්තා කරන්න',
                        ),
                        description: _text(
                          'Submit problems regarding water, waste, roads, or street lights.',
                          'ජලය, කසළ, මාර්ග හෝ වීදි පහන් සම්බන්ධ ගැටලු වාර්තා කරන්න.',
                        ),
                        headerActionLabel: _text(
                          'Report Online',
                          'මාර්ගගතව වාර්තා කරන්න',
                        ),
                        onHeaderAction: openComplaintForm,
                        actionLabel: _text('Get Started →', 'ආරම්භ කරන්න →'),
                        onAction: openComplaintForm,
                      );
                      final publicWorks = _quickServiceCard(
                        icon: Icons.apartment_outlined,
                        title: _text('Public Works & Waste', 'පොදු වැඩ සහ කසළ'),
                        description: _text(
                          'Emergency drainage clearing, road repairs, and garbage dispatch.',
                          'හදිසි ජලාපවහන පිරිසිදු කිරීම, මාර්ග අලුත්වැඩියාව සහ කසළ එකතු කිරීම.',
                        ),
                        actionLabel: _text(
                          'Lodge Request →',
                          'ඉල්ලීමක් ඉදිරිපත් කරන්න →',
                        ),
                        onAction: openComplaintForm,
                      );
                      final myComplaints = _quickServiceCard(
                        icon: Icons.assignment_outlined,
                        title: _text('My Complaints', 'මගේ පැමිණිලි'),
                        description: _text(
                          'Track status and field inspector remediation reports.',
                          'පැමිණිලිවල තත්ත්වය සහ ක්ෂේත්‍ර පරීක්ෂණ ප්‍රගතිය අනුගමනය කරන්න.',
                        ),
                        actionLabel: _text(
                          'View Complaints →',
                          'පැමිණිලි බලන්න →',
                        ),
                        onAction: () => _selectTab('my'),
                      );

                      if (constraints.maxWidth >= 760) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: reportIssue),
                            const SizedBox(width: 12),
                            Expanded(child: publicWorks),
                            const SizedBox(width: 12),
                            Expanded(child: myComplaints),
                          ],
                        );
                      }

                      return Column(
                        children: [
                          reportIssue,
                          const SizedBox(height: 12),
                          publicWorks,
                          const SizedBox(height: 12),
                          myComplaints,
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 22),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    runSpacing: 8,
                    spacing: 10,
                    children: [
                      Text(
                        _text(
                          'My Complaints (${complaints.length})',
                          'මගේ පැමිණිලි (${complaints.length})',
                        ),
                        key: _myComplaintsKey,
                        style: const TextStyle(
                          color: complaintText,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: openComplaintForm,
                        icon: const Icon(Icons.add, size: 17),
                        label: Text(
                          _text(
                            'File New Complaint',
                            'නව පැමිණිල්ලක් ගොනු කරන්න',
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: complaintMaroon,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: _text(
                        'Search complaints...',
                        'පැමිණිලි සොයන්න...',
                      ),
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 11),

                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      _statusFilterChip('All Status', _text('All', 'සියල්ල')),
                      _statusFilterChip(
                        'PENDING',
                        _text('Pending Review', 'සමාලෝචනය සඳහා'),
                      ),
                      _statusFilterChip(
                        'IN PROGRESS',
                        _text('In Progress', 'ක්‍රියාත්මකයි'),
                      ),
                      _statusFilterChip(
                        'RESOLVED',
                        _text('Resolved', 'විසඳා ඇත'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  DropdownButtonFormField<String>(
                    key: const ValueKey('complaint-category-filter'),
                    initialValue: selectedCategory,
                    isExpanded: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    items:
                        [
                              'All Categories',
                              'Building Maintenance',
                              'Waste Collection',
                              'Road Damage',
                              'Street Lighting',
                              'Water Supply',
                            ]
                            .map(
                              (category) => DropdownMenuItem(
                                value: category,
                                child: Text(_categoryLabelForFilter(category)),
                              ),
                            )
                            .toList(),
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() {
                        selectedCategory = value;
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  if (items.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 40,
                            color: complaintGrey,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _text('No complaints found', 'පැමිණිලි හමු නොවීය'),
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: complaintText,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            _text(
                              'Try changing your search or filter.',
                              'සෙවුම හෝ පෙරහන වෙනස් කර නැවත උත්සාහ කරන්න.',
                            ),
                            style: const TextStyle(color: complaintGrey),
                          ),
                        ],
                      ),
                    )
                  else
                    ...items.map((complaint) => complaintCard(complaint)),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickServiceCard({
    required IconData icon,
    required String title,
    required String description,
    required String actionLabel,
    required VoidCallback onAction,
    String? headerActionLabel,
    VoidCallback? onHeaderAction,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE1E4E8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: complaintMaroon.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: complaintMaroon, size: 20),
              ),
              if (headerActionLabel != null)
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: onHeaderAction,
                      child: Text(
                        headerActionLabel,
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: complaintText,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            description,
            style: const TextStyle(
              color: complaintGrey,
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 6),
          TextButton(
            onPressed: onAction,
            child: Text(
              actionLabel,
              style: const TextStyle(
                color: complaintMaroon,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageTabs() {
    final tabs = [
      (key: 'overview', label: _text('Portal Overview', 'ද්වාර සාරාංශය')),
      (
        key: 'my',
        label: _text(
          'My Complaints (${complaints.length})',
          'මගේ පැමිණිලි (${complaints.length})',
        ),
      ),
      (
        key: 'submit',
        label: _text('Submit Complaint', 'පැමිණිල්ලක් ඉදිරිපත් කරන්න'),
      ),
    ];

    return Container(
      color: Colors.white,
      height: 54,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: tabs.map((tab) {
            final isSelected = _selectedTab == tab.key;
            return InkWell(
              onTap: () => _selectTab(tab.key),
              child: Container(
                height: 54,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isSelected ? complaintMaroon : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Text(
                  tab.label,
                  style: TextStyle(
                    color: isSelected ? complaintMaroon : complaintGrey,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _statusFilterChip(String status, String label) {
    final selected = selectedStatus == status;
    final key = status.toLowerCase().replaceAll(' ', '-');

    return ChoiceChip(
      key: ValueKey('complaint-filter-$key'),
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      onSelected: (value) {
        if (!value) return;
        setState(() => selectedStatus = status);
      },
      labelStyle: TextStyle(
        color: selected ? Colors.white : complaintText,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      selectedColor: complaintMaroon,
      backgroundColor: Colors.white,
      side: BorderSide(
        color: selected ? complaintMaroon : const Color(0xFFE1E4E8),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );
  }

  Widget complaintCard(Map<String, dynamic> complaint) {
    final color = statusColor(complaint['status']);

    return InkWell(
      onTap: () => openComplaintDetails(complaint),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEAEAEA)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    complaint['id'],
                    style: const TextStyle(
                      color: complaintMaroon,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _statusLabel(complaint['status'].toString()),
                    style: TextStyle(
                      color: color,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              _complaintValue(complaint, 'title'),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: complaintText,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _complaintValue(complaint, 'category'),
              style: const TextStyle(color: complaintGrey, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 14,
                  color: complaintGrey,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    _complaintValue(complaint, 'location'),
                    style: const TextStyle(color: complaintGrey, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              _complaintValue(complaint, 'description'),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: complaintText,
                fontSize: 13,
                height: 1.4,
              ),
            ),
            if (complaint['statusNote'] != null) ...[
              const SizedBox(height: 9),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _complaintValue(complaint, 'statusNote'),
                  style: TextStyle(color: color, fontSize: 12, height: 1.4),
                ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 14,
                  color: complaintGrey,
                ),
                const SizedBox(width: 5),
                Text(
                  _complaintValue(complaint, 'date'),
                  style: const TextStyle(color: complaintGrey, fontSize: 12),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => openComplaintDetails(complaint),
                  child: Text(
                    _text('View Details', 'විස්තර බලන්න'),
                    style: TextStyle(
                      color: complaintMaroon,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ComplaintForm extends StatefulWidget {
  final Function(Map<String, dynamic>) onSubmit;
  final String languageCode;

  const ComplaintForm({
    super.key,
    required this.onSubmit,
    this.languageCode = 'en',
  });

  @override
  State<ComplaintForm> createState() => _ComplaintFormState();
}

class _ComplaintFormState extends State<ComplaintForm> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final locationController = TextEditingController();
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  PlatformFile? _photoEvidence;
  PlatformFile? _documentEvidence;
  int? _photoEvidenceSize;
  int? _documentEvidenceSize;
  String? category;
  DateTime incidentDate = DateTime.now();

  final categories = const [
    'Water Supply & Drainage',
    'Waste Collection & Garbage',
    'Road Damage & Potholes',
    'Street Lighting Failure',
    'Building Maintenance & Public Safety',
  ];

  bool get _isSinhala => widget.languageCode == 'si';

  String _text(String english, String sinhala) =>
      _isSinhala ? sinhala : english;

  String _categoryLabel(String category) {
    if (!_isSinhala) return category;

    return switch (category) {
      'Water Supply & Drainage' => 'ජල සැපයුම සහ ජලාපවහනය',
      'Waste Collection & Garbage' => 'කසළ එකතු කිරීම',
      'Road Damage & Potholes' => 'මාර්ග හානි සහ වළවල්',
      'Street Lighting Failure' => 'වීදි ආලෝකකරණ දෝෂය',
      'Building Maintenance & Public Safety' =>
        'ගොඩනැගිලි නඩත්තුව සහ මහජන ආරක්ෂාව',
      _ => category,
    };
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    locationController.dispose();
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _showMessage(String english, String sinhala) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(_text(english, sinhala))));
  }

  Future<void> _pickEvidence({required bool isPhoto}) async {
    final PlatformFile? file;
    try {
      file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: isPhoto
            ? const ['jpg', 'jpeg', 'png']
            : const ['pdf', 'docx'],
      );
    } on PlatformException {
      _showMessage(
        'Unable to open the file picker.',
        'ගොනු තේරීමේ කවුළුව විවෘත කළ නොහැක.',
      );
      return;
    }

    if (!mounted || file == null) return;
    final size = await file.length();
    if (!mounted) return;
    if (size == null) {
      _showMessage(
        'Unable to verify the selected file size.',
        'තෝරාගත් ගොනුවේ ප්‍රමාණය තහවුරු කළ නොහැක.',
      );
      return;
    }
    if (size > 10 * 1024 * 1024) {
      _showMessage(
        'Choose a file smaller than 10 MB.',
        '10 MB ට වඩා කුඩා ගොනුවක් තෝරන්න.',
      );
      return;
    }

    setState(() {
      if (isPhoto) {
        _photoEvidence = file;
        _photoEvidenceSize = size;
      } else {
        _documentEvidence = file;
        _documentEvidenceSize = size;
      }
    });
  }

  Future<void> _selectIncidentDate(FormFieldState<DateTime> field) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: incidentDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      helpText: _text('Select incident date', 'සිද්ධිය සිදුවූ දිනය තෝරන්න'),
      cancelText: _text('Cancel', 'අවලංගු කරන්න'),
      confirmText: _text('Select', 'තෝරන්න'),
    );
    if (selectedDate == null || !mounted) return;

    setState(() => incidentDate = selectedDate);
    field.didChange(selectedDate);
  }

  String _dateLabel(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  Widget _field({
    required String label,
    required String hint,
    required TextEditingController controller,
    bool isRequired = true,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              text: label,
              children: [
                if (isRequired)
                  const TextSpan(
                    text: ' *',
                    style: TextStyle(color: complaintMaroon),
                  ),
              ],
            ),
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: complaintText,
            ),
          ),
          const SizedBox(height: 7),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            validator: isRequired
                ? (value) {
                    if (value == null || value.trim().isEmpty) {
                      return _text(
                        'Please enter $label.',
                        'කරුණාකර $label ඇතුළත් කරන්න.',
                      );
                    }
                    return null;
                  }
                : null,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: complaintBackground,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(9),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFCFD),
        border: Border.all(color: const Color(0xFFE7E9ED)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 17, color: complaintMaroon),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  style: const TextStyle(
                    color: complaintText,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _evidencePicker({
    required bool isPhoto,
    required PlatformFile? file,
    required int? size,
  }) {
    final title = isPhoto
        ? _text('Attach Photo Evidence', 'ඡායාරූප සාක්ෂි අමුණන්න')
        : _text('Attach Document / Letter', 'ලේඛනයක් / ලිපියක් අමුණන්න');
    final subtitle = isPhoto
        ? _text('JPG, PNG (Max 10MB)', 'JPG, PNG (උපරිම 10 MB)')
        : _text('PDF, DOCX (Max 10MB)', 'PDF, DOCX (උපරිම 10 MB)');

    return InkWell(
      onTap: () => _pickEvidence(isPhoto: isPhoto),
      borderRadius: BorderRadius.circular(10),
      child: Container(
        constraints: const BoxConstraints(minHeight: 82),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFD4D9E1)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(
              isPhoto ? Icons.camera_alt_outlined : Icons.description_outlined,
              color: complaintMaroon,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    file?.name ?? title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: complaintText,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    file == null ? subtitle : '${(size ?? 0) ~/ 1024} KB',
                    style: const TextStyle(color: complaintGrey, fontSize: 11),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.upload_file, size: 18, color: complaintGrey),
          ],
        ),
      ),
    );
  }

  Widget _incidentDateField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: FormField<DateTime>(
        initialValue: incidentDate,
        validator: (value) => value == null
            ? _text('Select the incident date.', 'සිද්ධිය සිදුවූ දිනය තෝරන්න.')
            : null,
        builder: (field) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              TextSpan(
                text: _text(
                  'Incident Date Observed',
                  'සිද්ධිය නිරීක්ෂණය කළ දිනය',
                ),
                children: const [
                  TextSpan(
                    text: ' *',
                    style: TextStyle(color: complaintMaroon),
                  ),
                ],
              ),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: complaintText,
              ),
            ),
            const SizedBox(height: 7),
            InkWell(
              onTap: () => _selectIncidentDate(field),
              borderRadius: BorderRadius.circular(9),
              child: InputDecorator(
                decoration: InputDecoration(
                  errorText: field.errorText,
                  filled: true,
                  fillColor: complaintBackground,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: BorderSide.none,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(child: Text(_dateLabel(incidentDate))),
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 18,
                      color: complaintGrey,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final formattedDate = _dateLabel(incidentDate);
    widget.onSubmit({
      'id': 'CMP-${DateTime.now().millisecondsSinceEpoch}',
      'title': titleController.text.trim(),
      'titleSi': titleController.text.trim(),
      'category': category!,
      'categorySi': _categoryLabel(category!),
      'date': formattedDate,
      'dateSi': formattedDate,
      'status': 'PENDING',
      'description': descriptionController.text.trim(),
      'descriptionSi': descriptionController.text.trim(),
      'location': locationController.text.trim(),
      'locationSi': locationController.text.trim(),
      'contactName': nameController.text.trim(),
      'contactPhone': phoneController.text.trim(),
      'email': emailController.text.trim(),
      'photoEvidence': _photoEvidence?.name,
      'documentEvidence': _documentEvidence?.name,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: complaintBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: complaintText,
        elevation: 0,
        title: Text(
          _text('Submit Complaint', 'පැමිණිල්ලක් ඉදිරිපත් කරන්න'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 720;
            final identityFields = _sectionCard(
              title: _text(
                'Citizen Identification',
                'පුරවැසි හැඳුනුම් තොරතුරු',
              ),
              icon: Icons.person_outline,
              children: [
                _field(
                  label: _text('Full Name', 'සම්පූර්ණ නම'),
                  hint: _text(
                    'Enter your full legal name',
                    'ඔබගේ සම්පූර්ණ නීත්‍යානුකූල නම ඇතුළත් කරන්න',
                  ),
                  controller: nameController,
                ),
                _field(
                  label: _text(
                    'Contact Mobile Number',
                    'සම්බන්ධතා ජංගම දුරකථන අංකය',
                  ),
                  hint: _text('07X XXX XXXX', '07X XXX XXXX'),
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                ),
                _field(
                  label: _text(
                    'Email Address (Optional)',
                    'විද්‍යුත් තැපැල් ලිපිනය (විකල්ප)',
                  ),
                  hint: _text('citizen@example.com', 'citizen@example.com'),
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  isRequired: false,
                ),
              ],
            );
            final incidentFields = _sectionCard(
              title: _text('Incident Specification', 'සිද්ධිය පිළිබඳ විස්තර'),
              icon: Icons.lightbulb_outline,
              children: [
                Text.rich(
                  TextSpan(
                    text: _text('Complaint Category', 'පැමිණිලි වර්ගය'),
                    children: const [
                      TextSpan(
                        text: ' *',
                        style: TextStyle(color: complaintMaroon),
                      ),
                    ],
                  ),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: complaintText,
                  ),
                ),
                const SizedBox(height: 7),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  isExpanded: true,
                  validator: (value) => value == null
                      ? _text(
                          'Select a complaint category.',
                          'පැමිණිලි වර්ගයක් තෝරන්න.',
                        )
                      : null,
                  decoration: InputDecoration(
                    hintText: _text(
                      'Select problem category',
                      'ගැටලුවේ වර්ගය තෝරන්න',
                    ),
                    filled: true,
                    fillColor: complaintBackground,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items: categories
                      .map(
                        (item) => DropdownMenuItem(
                          value: item,
                          child: Text(
                            _categoryLabel(item),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setState(() => category = value),
                ),
                const SizedBox(height: 15),
                _incidentDateField(),
                _field(
                  label: _text(
                    'Exact Location / Street Address',
                    'නිශ්චිත ස්ථානය / වීථි ලිපිනය',
                  ),
                  hint: _text(
                    'E.g., In front of 124/2, Station Road, Homagama',
                    'උදා: හෝමාගම, ස්ටේෂන් පාර, 124/2 ඉදිරිපිට',
                  ),
                  controller: locationController,
                ),
              ],
            );

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 980),
                  child: Card(
                    color: Colors.white,
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: const BorderSide(color: Color(0xFFE7E9ED)),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(isWide ? 24 : 16),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _text(
                                          'Submit Citizen Complaint & Redressal Request',
                                          'පුරවැසි පැමිණිල්ලක් සහ සහන ඉල්ලීමක් ඉදිරිපත් කරන්න',
                                        ),
                                        style: const TextStyle(
                                          color: complaintText,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        _text(
                                          'Provide incident details and photo evidence to dispatch municipal technical teams.',
                                          'නගර සභා තාක්ෂණික කණ්ඩායම් යොමු කිරීම සඳහා සිද්ධියේ විස්තර සහ ඡායාරූප සාක්ෂි ලබා දෙන්න.',
                                        ),
                                        style: const TextStyle(
                                          color: complaintGrey,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (isWide)
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text(
                                      _text(
                                        '← Back to Complaints',
                                        '← පැමිණිලි වෙත ආපසු',
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const Divider(height: 30),
                            if (isWide)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(child: identityFields),
                                  const SizedBox(width: 16),
                                  Expanded(child: incidentFields),
                                ],
                              )
                            else ...[
                              identityFields,
                              const SizedBox(height: 16),
                              incidentFields,
                            ],
                            const SizedBox(height: 16),
                            _sectionCard(
                              title: _text(
                                'Problem Description & Evidence',
                                'ගැටලුවේ විස්තරය සහ සාක්ෂි',
                              ),
                              icon: Icons.note_alt_outlined,
                              children: [
                                _field(
                                  label: _text(
                                    'Brief Summary / Subject',
                                    'කෙටි සාරාංශය / මාතෘකාව',
                                  ),
                                  hint: _text(
                                    'One sentence summary of the civic hazard',
                                    'ගැටලුව එක් වාක්‍යයකින් කෙටියෙන් සඳහන් කරන්න',
                                  ),
                                  controller: titleController,
                                ),
                                _field(
                                  label: _text(
                                    'Detailed Explanation & Hazard Context',
                                    'සවිස්තරාත්මක පැහැදිලි කිරීම සහ අවදානම් තොරතුරු',
                                  ),
                                  hint: _text(
                                    'Describe the severity, duration, and any public hazard caused...',
                                    'ගැටලුවේ බරපතළකම, කාලසීමාව සහ මහජනතාවට ඇති අවදානම විස්තර කරන්න...',
                                  ),
                                  controller: descriptionController,
                                  maxLines: 4,
                                ),
                                if (isWide)
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _evidencePicker(
                                          isPhoto: true,
                                          file: _photoEvidence,
                                          size: _photoEvidenceSize,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: _evidencePicker(
                                          isPhoto: false,
                                          file: _documentEvidence,
                                          size: _documentEvidenceSize,
                                        ),
                                      ),
                                    ],
                                  )
                                else ...[
                                  _evidencePicker(
                                    isPhoto: true,
                                    file: _photoEvidence,
                                    size: _photoEvidenceSize,
                                  ),
                                  const SizedBox(height: 10),
                                  _evidencePicker(
                                    isPhoto: false,
                                    file: _documentEvidence,
                                    size: _documentEvidenceSize,
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 20),
                            const Divider(),
                            const SizedBox(height: 12),
                            Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              runSpacing: 10,
                              spacing: 12,
                              children: [
                                OutlinedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text(_text('Cancel', 'අවලංගු කරන්න')),
                                ),
                                ElevatedButton.icon(
                                  onPressed: _submit,
                                  icon: const Icon(Icons.send, size: 16),
                                  label: Text(
                                    _text(
                                      'Submit Official Complaint',
                                      'නිල පැමිණිල්ල ඉදිරිපත් කරන්න',
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: complaintMaroon,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 18,
                                      vertical: 13,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
