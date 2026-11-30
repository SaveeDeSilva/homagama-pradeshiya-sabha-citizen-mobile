import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color _maroon = Color(0xFF8C1538);
const Color _background = Color(0xFFF9FAFB);
const Color _textDark = Color(0xFF1F2937);
const Color _textGrey = Color(0xFF6B7280);
const Color _borderGrey = Color(0xFFE5E7EB);

class ApplicationsPage extends StatefulWidget {
  final String languageCode;

  const ApplicationsPage({super.key, this.languageCode = 'en'});

  @override
  State<ApplicationsPage> createState() => _ApplicationsPageState();
}

class _ApplicationsPageState extends State<ApplicationsPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _showMyApplications = false;
  String _applicationStatusFilter = 'ALL';

  final List<_ApplicationRecord> _applicationRecords = const [
    _ApplicationRecord(
      id: 'APP-2026-042',
      date: 'Jul 14, 2026',
      titleEn: 'Advertising and Signboard Permit',
      titleSi: 'ප්‍රචාරක දැන්වීම් සහ ප්‍රදර්ශන පුවරු අවසර පත්‍රය',
      status: 'IN PROGRESS',
      applicant: 'Roshan K. Gunawardena',
      nationalId: '198731402281',
      phone: '077 458 9632',
      address: 'No. 112, High Level Road, Homagama',
      location: 'High Level Junction, Homagama Town (Near Clock Tower)',
      notes: 'Annual Trade Fair & Agricultural Exhibition Promotional Banner (Length: 15 ft, Width: 4 ft, Duration: 3 Months)',
      attachment: 'EXHIBITION_BANNER_FINAL_2026.PNG',
      timeline: [
        _ApplicationTimelineStep(
          title: 'අයදුම්පත් ඉදිරිපත් කිරීම',
          englishTitle: 'Application submitted',
          date: 'Jul 14, 2026',
          description: 'අයදුම්පත්‍රය සාර්ථකව හෝමාගම ප්‍රාදේශීය සභා ඩිජිටල් පද්ධතියේ ලියාපදිංචි විය.',
          englishDescription: 'The application was successfully registered in the Homagama Pradeshiya Sabha digital system.',
        ),
        _ApplicationTimelineStep(
          title: 'තාක්ෂණික ක්ෂේත්‍ර පරීක්ෂණය',
          englishTitle: 'Technical field inspection',
          date: 'Jul 15, 2026',
          description: 'අදාළ අංශයේ තාක්ෂණික නිලධාරී වෙත ක්ෂේත්‍ර පරීක්ෂාව සහ ලේඛන සත්‍යාපනය සඳහා යොමු කර ඇත.',
          englishDescription: 'Referred to the relevant technical officer for a site inspection and document verification.',
        ),
        _ApplicationTimelineStep(
          title: 'අවසන් අනුමැතිය සහ බලපත්‍ර නිකුතුව',
          englishTitle: 'Final approval and permit issuance',
          description:
              'අවසන් විධායක අනුමැතිය සහ සහතික නිකුතුව සඳහා බලාපොරොත්තු වේ.',
          englishDescription:
              'Awaiting final executive approval and certificate issuance.',
        ),
      ],
    ),
    _ApplicationRecord(
      id: 'WM-2026-019',
      date: 'Jul 08, 2026',
      titleEn: 'Commercial and Emergency Waste Removal Permit',
      titleSi: 'වාණිජ හා හදිසි කසළ ඉවත් කිරීමේ අවසර පත්‍රය',
      status: 'APPROVED',
      applicant: 'Nimal Jayatilleke',
      nationalId: '198123456789',
      phone: '071 854 1200',
      address: 'No. 205, High Level Road, Homagama Town',
      location: 'Homagama Green Supermarket & Food Emporium, High Level Rd',
      notes: 'Monthly Commercial Solid Waste Collection (Biodegradable: 450 kg/month, Non-Biodegradable: 180 kg/month)',
      attachment: 'TRADE_LICENSE_COPY_2026.PDF',
      timeline: [
        _ApplicationTimelineStep(
          title: 'අයදුම්පත් ඉදිරිපත් කිරීම',
          englishTitle: 'Application submitted',
          date: 'Jul 08, 2026',
          description: 'අයදුම්පත්‍රය සාර්ථකව හෝමාගම ප්‍රාදේශීය සභා ඩිජිටල් පද්ධතියේ ලියාපදිංචි විය.',
          englishDescription: 'The application was successfully registered in the Homagama Pradeshiya Sabha digital system.',
        ),
        _ApplicationTimelineStep(
          title: 'තාක්ෂණික ක්ෂේත්‍ර පරීක්ෂණය',
          englishTitle: 'Technical field inspection',
          date: 'Jul 09, 2026',
          description: 'අදාළ අංශයේ තාක්ෂණික නිලධාරී වෙත ක්ෂේත්‍ර පරීක්ෂාව සහ ලේඛන සත්‍යාපනය සඳහා යොමු කර ඇත.',
          englishDescription: 'Referred to the relevant technical officer for a site inspection and document verification.',
        ),
        _ApplicationTimelineStep(
          title: 'අවසන් අනුමැතිය සහ බලපත්‍ර නිකුතුව',
          englishTitle: 'Final approval and permit issuance',
          date: 'Jul 11, 2026',
          description: 'සභාපති/ලේකම්තුමාගේ අවසන් අනුමැතිය ලැබී ඇති අතර නිල ඩිජිටල් අවසර පත්‍රය නිකුත් කර ඇත.',
          englishDescription: 'Final approval was granted and the official digital permit was issued.',
        ),
      ],
    ),
    _ApplicationRecord(
      id: 'RE-2026-008',
      date: 'Jun 28, 2026',
      titleEn: 'Road Excavation Permit for Water Connections',
      titleSi: 'ජල සම්බන්ධතා සඳහා මාර්ග කැණීම් අවසර පත්‍රය',
      status: 'PENDING',
      applicant: 'Chaminda Perera',
      nationalId: '199012345678',
      phone: '071 285 5230',
      address: 'No. 45, Temple Road, Homagama',
      location: '4th Cross Lane, Temple Road, Homagama North',
      notes: 'Excavation of Carpeted Road for Water Board Main Pipeline Connection (Length: 12 meters, Depth: 1.5 meters)',
      attachment: 'WATER_BOARD_APPROVAL_LETTER.PDF',
      timeline: [
        _ApplicationTimelineStep(
          title: 'අයදුම්පත් ඉදිරිපත් කිරීම',
          englishTitle: 'Application submitted',
          date: 'Jun 28, 2026',
          description: 'අයදුම්පත්‍රය සාර්ථකව හෝමාගම ප්‍රාදේශීය සභා ඩිජිටල් පද්ධතියේ ලියාපදිංචි විය.',
          englishDescription: 'The application was successfully registered in the Homagama Pradeshiya Sabha digital system.',
        ),
        _ApplicationTimelineStep(
          title: 'තාක්ෂණික ක්ෂේත්‍ර පරීක්ෂණය',
          englishTitle: 'Technical field inspection',
          description: 'තාක්ෂණික නිලධාරියෙකු වෙත යොමු වන තෙක් පවතී.',
          englishDescription: 'Pending assignment to a technical officer.',
        ),
        _ApplicationTimelineStep(
          title: 'අවසන් අනුමැතිය සහ බලපත්‍ර නිකුතුව',
          englishTitle: 'Final approval and permit issuance',
          description:
              'අවසන් විධායක අනුමැතිය සහ සහතික නිකුතුව සඳහා බලාපොරොත්තු වේ.',
          englishDescription:
              'Awaiting final executive approval and certificate issuance.',
        ),
      ],
    ),
    _ApplicationRecord(
      id: 'GB-2026-015',
      date: 'Jun 15, 2026',
      titleEn: 'Gully Bowser Service Request',
      titleSi: 'ගලි බවුසරය ලබා ගැනීමේ ඉල්ලුම්පත්‍රය',
      status: 'APPROVED',
      applicant: 'Sujith Fernando',
      nationalId: '198544332211',
      phone: '075 444 3322',
      address: 'No. 88, Katuwana Industrial Estate, Homagama',
      notes: 'Emergency Septic Tank & Wastewater Pit Clearance (Capacity: 5000 Liters, Commercial Premises)',
      attachment: 'PREMISES_ASSESSMENT_TAX_RECEIPT.PDF',
      timeline: [
        _ApplicationTimelineStep(
          title: 'අයදුම්පත් ඉදිරිපත් කිරීම',
          englishTitle: 'Application submitted',
          date: 'Jun 15, 2026',
          description: 'අයදුම්පත්‍රය සාර්ථකව හෝමාගම ප්‍රාදේශීය සභා ඩිජිටල් පද්ධතියේ ලියාපදිංචි විය.',
          englishDescription: 'The application was successfully registered in the Homagama Pradeshiya Sabha digital system.',
        ),
        _ApplicationTimelineStep(
          title: 'තාක්ෂණික ක්ෂේත්‍ර පරීක්ෂණය',
          englishTitle: 'Technical field inspection',
          date: 'Jun 16, 2026',
          description: 'අදාළ අංශයේ තාක්ෂණික නිලධාරී වෙත ක්ෂේත්‍ර පරීක්ෂාව සහ ලේඛන සත්‍යාපනය සඳහා යොමු කර ඇත.',
          englishDescription: 'Referred to the relevant technical officer for a site inspection and document verification.',
        ),
        _ApplicationTimelineStep(
          title: 'අවසන් අනුමැතිය සහ බලපත්‍ර නිකුතුව',
          englishTitle: 'Final approval and permit issuance',
          date: 'Jun 16, 2026',
          description: 'සභාපති/ලේකම්තුමාගේ අවසන් අනුමැතිය ලැබී ඇති අතර නිල ඩිජිටල් අවසර පත්‍රය නිකුත් කර ඇත.',
          englishDescription: 'Final approval was granted and the official digital permit was issued.',
        ),
      ],
    ),
    _ApplicationRecord(
      id: 'SL-2026-031',
      date: 'May 20, 2026',
      titleEn: 'Street Line, Non-Vesting and Municipal Certificates',
      titleSi: 'වීදි රේඛා, නොපවරා ගැනීමේ සහ නාගරික සහතික',
      status: 'REJECTED',
      applicant: 'K. Premadasa',
      nationalId: '197855667788',
      phone: '072 111 2233',
      address: 'No. 12, Station Road, Homagama',
      location: 'Lot 04, Plan SP-1204, Station Road, Homagama',
      notes: 'Street Line & Building Limit Verification Certificate (Returned due to missing survey plan annexure B)',
      attachment: 'INCOMPLETE_SURVEY_PLAN.PDF',
      timeline: [
        _ApplicationTimelineStep(
          title: 'අයදුම්පත් ඉදිරිපත් කිරීම',
          englishTitle: 'Application submitted',
          date: 'May 20, 2026',
          description: 'අයදුම්පත්‍රය සාර්ථකව හෝමාගම ප්‍රාදේශීය සභා ඩිජිටල් පද්ධතියේ ලියාපදිංචි විය.',
          englishDescription: 'The application was successfully registered in the Homagama Pradeshiya Sabha digital system.',
        ),
        _ApplicationTimelineStep(
          title: 'තාක්ෂණික ක්ෂේත්‍ර පරීක්ෂණය',
          englishTitle: 'Technical field inspection',
          date: 'May 22, 2026',
          description: 'අදාළ අංශයේ තාක්ෂණික නිලධාරී වෙත ක්ෂේත්‍ර පරීක්ෂාව සහ ලේඛන සත්‍යාපනය සඳහා යොමු කර ඇත.',
          englishDescription: 'Referred to the relevant technical officer for a site inspection and document verification.',
        ),
        _ApplicationTimelineStep(
          title: 'අවසන් තීරණය (නැවත යොමු කිරීම/ප්‍රතික්ෂේප කිරීම)',
          englishTitle: 'Final decision (returned/rejected)',
          date: 'May 24, 2026',
          description: 'තාක්ෂණික පරීක්ෂාවෙන් පසු විස්තර අසම්පූර්ණ බැවින් අයදුම්පත්‍රය නැවත යොමු කර හෝ ප්‍රතික්ෂේප කර ඇත.',
          englishDescription: 'The application was returned or rejected after technical review because information was incomplete.',
        ),
      ],
    ),
  ];

  bool get _isSinhala => widget.languageCode == 'si';

  String _applicationTitle(_ApplicationRecord record) =>
      _isSinhala ? record.titleSi : record.titleEn;

  List<_ApplicationItem> get _catalog => _isSinhala
      ? const [
          _ApplicationItem(
            title: 'ප්‍රචාරක දැන්වීම් සහ ප්‍රදර්ශන පුවරු අවසර පත්‍රය',
            description: 'හෝමාගම ප්‍රාදේශීය සභා බලප්‍රදේශය තුළ ප්‍රචාරක බැනර්, නාමපුවරු සහ වාණිජ දැන්වීම් ප්‍රදර්ශනය කිරීම සඳහා නිල අවසර පත්‍රය ලබා ගැනීම.',
            code: 'හෝ/ප්‍රාස/3/3',
            icon: Icons.campaign_outlined,
            formType: 'advertising',
          ),
          _ApplicationItem(
            title: 'වාණිජ හා හදිසි කසළ ඉවත් කිරීමේ අවසර පත්‍රය',
            description: 'ව්‍යාපාරික ආයතන, කර්මාන්ත හා ආයතන සඳහා මාසික හෝ හදිසි කසළ ඉවත් කිරීමේ නාගරික සේවාවන් ලබා ගැනීම.',
            code: 'WM-SWM-02',
            icon: Icons.delete_outline,
            formType: 'waste',
          ),
          _ApplicationItem(
            title: 'ජල සම්බන්ධතා සඳහා මාර්ග කැණීම් අවසර පත්‍රය',
            description: 'ජල සම්පාදන සම්බන්ධතා ලබා ගැනීම සඳහා තාර, කාපට්, කොන්ක්‍රීට් හෝ බොරළු මාර්ග කැණීමට ප්‍රාදේශීය සභා අවසරය ලබා ගැනීම.',
            code: 'හෝ/ප්‍රාස/3/8/මාර්ග කැණීම්',
            icon: Icons.construction_outlined,
            formType: 'road',
          ),
          _ApplicationItem(
            title: 'ගලි බවුසරය ලබා ගැනීමේ ඉල්ලුම්පත්‍රය',
            description: 'නේවාසික, ව්‍යාපාරික, කර්මාන්ත හෝ රාජ්‍ය ආයතනවල අපජලය හා ගලි ටැංකි හිස් කිරීම සඳහා ප්‍රාදේශීය සභා ගලි බවුසර රථය වෙන්කර ගැනීම.',
            code: 'ගලි බවුසර ඉල්ලුම',
            icon: Icons.local_shipping_outlined,
            formType: 'gully',
          ),
          _ApplicationItem(
            title: 'කර්මාන්ත හා ව්‍යාපාර බදු අයදුම්පත්‍රය - "ඒ" කොටස',
            description: 'වාර්ෂික කර්මාන්ත හා ව්‍යාපාර බදු තක්සේරු ඉල්ලුම්පත්‍රයේ "ඒ" කොටස හෝමාගම ප්‍රාදේශීය සභාවේ ප්‍රධාන කාර්යාලය වෙත ඉදිරිපත් කිරීම.',
            code: 'ව්‍යාපාර බදු - "ඒ" කොටස',
            icon: Icons.account_balance_outlined,
            formType: 'businessTax',
          ),
          _ApplicationItem(
            title: 'වීදි රේඛා, නොපවරා ගැනීමේ සහ නාගරික සහතික',
            description: 'වීදි රේඛා සහ ගොඩනැගිලි සීමා සහතික, වරිපනම් බදු ගෙවීම් තහවුරු කිරීමේ සහතික හෝ ප්‍රාදේශීය සභා පොදු මාර්ග සහතික ලබා ගැනීම.',
            code: 'SL-NVC-01',
            icon: Icons.description_outlined,
            formType: 'certificates',
          ),
        ]
      : const [
          _ApplicationItem(
            title: 'Advertising and Signboard Permit',
            description: 'Apply for an official permit to display banners, name boards and commercial advertisements within Homagama Pradeshiya Sabha.',
            code: 'HO/PS/3/3',
            icon: Icons.campaign_outlined,
            formType: 'advertising',
          ),
          _ApplicationItem(
            title: 'Commercial and Emergency Waste Removal Permit',
            description: 'Request scheduled monthly or emergency municipal waste removal for businesses, industries and institutions.',
            code: 'WM-SWM-02',
            icon: Icons.delete_outline,
            formType: 'waste',
          ),
          _ApplicationItem(
            title: 'Road Excavation Permit for Water Connections',
            description: 'Request permission to excavate a tar, carpet, concrete or gravel road for a water supply connection.',
            code: 'HO/PS/3/8/ROAD EXCAVATION',
            icon: Icons.construction_outlined,
            formType: 'road',
          ),
          _ApplicationItem(
            title: 'Gully Bowser Service Request',
            description: 'Book the Pradeshiya Sabha gully bowser to empty septic tanks for residential, commercial, industrial or public premises.',
            code: 'GULLY BOWSER REQUEST',
            icon: Icons.local_shipping_outlined,
            formType: 'gully',
          ),
          _ApplicationItem(
            title: 'Industry and Business Tax Application - Part A',
            description: 'Submit Part A of the annual industry and business tax assessment application to the Homagama Pradeshiya Sabha main office.',
            code: 'BUSINESS TAX - PART A',
            icon: Icons.account_balance_outlined,
            formType: 'businessTax',
          ),
          _ApplicationItem(
            title: 'Street Line, Non-Vesting and Municipal Certificates',
            description: 'Request street line, building limit, assessment tax payment or municipal public road certificates.',
            code: 'SL-NVC-01',
            icon: Icons.description_outlined,
            formType: 'certificates',
          ),
        ];

  List<_ApplicationItem> get _filteredCatalog {
    final query = _searchQuery.toLowerCase();
    return _catalog
        .where(
          (application) =>
              application.title.toLowerCase().contains(query) ||
              application.description.toLowerCase().contains(query) ||
              application.code.toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _startApplication(_ApplicationItem application) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _ApplicationFormPage(
          application: application,
          languageCode: widget.languageCode,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTitleAndTabs(),
                        const SizedBox(height: 24),
                        if (!_showMyApplications) ...[
                          Text(
                            _isSinhala
                                ? 'අයදුම්පත් පෙරහන'
                                : 'Filter applications',
                            style: const TextStyle(
                              color: _textDark,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _searchController,
                            onChanged: (value) =>
                                setState(() => _searchQuery = value.trim()),
                            decoration: InputDecoration(
                              hintText: _isSinhala
                                  ? 'අයදුම්පත් සොයන්න...'
                                  : 'Search applications...',
                              prefixIcon: const Icon(
                                Icons.search,
                                color: _textGrey,
                              ),
                              suffixIcon: _searchQuery.isEmpty
                                  ? null
                                  : IconButton(
                                      onPressed: () {
                                        _searchController.clear();
                                        setState(() => _searchQuery = '');
                                      },
                                      icon: const Icon(Icons.close),
                                    ),
                              filled: true,
                              fillColor: const Color(0xFFF3F4F6),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                          const SizedBox(height: 22),
                        ],
                        if (_showMyApplications)
                          _buildMyApplications()
                        else if (_filteredCatalog.isEmpty)
                          _buildSearchEmptyState()
                        else
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final columns = constraints.maxWidth >= 900
                                  ? 3
                                  : constraints.maxWidth >= 600
                                  ? 2
                                  : 1;
                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: _filteredCatalog.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: columns,
                                      crossAxisSpacing: 16,
                                      mainAxisSpacing: 16,
                                      mainAxisExtent: 230,
                                    ),
                                itemBuilder: (context, index) =>
                                    _ApplicationCard(
                                      application: _filteredCatalog[index],
                                      isSinhala: _isSinhala,
                                      onTap: () => _startApplication(
                                        _filteredCatalog[index],
                                      ),
                                    ),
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
                      color: _maroon,
                      size: 38,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Homagama Pradeshiya Sabha',
                    style: TextStyle(
                      color: _textDark,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const Text(
                '+94 11 285 5230',
                style: TextStyle(
                  color: _textGrey,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          color: _maroon,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).maybePop(),
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                tooltip: _isSinhala
                    ? 'උපකරණ පුවරුවට ආපසු'
                    : 'Back to dashboard',
              ),
              Expanded(
                child: Text(
                  _isSinhala
                      ? 'හෝමාගම ප්‍රාදේශීය සභාව'
                      : 'Homagama Pradeshiya Sabha',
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
                _isSinhala ? 'සත්‍යාපිත පුරවැසියා' : 'Verified Citizen',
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

  Widget _buildTitleAndTabs() {
    final title = _isSinhala
        ? 'ඩිජිටල් පුරවැසි අයදුම්පත් හා බලපත්‍ර පැනලය'
        : 'Digital Citizen Applications and Permits';
    final description = _isSinhala
        ? 'හෝමාගම ප්‍රාදේශීය සභාවේ නිල අයදුම්පත් හා අවසර පත්‍ර මාර්ගගතව ඉදිරිපත් කරන්න හෝ ඉදිරිපත් කළ අයදුම්පත් වල ප්‍රගතිය නිරීක්ෂණය කරන්න.'
        : 'Submit official applications and permits online or track the progress of applications you have already submitted.';

    return LayoutBuilder(
      builder: (context, constraints) {
        final titleAndDescription = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: _textDark,
                fontSize: 25,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(
                color: _textGrey,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ],
        );
        final tabs = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _PageTab(
              label: _isSinhala
                  ? 'නව අයදුම්පත් (Permit Catalog)'
                  : 'New Applications (Permit Catalog)',
              selected: !_showMyApplications,
              onTap: () => setState(() => _showMyApplications = false),
            ),
            const SizedBox(width: 8),
            _PageTab(
              label: _isSinhala ? 'මගේ අයදුම්පත්' : 'My Applications',
              count: '5',
              selected: _showMyApplications,
              onTap: () => setState(() => _showMyApplications = true),
            ),
          ],
        );

        if (constraints.maxWidth >= 780) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: titleAndDescription),
              const SizedBox(width: 20),
              tabs,
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titleAndDescription,
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: tabs,
            ),
          ],
        );
      },
    );
  }

  Widget _buildMyApplications() {
    final visibleRecords = _applicationRecords.where((record) {
      final matchesStatus =
          _applicationStatusFilter == 'ALL' ||
          record.status == _applicationStatusFilter;
      final query = _searchQuery.toLowerCase();
      final matchesSearch =
          record.id.toLowerCase().contains(query) ||
          _applicationTitle(record).toLowerCase().contains(query);
      return matchesStatus && matchesSearch;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _isSinhala ? 'පුරවැසි අයදුම්පත් පැනලය' : 'Citizen Applications',
          style: const TextStyle(
            color: _textDark,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _isSinhala
              ? 'ඔබ විසින් ඉදිරිපත් කරන ලද අයදුම්පත් කළමනාකරණය කර ඒවායේ ප්‍රගතිය තත්‍ය කාලීනව නිරීක්ෂණය කරන්න.'
              : 'Manage submitted applications and track their progress.',
          style: const TextStyle(color: _textGrey, fontSize: 13, height: 1.5),
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final cards = [
              _ApplicationSummaryCard(
                title: _isSinhala ? 'මුළු අයදුම්පත්' : 'Total Applications',
                value: '05',
                note: '▲ Dynamic tracking enabled',
              ),
              _ApplicationSummaryCard(
                title: _isSinhala ? 'පරීක්ෂණ මට්ටමේ (Active)' : 'Active',
                value: '02',
                note: 'Currently under review',
              ),
              _ApplicationSummaryCard(
                title: _isSinhala ? 'අනුමත කළ බලපත්‍ර' : 'Approved Permits',
                value: '02',
                note: '✓ Live permit issuance',
              ),
            ];
            if (constraints.maxWidth >= 700) {
              return Row(
                children: [
                  for (var index = 0; index < cards.length; index++) ...[
                    if (index > 0) const SizedBox(width: 12),
                    Expanded(child: cards[index]),
                  ],
                ],
              );
            }
            return Column(
              children: [
                for (var index = 0; index < cards.length; index++) ...[
                  if (index > 0) const SizedBox(height: 10),
                  cards[index],
                ],
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: _borderGrey),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [
                  Text(
                    _isSinhala ? 'මගේ අයදුම්පත්' : 'My Applications',
                    style: const TextStyle(
                      color: _textDark,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(
                    width: 190,
                    child: DropdownButtonFormField<String>(
                      value: _applicationStatusFilter,
                      isDense: true,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                      ),
                      items: [
                        DropdownMenuItem(
                          value: 'ALL',
                          child: Text(
                            _isSinhala ? 'සියලුම තත්ත්වයන්' : 'All Statuses',
                          ),
                        ),
                        for (final status in [
                          'PENDING',
                          'IN PROGRESS',
                          'APPROVED',
                          'REJECTED',
                        ])
                          DropdownMenuItem(value: status, child: Text(status)),
                      ],
                      onChanged: (value) => setState(
                        () => _applicationStatusFilter = value ?? 'ALL',
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 230,
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) =>
                          setState(() => _searchQuery = value.trim()),
                      decoration: InputDecoration(
                        hintText: _isSinhala ? 'සොයන්න...' : 'Search...',
                        prefixIcon: const Icon(Icons.search),
                        isDense: true,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => setState(() {
                      _showMyApplications = false;
                      _searchQuery = '';
                      _searchController.clear();
                    }),
                    icon: const Icon(Icons.add, size: 17),
                    label: Text(
                      _isSinhala ? 'නව අයදුම්පත්‍රයක්' : 'New Application',
                    ),
                    style: FilledButton.styleFrom(backgroundColor: _maroon),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (visibleRecords.isEmpty)
                _EmptyState(
                  title: _isSinhala
                      ? 'අයදුම්පත් හමු නොවීය'
                      : 'No applications found',
                  description: _isSinhala
                      ? 'වෙනත් වචනයක් හෝ තත්ත්වයක් තෝරා නැවත සොයන්න.'
                      : 'Try a different search or status.',
                )
              else
                LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 950) {
                      return Column(
                        children: [
                          for (final record in visibleRecords)
                            Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 9),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: _borderGrey),
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          record.id,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      _ApplicationStatusBadge(
                                        status: record.status,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    _applicationTitle(record),
                                    style: const TextStyle(
                                      color: _textDark,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    record.date,
                                    style: const TextStyle(
                                      color: _textGrey,
                                      fontSize: 10,
                                    ),
                                  ),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: () =>
                                          _showApplicationDetails(record),
                                      child: Text(
                                        _isSinhala
                                            ? 'විස්තර පරීක්ෂා කරන්න'
                                            : 'View details',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      );
                    }
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        headingRowColor: WidgetStateProperty.all(
                          const Color(0xFFF9FAFB),
                        ),
                        columns: [
                          DataColumn(
                            label: Text(
                              _isSinhala ? 'අයදුම්පත් අංකය' : 'Application ID',
                            ),
                          ),
                          DataColumn(label: Text(_isSinhala ? 'දිනය' : 'Date')),
                          DataColumn(
                            label: Text(
                              _isSinhala
                                  ? 'අයදුම්පත් වර්ගය / සහතිකය'
                                  : 'Application / Certificate',
                            ),
                          ),
                          DataColumn(
                            label: Text(_isSinhala ? 'තත්ත්වය' : 'Status'),
                          ),
                          DataColumn(
                            label: Text(_isSinhala ? 'ක්‍රියාකාරකම' : 'Action'),
                          ),
                        ],
                        rows: [
                          for (final record in visibleRecords)
                            DataRow(
                              cells: [
                                DataCell(Text(record.id)),
                                DataCell(Text(record.date)),
                                DataCell(
                                  SizedBox(
                                    width: 250,
                                    child: Text(
                                      _applicationTitle(record),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                                DataCell(
                                  _ApplicationStatusBadge(
                                    status: record.status,
                                  ),
                                ),
                                DataCell(
                                  TextButton(
                                    onPressed: () =>
                                        _showApplicationDetails(record),
                                    child: Text(
                                      _isSinhala
                                          ? 'විස්තර පරීක්ෂා කරන්න'
                                          : 'View details',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    );
                  },
                ),
              const SizedBox(height: 8),
              Text(
                'Showing ${visibleRecords.length} of 5 applications',
                style: const TextStyle(color: _textGrey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showApplicationDetails(_ApplicationRecord record) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _isSinhala ? 'අයදුම්පත් විස්තරය' : 'Application details',
              style: const TextStyle(fontSize: 14, color: _textGrey),
            ),
            const SizedBox(height: 4),
            Text(record.id, style: const TextStyle(fontSize: 19)),
          ],
        ),
        content: SizedBox(
          width: 560,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: _borderGrey),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _isSinhala ? 'වත්මන් තත්ත්වය' : 'Current Status',
                              style: const TextStyle(
                                color: _textGrey,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          _ApplicationStatusBadge(status: record.status),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(_applicationStatusDescription(record.status)),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                _detailField(
                  _isSinhala ? 'අයදුම්කරුගේ නම' : 'Applicant name',
                  record.applicant,
                ),
                _detailField(
                  _isSinhala ? 'ජාතික හැඳුනුම්පත් අංකය' : 'National ID',
                  record.nationalId,
                ),
                _detailField(
                  _isSinhala ? 'දුරකථන අංකය' : 'Phone number',
                  record.phone,
                ),
                _detailField(
                  _isSinhala ? 'ඉදිරිපත් කළ දිනය' : 'Submitted date',
                  record.date,
                ),
                _detailField(_isSinhala ? 'ලිපිනය' : 'Address', record.address),
                if (record.location != null)
                  _detailField(
                    _isSinhala ? 'සේවා/ප්‍රදර්ශන ස්ථානය' : 'Service location',
                    record.location!,
                  ),
                _detailField(
                  _isSinhala ? 'අයදුම්පත් වර්ගය' : 'Application type',
                  _applicationTitle(record),
                ),
                const SizedBox(height: 6),
                _detailSectionTitle(
                  _isSinhala ? 'විශේෂ විස්තර සහ නියමයන්' : 'Special details',
                ),
                const SizedBox(height: 5),
                Text(record.notes),
                const SizedBox(height: 18),
                _detailSectionTitle(
                  _isSinhala ? 'ප්‍රගති කාලරේඛාව' : 'Progress timeline',
                ),
                const SizedBox(height: 8),
                for (final step in record.timeline)
                  _buildApplicationTimelineStep(step),
                const SizedBox(height: 10),
                _detailSectionTitle(
                  _isSinhala ? 'අමුණා ඇති ලේඛනය' : 'Attached document',
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    border: Border.all(color: _borderGrey),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.folder_open, color: _maroon),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              record.attachment,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              _isSinhala
                                  ? '✓ සත්‍යාපිත ගොනුව'
                                  : '✓ Verified File',
                              style: const TextStyle(
                                color: Color(0xFF15803D),
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(_isSinhala ? 'වසා දමන්න' : 'Close'),
          ),
        ],
      ),
    );
  }

  Widget _detailField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: _textGrey,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          Text(value, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  Widget _detailSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: _textDark,
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildApplicationTimelineStep(_ApplicationTimelineStep step) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            step.date == null
                ? Icons.radio_button_unchecked
                : Icons.check_circle,
            color: step.date == null ? _textGrey : const Color(0xFF15803D),
            size: 18,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        _isSinhala ? step.title : step.englishTitle,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (step.date != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        step.date!,
                        style: const TextStyle(color: _textGrey, fontSize: 10),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  _isSinhala ? step.description : step.englishDescription,
                  style: const TextStyle(color: _textGrey, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _applicationStatusDescription(String status) {
    return switch (status) {
      'IN PROGRESS' =>
        _isSinhala
            ? 'අදාළ තාක්ෂණික නිලධාරීන් විසින් ඔබගේ අයදුම්පත්‍රය සහ ස්ථානය දැනට පරීක්ෂා කරමින් පවතී.'
            : 'Your application and location are currently being reviewed by the relevant technical officers.',
      'APPROVED' =>
        _isSinhala
            ? 'ඔබගේ අයදුම්පත්‍රය අනුමත කර ඇති අතර අදාළ අවසර පත්‍රය/සහතිකය නිකුත් කර ඇත.'
            : 'Your application has been approved and the relevant permit or certificate has been issued.',
      'PENDING' =>
        _isSinhala
            ? 'ඔබගේ ඉල්ලුම්පත්‍රය සාර්ථකව පද්ධතියට ලැබී ඇති අතර තාක්ෂණික පරීක්ෂණ අංශයට යොමු කෙරෙමින් පවතී.'
            : 'Your application was received and is being referred to the technical inspection division.',
      'REJECTED' =>
        _isSinhala
            ? 'අවශ්‍ය ලිපිලේඛන හෝ තාක්ෂණික නිර්ණායක සපුරා නොමැති බැවින් මෙම අයදුම්පත්‍රය ප්‍රතික්ෂේප වී හෝ නැවත යොමු කර ඇත.'
            : 'This application was rejected or returned because required documents or technical criteria were not met.',
      _ => status,
    };
  }

  Widget _buildSearchEmptyState() {
    return _EmptyState(
      title: _isSinhala ? 'අයදුම්පත් හමු නොවීය' : 'No applications found',
      description: _isSinhala
          ? 'වෙනත් වචනයක් භාවිතයෙන් සොයන්න.'
          : 'Try searching with a different keyword.',
    );
  }
}

class _ApplicationItem {
  final String title;
  final String description;
  final String code;
  final IconData icon;
  final String formType;

  const _ApplicationItem({
    required this.title,
    required this.description,
    required this.code,
    required this.icon,
    required this.formType,
  });
}

class _ApplicationRecord {
  final String id;
  final String date;
  final String titleEn;
  final String titleSi;
  final String status;
  final String applicant;
  final String nationalId;
  final String phone;
  final String address;
  final String? location;
  final String notes;
  final String attachment;
  final List<_ApplicationTimelineStep> timeline;

  const _ApplicationRecord({
    required this.id,
    required this.date,
    required this.titleEn,
    required this.titleSi,
    required this.status,
    required this.applicant,
    required this.nationalId,
    required this.phone,
    required this.address,
    this.location,
    required this.notes,
    required this.attachment,
    required this.timeline,
  });
}

class _ApplicationTimelineStep {
  final String title;
  final String englishTitle;
  final String? date;
  final String description;
  final String englishDescription;

  const _ApplicationTimelineStep({
    required this.title,
    required this.englishTitle,
    this.date,
    required this.description,
    required this.englishDescription,
  });
}

class _ApplicationFormPage extends StatefulWidget {
  final _ApplicationItem application;
  final String languageCode;

  const _ApplicationFormPage({
    required this.application,
    required this.languageCode,
  });

  @override
  State<_ApplicationFormPage> createState() => _ApplicationFormPageState();
}

class _ApplicationFormPageState extends State<_ApplicationFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, String?> _selections = {};
  bool _agreed = false;
  bool _maintenanceAgreed = true;
  PlatformFile? _attachment;

  bool get _isSinhala => widget.languageCode == 'si';

  String _text(String english, String sinhala) =>
      _isSinhala ? sinhala : english;

  String get _formTitle => switch (widget.application.formType) {
    'advertising' => _text(
      'Application for Displaying Advertisements',
      'ප්‍රචාරක දැන්වීම් ප්‍රදර්ශනය කිරීම සම්බන්ධ අයදුම් පත්‍රය',
    ),
    'waste' => _text(
      'Waste Removal Service Application',
      'කසළ ඉවත්කිරීම සඳහා ස්ථාන පිළිබඳ අයදුම්පත / වාර්තාව',
    ),
    'road' => _text(
      'Road Excavation Permit for Water Connection',
      'ජලනළ සම්බන්ධය සඳහා මාර්ග කැණීම් අවසර පත්‍රය',
    ),
    'gully' => _text(
      'Gully Bowser Service Request',
      'ගලි බවුසරය ලබා ගැනීමේ ඉල්ලුම්පත්‍රය',
    ),
    'businessTax' => _text(
      '2026 Industry / Business Tax Application - Part A',
      '2026 වර්ෂයට කර්මාන්ත / ව්‍යාපාර බදු ගෙවීමේ අයදුම්පත්‍රය - "ඒ" කොටස',
    ),
    _ => _text(
      'Application for Street Line and Non-Vesting Certificates',
      'වීථි රේඛා හා නොපවරා ගැනීමේ සහතික ඉල්ලුම් කිරීම',
    ),
  };

  List<_ApplicationFormSection> get _sections => [
    ..._applicationSections(widget.application.formType),
    const _ApplicationFormSection(
      titleEn: 'Declaration and Signature',
      titleSi: 'ප්‍රකාශය සහ අත්සන',
      fields: [
        _ApplicationFormField('date', 'Date', 'දිනය', required: true),
        _ApplicationFormField(
          'signature',
          'Applicant signature',
          'අයදුම්කරුගේ අත්සන',
          required: true,
        ),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    for (final section in _sections) {
      for (final field in section.fields) {
        if (field.optionsEn.isEmpty) {
          _controllers[field.id] = TextEditingController(
            text: field.id == 'date' ? _today : '',
          );
        }
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  List<_ApplicationFormSection> _applicationSections(String type) {
    switch (type) {
      case 'advertising':
        return const [
          _ApplicationFormSection(
            titleEn: 'Applicant Information (01 - 04)',
            titleSi: 'අයදුම්කරුගේ තොරතුරු (01 - 04)',
            fields: [
              _ApplicationFormField(
                'name',
                'Applicant full name',
                'අයදුම්කරුගේ සම්පූර්ණ නම',
                hintEn: 'e.g. Roshan K. Gunawardena',
                hintSi: 'උදා: රොෂාන් කේ. ගුණවර්ධන',
                required: true,
              ),
              _ApplicationFormField(
                'address',
                'Permanent address',
                'ස්ථිර ලිපිනය',
                required: true,
              ),
              _ApplicationFormField(
                'nic',
                'National Identity Card number',
                'ජාතික හැඳුනුම්පත් අංකය',
                required: true,
              ),
              _ApplicationFormField(
                'phone',
                'Telephone number',
                'දුරකථන අංකය',
                required: true,
              ),
            ],
          ),
          _ApplicationFormSection(
            titleEn: 'Advertising Location Details (05 - 06)',
            titleSi: 'ප්‍රචාරක දැන්වීම් ප්‍රදර්ශනය කරන ස්ථානය පිළිබඳ විස්තර (05 - 06)',
            fields: [
              _ApplicationFormField(
                'site',
                'Address where advertisement will be displayed',
                'ප්‍රචාරක දැන්වීම් ප්‍රදර්ශනය කිරීමට බලාපොරොත්තු වන ස්ථානයේ ලිපිනය',
                required: true,
              ),
              _ApplicationFormField(
                'ownerAddress',
                'Owner address if the location is private property',
                'අදාළ ස්ථානය පෞද්ගලික ඉඩමක් නම් අයිතිකරුගේ ලිපිනය',
              ),
            ],
          ),
          _ApplicationFormSection(
            titleEn: 'Advertisement Description and Plan (07 - 08)',
            titleSi: 'දැන්වීම පිළිබඳ විස්තරය සහ සැලැස්ම (07 - 08)',
            fields: [
              _ApplicationFormField(
                'description',
                'Description of advertisement',
                'ප්‍රදර්ශනය කිරීමට බලාපොරොත්තු වන දැන්වීම පිළිබඳ විස්තරය',
                required: true,
                multiline: true,
              ),
              _ApplicationFormField(
                'type',
                'Advertisement type',
                'ප්‍රදර්ශනය කිරීමට බලාපොරොත්තු වන දැන්වීම් වර්ගය',
                required: true,
                optionsEn: ['Banner', 'Board / Hoarding'],
                optionsSi: ['බැනර්', 'පුවරු'],
              ),
              _ApplicationFormField(
                'length',
                'Length (feet)',
                'දිග (අඩි වලින්)',
                required: true,
                numeric: true,
              ),
              _ApplicationFormField(
                'width',
                'Width (feet)',
                'පළල (අඩි වලින්)',
                required: true,
                numeric: true,
              ),
            ],
          ),
        ];
      case 'waste':
        return const [
          _ApplicationFormSection(
            titleEn: 'Applicant and Organization Information (01 - 04)',
            titleSi: 'ඉල්ලුම්කරු සහ ආයතන තොරතුරු (01 - 04)',
            fields: [
              _ApplicationFormField(
                'name',
                'Applicant name',
                'ඉල්ලුම්කරුගේ නම',
                required: true,
              ),
              _ApplicationFormField(
                'business',
                'Organization name',
                'ආයතනයේ නම',
                required: true,
              ),
              _ApplicationFormField(
                'address',
                'Organization address',
                'ආයතනයේ ලිපිනය',
                required: true,
              ),
              _ApplicationFormField(
                'phone',
                'Telephone number',
                'දුරකථන අංකය',
                required: true,
              ),
            ],
          ),
          _ApplicationFormSection(
            titleEn: 'Waste Removal Basis and Quantities (05)',
            titleSi: 'කසළ ඉවත්කිරීමේ පදනම සහ ප්‍රමාණයන් (05)',
            fields: [
              _ApplicationFormField(
                'plan',
                'Monthly or emergency waste removal',
                'කසළ ඉවත්කිරීම මාසික පදනම / හදිසි ඉවත්කිරීම',
                required: true,
                optionsEn: [
                  'Monthly scheduled removal',
                  'One-time emergency removal',
                ],
                optionsSi: ['මාසික පදනම', 'හදිසි ඉවත්කිරීම'],
              ),
              _ApplicationFormField(
                'organic',
                'Monthly biodegradable waste (Kg)',
                'මසකට ඉවත්කරන දිරන කසළ ප්‍රමාණය (Kg)',
                numeric: true,
              ),
              _ApplicationFormField(
                'nonOrganic',
                'Monthly non-biodegradable waste (Kg)',
                'මසකට ඉවත්කරන නොදිරන කසළ ප්‍රමාණය (Kg)',
                numeric: true,
              ),
            ],
          ),
        ];
      case 'road':
        return const [
          _ApplicationFormSection(
            titleEn: 'Letter Reference Details',
            titleSi: 'ලිපි යොමු තොරතුරු',
            fields: [
              _ApplicationFormField(
                'letterNo',
                'NWSDB letter reference number',
                'උක්ත කරුණ සඳහා වූ ලිපි අංකය',
                required: true,
              ),
              _ApplicationFormField(
                'letterDate',
                'Date of letter',
                'ලිපියේ දිනය',
                required: true,
              ),
              _ApplicationFormField(
                'location',
                'Location within Homagama Pradeshiya Sabha',
                'හෝමාගම ප්‍රාදේශීය සභා බල ප්‍රදේශයට අයත් අංක / ස්ථානය',
                required: true,
              ),
            ],
          ),
          _ApplicationFormSection(
            titleEn: 'Road Type and Excavation Quantity',
            titleSi: 'මාර්ග වර්ගය සහ කැණීම් ප්‍රමාණය',
            fields: [
              _ApplicationFormField(
                'roadType',
                'Road type',
                'මාර්ගයේ වර්ගය තෝරන්න',
                required: true,
                optionsEn: [
                  'Tar road',
                  'Carpet road',
                  'Concrete road',
                  'Interlocking paving blocks',
                  'Gravel road',
                ],
                optionsSi: [
                  'තාර මාර්ගයේ',
                  'කාපට් මාර්ගයේ',
                  'කොන්ක්‍රීට් මාර්ගයේ',
                  'කොන්ක්‍රීට් ගල් අතුරන ලද මාර්ගයේ',
                  'බොරළු මාර්ගයේ',
                ],
              ),
              _ApplicationFormField(
                'area',
                'Excavation area (square metres)',
                'කැණීම් සඳහා වර්ග මීටර් ප්‍රමාණය',
                required: true,
                numeric: true,
              ),
              _ApplicationFormField(
                'fee',
                'Fee paid (LKR)',
                'ගෙවන ලද ගාස්තුව (රු.)',
                numeric: true,
              ),
              _ApplicationFormField(
                'applicant',
                'Applicant / Organization',
                'අයදුම්කරු / ආයතනය',
                required: true,
              ),
            ],
          ),
        ];
      case 'gully':
        return const [
          _ApplicationFormSection(
            titleEn: 'Applicant Information (01 - 04)',
            titleSi: 'අයදුම්කරුගේ තොරතුරු (01 - 04)',
            fields: [
              _ApplicationFormField('name', 'Name', 'නම', required: true),
              _ApplicationFormField(
                'nic',
                'National Identity Card number',
                'ජාතික හැඳුනුම්පත් අංකය',
                required: true,
              ),
              _ApplicationFormField(
                'address',
                'Address',
                'ලිපිනය',
                required: true,
              ),
              _ApplicationFormField(
                'phone',
                'Telephone number',
                'දුරකථන අංකය',
                required: true,
              ),
            ],
          ),
          _ApplicationFormSection(
            titleEn: 'Site Information and Number of Loads (05 - 08)',
            titleSi: 'ස්ථානයේ තොරතුරු සහ ලෝඩ් ගණන (05 - 08)',
            fields: [
              _ApplicationFormField(
                'site',
                'Address of septic tank / wastewater',
                'ගලි ටැංකිය / අපජලය වල පිහිටි ස්ථානයේ ලිපිනය',
                required: true,
              ),
              _ApplicationFormField(
                'siteType',
                'Type of premises',
                'ස්ථානයේ ස්වභාවය / ආයතන වර්ගය',
                required: true,
                optionsEn: [
                  'Residential',
                  'Commercial',
                  'Industrial',
                  'Government institution',
                ],
                optionsSi: [
                  'නේවාසික',
                  'ව්‍යාපාරික',
                  'කර්මාන්ත',
                  'රාජ්‍ය ආයතනයක්',
                ],
              ),
              _ApplicationFormField(
                'loads',
                'Number of loads required',
                'ඉවත් කළ යුතු ලෝඩ් ගණන',
                required: true,
                numeric: true,
              ),
              _ApplicationFormField(
                'access',
                'Access road details',
                'ස්ථානයට ප්‍රවේශ විය හැකි මාර්ග විස්තරය',
                required: true,
                multiline: true,
              ),
            ],
          ),
        ];
      case 'businessTax':
        return const [
          _ApplicationFormSection(
            titleEn: 'Business Information (01 - 03)',
            titleSi: 'ව්‍යාපාරයේ මූලික තොරතුරු (01 - 03)',
            fields: [
              _ApplicationFormField(
                'businessType',
                'Nature of business',
                'වෙළඳ ව්‍යාපාරයේ ස්වභාවය',
                required: true,
              ),
              _ApplicationFormField(
                'businessName',
                'Trade name of business premises',
                'ව්‍යාපාරික ස්ථානයේ වෙළඳ නාමය',
                required: true,
              ),
              _ApplicationFormField(
                'owner',
                'Business owner name',
                'ව්‍යාපාරිකයාගේ නම (අයිතිකරු)',
                required: true,
              ),
            ],
          ),
          _ApplicationFormSection(
            titleEn: 'Address and Contact Information (04 - 07)',
            titleSi: 'ලිපිනය හා සම්බන්ධතා තොරතුරු (04 - 07)',
            fields: [
              _ApplicationFormField(
                'businessAddress',
                'Business address',
                'ව්‍යාපාරික ස්ථානයේ ලිපිනය',
                required: true,
              ),
              _ApplicationFormField(
                'phone',
                'Business telephone number',
                'ව්‍යාපාරික ස්ථානයේ දුරකථන අංකය',
                required: true,
              ),
              _ApplicationFormField(
                'nic',
                'Owner National Identity Card number',
                'ව්‍යාපාරිකයාගේ ජාතික හැඳුනුම්පත් අංකය',
                required: true,
              ),
              _ApplicationFormField(
                'ownerAddress',
                'Owner personal address',
                'ව්‍යාපාරිකයාගේ පෞද්ගලික ලිපිනය',
                required: true,
              ),
            ],
          ),
          _ApplicationFormSection(
            titleEn: 'Building and Assessment Information (08 - 10)',
            titleSi: 'ගොඩනැගිලි හා වරිපනම් තොරතුරු (08 - 10)',
            fields: [
              _ApplicationFormField(
                'buildingOwner',
                'Building owner name and address',
                'ගොඩනැගිල්ලේ අයිතිකරුගේ නම හා ලිපිනය',
                required: true,
              ),
              _ApplicationFormField(
                'assessment',
                'Assessment number and road',
                'වෙළඳ ස්ථානයේ වරිපනම් අංකය හා පාර',
                required: true,
              ),
              _ApplicationFormField(
                'income',
                'Previous year annual income (LKR)',
                'පසුගිය වසරේ ව්‍යාපාරයේ වාර්ෂික ආදායම (රු.)',
                required: true,
                numeric: true,
              ),
            ],
          ),
        ];
      default:
        return const [
          _ApplicationFormSection(
            titleEn: 'Applicant Information (01 - 02)',
            titleSi: 'අයදුම්කරුගේ තොරතුරු (01 - 02)',
            fields: [
              _ApplicationFormField(
                'name',
                'Applicant name',
                'අයදුම්කරුගේ නම',
                required: true,
              ),
              _ApplicationFormField(
                'address',
                'Address',
                'ලිපිනය',
                required: true,
              ),
            ],
          ),
          _ApplicationFormSection(
            titleEn: 'Property Information (03 - 04)',
            titleSi: 'ඉඩම පිළිබඳ තොරතුරු (03 - 04)',
            fields: [
              _ApplicationFormField(
                'property',
                'Name of property',
                'සහතික අවශ්‍ය ඉඩමේ නම',
                required: true,
              ),
              _ApplicationFormField(
                'village',
                'Village where property is located',
                'ඉඩම පිහිටි ගම',
                required: true,
              ),
              _ApplicationFormField(
                'assessment',
                'Assessment number',
                'වරිපනම් අංකය',
                required: true,
              ),
              _ApplicationFormField('road', 'Road', 'පාර', required: true),
              _ApplicationFormField(
                'survey',
                'Survey plan number',
                'මානක සැලසුම් අංකය',
                required: true,
              ),
              _ApplicationFormField(
                'lot',
                'Lot number',
                'කැබලි අංකය',
                required: true,
              ),
              _ApplicationFormField(
                'phone',
                'Telephone number',
                'දුරකථන අංකය',
                required: true,
              ),
            ],
          ),
          _ApplicationFormSection(
            titleEn: 'Certificate Details (05 - 06)',
            titleSi: 'සහතිකය අවශ්‍ය කාරණය සහ ඉදිරිපත් කරන ආයතනය (05 - 06)',
            fields: [
              _ApplicationFormField(
                'purpose',
                'Purpose and receiving institution',
                'සහතිකය අවශ්‍ය කාරණය සහ ඉදිරිපත් කරන ආයතනය',
                required: true,
                multiline: true,
              ),
              _ApplicationFormField(
                'certificate',
                'Certificate type',
                'අවශ්‍ය කරන සහතිකය',
                required: true,
                optionsEn: [
                  'Assessment tax paid / unpaid',
                  'Street line / building limit',
                  'Public road maintained by the council',
                ],
                optionsSi: [
                  'වරිපනම් ගෙවන / නොගෙවන බවට',
                  'වීථි රේඛා නොපැවරීම / ගොඩනැගිලි සීමාව',
                  'ප්‍රාදේශීය සභාව නඩත්තු කරන / නොකරන පොදු පාරක් බව',
                ],
              ),
            ],
          ),
        ];
    }
  }

  Future<void> _pickAttachment() async {
    final PlatformFile? file;
    try {
      file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['png', 'jpg', 'jpeg', 'pdf'],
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
    setState(() => _attachment = file);
  }

  void _fillSampleData() {
    for (final entry in _controllers.entries) {
      entry.value.text = switch (entry.key) {
        'phone' => '077 458 9632',
        'nic' => '198731402281',
        'length' || 'width' || 'area' || 'fee' || 'loads' || 'income' => '1',
        'letterDate' || 'date' => _today,
        _ => 'Sample citizen',
      };
    }
    for (final section in _sections) {
      for (final field in section.fields) {
        if (field.optionsEn.isNotEmpty) {
          _selections[field.id] = _isSinhala
              ? field.optionsSi.first
              : field.optionsEn.first;
        }
      }
    }
    setState(() => _agreed = true);
  }

  String get _today {
    final date = DateTime.now();
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (widget.application.formType == 'advertising' && !_maintenanceAgreed) {
      _showMessage(
        'Confirm the advertisement maintenance agreement.',
        'දැන්වීම් නඩත්තු කිරීමේ එකඟතාව තහවුරු කරන්න.',
      );
      return;
    }
    if (!_agreed) {
      _showMessage(
        'Confirm the declaration before submitting.',
        'ඉදිරිපත් කිරීමට පෙර ප්‍රකාශය තහවුරු කරන්න.',
      );
      return;
    }
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          _text('Application not submitted', 'අයදුම්පත ඉදිරිපත් කර නැත'),
        ),
        content: Text(
          _text(
            'Online application submission is not connected yet. Your information has not been sent.',
            'මාර්ගගත අයදුම්පත් සේවාව තවම සම්බන්ධ කර නැත. ඔබගේ තොරතුරු යවා නැත.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(_text('Close', 'වසන්න')),
          ),
        ],
      ),
    );
  }

  void _showMessage(String english, String sinhala) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(_text(english, sinhala))));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: _maroon,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  Expanded(
                    child: Text(
                      _isSinhala
                          ? 'හෝමාගම ප්‍රාදේශීය සභාව'
                          : 'Homagama Pradeshiya Sabha',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _fillSampleData,
                    child: Text(
                      _text('Sample Data', 'ආදර්ශ දත්ත'),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(18),
                  children: [
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 920),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _formTitle,
                              style: const TextStyle(
                                color: _textDark,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              widget.application.description,
                              style: const TextStyle(
                                color: _textGrey,
                                fontSize: 13,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 18),
                            for (
                              var index = 0;
                              index < _sections.length;
                              index++
                            ) ...[
                              _buildSection(_sections[index], index + 1),
                              const SizedBox(height: 12),
                            ],
                            if (widget.application.formType == 'advertising')
                              _buildAttachment(),
                            if (widget.application.formType == 'advertising')
                              _buildMaintenanceAgreement(),
                            if (widget.application.formType == 'road')
                              _buildConditions(
                                _isSinhala
                                    ? [
                                        'මාර්ග කැණීම් කටයුතු මාසයක් ඇතුළත අවසන් කළ යුතුය.',
                                        'මාර්ග කැණීමට ඇස්ෆෝල්ට් කපන යන්ත්‍රය භාවිතා කළ යුතුය.',
                                        'කොන්ක්‍රීට් හා කොන්ක්‍රීට් ගල් අතුරන මාර්ගයන් නැවත පිළිසකර කිරීම ඉල්ලුම්කරු විසින් සිදු කළ යුතුය.',
                                        'කාපට් හා තාර මාර්ග සඳහා ගෙවනු ලබන මුදල් ආපසු ගෙවීම් කරනු නොලැබේ.',
                                      ]
                                    : [
                                        'Road excavation must be completed within one month.',
                                        'Use an asphalt cutting machine.',
                                        'The applicant must restore concrete and interlocking-paved roads.',
                                        'Fees paid for carpet and tar roads are non-refundable.',
                                      ],
                              ),
                            if (widget.application.formType == 'certificates')
                              _buildConditions(
                                _isSinhala
                                    ? [
                                        'අදාළ ගාස්තුව රු: 800/= කි.',
                                        'ඉල්ලුම්කරුගේ/ අයිතිකරුගේ ජාතික හැඳුනුම්පතෙහි පිටපතක්',
                                        'අදාළ වර්ෂයට වරිපනම් බදු ගෙවූ ලදුපතෙහි පිටපතක්',
                                        'අනුමත සැලසුමෙහි (ඉඩමේ) පිටපතක්',
                                      ]
                                    : [
                                        'Certificate fee: LKR 800.',
                                        'Attach a copy of the applicant or owner NIC.',
                                        'Attach the assessment tax receipt for the relevant year.',
                                        'Attach a copy of the approved survey plan.',
                                      ],
                              ),
                            Material(
                              color: Colors.transparent,
                              child: CheckboxListTile(
                                value: _agreed,
                                contentPadding: EdgeInsets.zero,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                activeColor: _maroon,
                                onChanged: (value) =>
                                    setState(() => _agreed = value ?? false),
                                title: Text(
                                  _text(
                                    'I declare that the information provided is true and agree to the conditions of this application.',
                                    'ඉහත සඳහන් සියලු තොරතුරු සත්‍ය හා නිවැරදි බවත් අදාළ කොන්දේසිවලට එකඟ වන බවත් ප්‍රකාශ කරමි.',
                                  ),
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                OutlinedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text(_text('Cancel', 'අවලංගු කරන්න')),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: FilledButton(
                                    onPressed: _submit,
                                    style: FilledButton.styleFrom(
                                      backgroundColor: _maroon,
                                    ),
                                    child: Text(
                                      _text(
                                        'Submit Application',
                                        'අයදුම්පත ඉදිරිපත් කරන්න',
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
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

  Widget _buildSection(_ApplicationFormSection section, int number) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _borderGrey),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 13,
                backgroundColor: const Color(0xFFF5E7EC),
                child: Text(
                  number.toString().padLeft(2, '0'),
                  style: const TextStyle(
                    color: _maroon,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _isSinhala ? section.titleSi : section.titleEn,
                  style: const TextStyle(
                    color: _textDark,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final field in section.fields) ...[
            _buildField(field),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }

  Widget _buildField(_ApplicationFormField field) {
    final label = _isSinhala ? field.labelSi : field.labelEn;
    if (field.optionsEn.isNotEmpty) {
      final options = _isSinhala ? field.optionsSi : field.optionsEn;
      return DropdownButtonFormField<String>(
        value: _selections[field.id],
        decoration: InputDecoration(
          labelText: field.required ? '$label *' : label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
        items: [
          for (final option in options)
            DropdownMenuItem(value: option, child: Text(option)),
        ],
        validator: field.required
            ? (value) => value == null
                  ? _text('Select an option', 'විකල්පයක් තෝරන්න')
                  : null
            : null,
        onChanged: (value) => setState(() => _selections[field.id] = value),
      );
    }

    return TextFormField(
      controller: _controllers[field.id],
      keyboardType: field.numeric
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
      minLines: field.multiline ? 2 : 1,
      maxLines: field.multiline ? 4 : 1,
      decoration: InputDecoration(
        labelText: field.required ? '$label *' : label,
        hintText: _isSinhala ? field.hintSi : field.hintEn,
        border: const OutlineInputBorder(),
        isDense: true,
      ),
      validator: field.required
          ? (value) => value == null || value.trim().isEmpty
                ? _text('This field is required', 'මෙම තොරතුර අනිවාර්යයි')
                : null
          : null,
    );
  }

  Widget _buildAttachment() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: OutlinedButton.icon(
        onPressed: _pickAttachment,
        icon: const Icon(Icons.upload_file),
        label: Text(
          _attachment?.name ??
              _text(
                'Upload advertisement artwork (PNG, JPG, PDF; max 10 MB)',
                'දැන්වීමේ සැලැස්ම ඇතුළත් කරන්න (PNG, JPG, PDF; උපරිම 10 MB)',
              ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildMaintenanceAgreement() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _borderGrey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Material(
        color: Colors.transparent,
        child: CheckboxListTile(
          value: _maintenanceAgreed,
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          activeColor: _maroon,
          onChanged: (value) =>
              setState(() => _maintenanceAgreed = value ?? false),
          title: Text(
            _text(
              'I agree to promptly remove or repair the advertisement if it fades, detaches or becomes damaged.',
              'අදාළ දැන්වීම අවපැහැ ගැන්වීම, ගැලවී යාම හෝ හානියට පත්වීම සිදු වුවහොත් වහාම ඉවත් කිරීමට හෝ නිවැරදි කිරීමට එකඟ වෙමි.',
            ),
            style: const TextStyle(fontSize: 11),
          ),
        ),
      ),
    );
  }

  Widget _buildConditions(List<String> conditions) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        border: Border.all(color: const Color(0xFFFDE68A)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _text('Conditions', 'කොන්දේසි'),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          for (final condition in conditions)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text('• $condition', style: const TextStyle(fontSize: 11)),
            ),
        ],
      ),
    );
  }
}

class _ApplicationFormSection {
  final String titleEn;
  final String titleSi;
  final List<_ApplicationFormField> fields;

  const _ApplicationFormSection({
    required this.titleEn,
    required this.titleSi,
    required this.fields,
  });
}

class _ApplicationFormField {
  final String id;
  final String labelEn;
  final String labelSi;
  final String hintEn;
  final String hintSi;
  final bool required;
  final bool numeric;
  final bool multiline;
  final List<String> optionsEn;
  final List<String> optionsSi;

  const _ApplicationFormField(
    this.id,
    this.labelEn,
    this.labelSi, {
    this.hintEn = '',
    this.hintSi = '',
    this.required = false,
    this.numeric = false,
    this.multiline = false,
    this.optionsEn = const [],
    this.optionsSi = const [],
  });
}

class _ApplicationSummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String note;

  const _ApplicationSummaryCard({
    required this.title,
    required this.value,
    required this.note,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _borderGrey),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: _textGrey, fontSize: 11)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: _textDark,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(note, style: const TextStyle(color: _textGrey, fontSize: 9)),
        ],
      ),
    );
  }
}

class _ApplicationStatusBadge extends StatelessWidget {
  final String status;

  const _ApplicationStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'APPROVED' => const Color(0xFF16834A),
      'REJECTED' => const Color(0xFFB42318),
      'IN PROGRESS' => const Color(0xFF175CD3),
      _ => const Color(0xFFB54708),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  final _ApplicationItem application;
  final bool isSinhala;
  final VoidCallback onTap;

  const _ApplicationCard({
    required this.application,
    required this.isSinhala,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _borderGrey),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.025),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF1F4),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(application.icon, color: _maroon, size: 21),
                  ),
                  const Spacer(),
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5E7EC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        isSinhala
                            ? application.formType == 'businessTax'
                                  ? 'වාර්ෂික • නිල ෆෝරමය'
                                  : application.formType == 'certificates'
                                  ? 'නිල ෆෝරමය'
                                  : 'නව • නිල ෆෝරමය'
                            : application.formType == 'businessTax'
                            ? 'Annual • Official form'
                            : application.formType == 'certificates'
                            ? 'Official form'
                            : 'New • Official form',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _maroon,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                application.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _textDark,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: Text(
                  application.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _textGrey,
                    fontSize: 11,
                    height: 1.4,
                  ),
                ),
              ),
              const Divider(height: 12, color: Color(0xFFF3F4F6)),
              InkWell(
                onTap: onTap,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        isSinhala ? 'අයදුම්පත අරඹන්න' : 'Start application',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _maroon,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        application.code,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: const TextStyle(color: _textGrey, fontSize: 9),
                      ),
                    ),
                    const SizedBox(width: 5),
                    const Icon(Icons.arrow_forward, color: _maroon, size: 13),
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

class _PageTab extends StatelessWidget {
  final String label;
  final String? count;
  final bool selected;
  final VoidCallback onTap;

  const _PageTab({
    required this.label,
    required this.selected,
    required this.onTap,
    this.count,
  });

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? Colors.white : _textDark;
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: selected ? _maroon : Colors.white,
        foregroundColor: foreground,
        side: BorderSide(color: selected ? _maroon : _borderGrey),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontSize: 11)),
          if (count != null) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                color: selected ? Colors.white : const Color(0xFFF5E7EC),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                count!,
                style: TextStyle(
                  color: selected ? _maroon : _maroon,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String title;
  final String description;

  const _EmptyState({required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _borderGrey),
      ),
      child: Column(
        children: [
          const Icon(Icons.description_outlined, color: _textGrey, size: 36),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: _textDark,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(color: _textGrey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
