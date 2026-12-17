import 'dart:ui' show ImageFilter;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'main.dart' as portal;

const Color _lettersMaroon = Color(0xFF8C1538);
const Color _lettersBackground = Color(0xFFF8F7FA);
const Color _lettersText = Color(0xFF111827);
const Color _lettersGrey = Color(0xFF667085);
const Color _lettersBorder = Color(0xFF64748B);

typedef _LetterRecord = ({
  String id,
  String category,
  String title,
  String description,
  String dateTime,
  String department,
  String status,
  String note,
  IconData icon,
  Color iconColor,
  Color iconBackground,
});

class LettersPage extends StatefulWidget {
  final String languageCode;

  const LettersPage({super.key, this.languageCode = 'en'});

  @override
  State<LettersPage> createState() => _LettersPageState();
}

class _LettersPageState extends State<LettersPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _senderNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _recipientController = TextEditingController(
    text: 'Chairman / Municipal Secretary',
  );
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  String _selectedTab = 'overview';
  String _letterStatusFilter = 'All';
  String _letterCategoryFilter = 'All Categories';
  String _selectedDepartment = 'Building & Planning Division';
  String _selectedUrgency = 'Normal Priority (3 - 5 Working Days)';
  PlatformFile? _letterAttachment;

  bool get _isSinhala => widget.languageCode == 'si';
  bool get _isTamil => widget.languageCode == 'ta';

  String _text(String english, String sinhala, [String? tamil]) {
    if (_isTamil) {
      if (tamil != null) return tamil;
      const translations = <String, String>{
        'Letter Requests & Official Correspondence':
            'கடிதக் கோரிக்கைகள் மற்றும் அதிகாரப்பூர்வ தொடர்பு',
        'Citizen letter requests and tracking':
            'குடிமக்கள் கடிதக் கோரிக்கைகள் மற்றும் கண்காணிப்பு',
        'Quick Services': 'விரைவுச் சேவைகள்',
        'My Letter Requests': 'எனது கடிதக் கோரிக்கைகள்',
        'New Letter Request': 'புதிய கடிதக் கோரிக்கை',
        'View All': 'அனைத்தையும் காண்க',
        'Search': 'தேடல்',
        'All Categories': 'அனைத்து வகைகள்',
        'All Status': 'அனைத்து நிலைகள்',
        'Download': 'பதிவிறக்கு',
        'Close': 'மூடு',
        'Close Dossier': 'ஆவணத்தை மூடு',
        'Submit': 'சமர்ப்பிக்கவும்',
        'Cancel': 'ரத்து செய்',
        'Pending': 'நிலுவையில்',
        'Resolved': 'தீர்க்கப்பட்டது',
        'In Transit': 'பரிமாற்றத்தில்',
        'In Review': 'சீராய்வில்',
      };
      return translations[english] ?? english;
    }
    return _isSinhala ? sinhala : english;
  }

  String _letterText(String value) {
    if (!_isTamil) return value;
    return switch (value) {
      'Building and planning' => 'கட்டிட மற்றும் திட்டமிடல்',
      'Land and property' => 'நிலம் மற்றும் சொத்து',
      'Water and utilities' => 'குடிநீர் மற்றும் பொதுச் சேவைகள்',
      'Building Permit approval Letter' => 'கட்டிட அனுமதி ஒப்புதல் கடிதம்',
      'Land ownership confirmation' => 'நில உரிமை உறுதிப்பத்திரம்',
      'Property valuation notice' => 'சொத்து மதிப்பீட்டு அறிவிப்பு',
      'Water connection inquiry response' => 'குடிநீர் இணைப்பு விசாரணை பதில்',
      'IN REVIEW' => 'சீராய்வில்',
      'IN TRANSIT' => 'பரிமாற்றத்தில்',
      'RESOLVED' => 'தீர்க்கப்பட்டது',
      'RETURNED' => 'திருப்பிய அனுப்பப்பட்டது',
      _ => value,
    };
  }

  static const _pendingLetters = [
    (
      title: 'Building Permit approval Letter',
      date: '2026-06-01',
      reference: '#LTR-2267',
      department: 'Building and planning',
      status: 'IN REVIEW',
    ),
    (
      title: 'Land ownership confirmation',
      date: '2026-05-15',
      reference: '#LTR-2249',
      department: 'Land and property',
      status: 'IN TRANSIT',
    ),
    (
      title: 'Property valuation notice',
      date: '2026-04-16',
      reference: '#LTR-2229',
      department: 'Land and property',
      status: 'IN REVIEW',
    ),
  ];

  static const List<_LetterRecord> _myLetters = [
    (
      id: 'LTR-2267',
      category: 'Building and planning',
      title: 'Building Permit approval Letter',
      description: 'Request for official approval on the building plan submitted for residential construction at Homagama.',
      dateTime: '2026-06-01 • 10:30 AM',
      department: 'Building and planning',
      status: 'IN REVIEW',
      note: 'Letter assigned and under active review in the department.',
      icon: Icons.apartment_outlined,
      iconColor: Color(0xFF175CD3),
      iconBackground: Color(0xFFEFF8FF),
    ),
    (
      id: 'LTR-2260',
      category: 'Water and utilities',
      title: 'Water connection inquiry response',
      description: 'Inquiry response regarding standard domestic water supply connection approval.',
      dateTime: '2026-05-23 • 11:00 AM',
      department: 'Water and utilities',
      status: 'RESOLVED',
      note: 'Official response approved and issued by the secretariat.',
      icon: Icons.water_drop_outlined,
      iconColor: Color(0xFF039855),
      iconBackground: Color(0xFFECFDF3),
    ),
    (
      id: 'LTR-2249',
      category: 'Land and property',
      title: 'Land ownership confirmation',
      description: 'Request for land ownership confirmation certificate for validation of inheritance registry.',
      dateTime: '2026-05-15 • 02:45 PM',
      department: 'Land and property',
      status: 'IN TRANSIT',
      note: 'Letter assigned and under active review in the department.',
      icon: Icons.home_work_outlined,
      iconColor: Color(0xFF175CD3),
      iconBackground: Color(0xFFEFF8FF),
    ),
    (
      id: 'LTR-2230',
      category: 'Tax and finance',
      title: 'Tax exemption request',
      description: 'Application requesting tax exemption due to low income family status.',
      dateTime: '2026-05-05 • 08:30 AM',
      department: 'Tax and finance',
      status: 'RETURNED',
      note: 'Returned: Please attach a valid income declaration statement certified by your Grama Niladhari.',
      icon: Icons.attach_money,
      iconColor: Color(0xFFD92D20),
      iconBackground: Color(0xFFFEF3F2),
    ),
    (
      id: 'LTR-2229',
      category: 'Land and property',
      title: 'Property valuation notice',
      description: 'Request for property assessment and updated official valuation statement.',
      dateTime: '2026-04-16 • 09:55 AM',
      department: 'Land and property',
      status: 'IN REVIEW',
      note: 'Letter assigned and under active review in the department.',
      icon: Icons.home_work_outlined,
      iconColor: Color(0xFF175CD3),
      iconBackground: Color(0xFFEFF8FF),
    ),
  ];

  List<_LetterRecord> get _filteredLetters {
    final query = _searchController.text.trim().toLowerCase();
    return _myLetters.where((letter) {
      final matchesStatus =
          _letterStatusFilter == 'All' ||
          letter.status == _letterStatusFilter.toUpperCase();
      final matchesCategory =
          _letterCategoryFilter == 'All Categories' ||
          letter.category == _letterCategoryFilter;
      final matchesQuery =
          query.isEmpty ||
          letter.id.toLowerCase().contains(query) ||
          letter.title.toLowerCase().contains(query) ||
          letter.department.toLowerCase().contains(query);
      return matchesStatus && matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _senderNameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _recipientController.dispose();
    _subjectController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _selectTab(String tab) {
    setState(() => _selectedTab = tab);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  Widget _buildTabs() {
    final tabs = [
      (key: 'overview', label: _text('PORTAL OVERVIEW', 'ද්වාර සාරාංශය')),
      (key: 'my', label: _text('MY LETTERS (5)', 'මගේ ලිපි (5)')),
      (key: 'submit', label: _text('SUBMIT LETTER', 'ලිපියක් ඉදිරිපත් කරන්න')),
    ];

    return Container(
      height: 50,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFF667085))),
      ),
      child: Row(
        children: [
          for (final tab in tabs)
            InkWell(
              key: ValueKey('letters-tab-${tab.key}'),
              onTap: () => _selectTab(tab.key),
              child: Container(
                height: 50,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: _selectedTab == tab.key
                          ? _lettersMaroon
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Text(
                  tab.label,
                  style: TextStyle(
                    color: _selectedTab == tab.key
                        ? _lettersMaroon
                        : _lettersGrey,
                    fontSize: 9,
                    fontWeight: _selectedTab == tab.key
                        ? FontWeight.bold
                        : FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(9),
      child: SizedBox(
        width: double.infinity,
        height: 182,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/pradeshiyasabha.png', fit: BoxFit.cover),
            Container(color: Colors.black.withValues(alpha: 0.55)),
            Positioned(
              left: 17,
              right: 17,
              bottom: 17,
              child: Text(
                _text(
                  'Citizen Letters & Correspondence Portal',
                  'පුරවැසි ලිපි සහ ලිපි හුවමාරු ද්වාරය',
                ),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  height: 1.25,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quickServiceCard({
    Key? key,
    required IconData icon,
    required String title,
    required String description,
    required String actionLabel,
    required VoidCallback onAction,
    Color iconColor = _lettersMaroon,
    Color iconBackgroundColor = const Color(0xFFFEF2F2),
    String? headerAction,
    VoidCallback? onHeaderAction,
  }) {
    return Container(
      key: key,
      height: 136,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _lettersBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: iconBackgroundColor,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Icon(icon, color: iconColor, size: 17),
              ),
              if (headerAction != null) ...[
                const Spacer(),
                InkWell(
                  key: const ValueKey('draft-letter-action'),
                  onTap: onHeaderAction,
                  borderRadius: BorderRadius.circular(4),
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Text(
                      headerAction,
                      style: const TextStyle(color: _lettersGrey, fontSize: 8),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _lettersText,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: _lettersGrey,
                fontSize: 9,
                height: 1.35,
              ),
            ),
          ),
          InkWell(
            onTap: onAction,
            child: Text(
              actionLabel,
              style: const TextStyle(
                color: Color(0xFFB00020),
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickServices() {
    final cards = [
      _quickServiceCard(
        key: const ValueKey('letters-quick-submit'),
        icon: Icons.edit_note,
        title: _text('Submit Formal Letter', 'නිල ලිපියක් ඉදිරිපත් කරන්න'),
        description: _text(
          'Direct official correspondence to municipal departments and secretariats.',
          'නගර සභා අංශ සහ ලේකම් කාර්යාල වෙත නිල ලිපි යොමු කරන්න.',
        ),
        actionLabel: _text('Get Started →', 'ආරම්භ කරන්න →'),
        headerAction: _text('Draft Letter', 'කෙටුම්පත'),
        onHeaderAction: () => _selectTab('submit'),
        onAction: () => _selectTab('submit'),
      ),
      _quickServiceCard(
        key: const ValueKey('letters-quick-inquiries'),
        icon: Icons.location_city_outlined,
        title: _text('Inquiries & Appeals', 'විමසීම් සහ අභියාචනා'),
        description: _text(
          'Submit property boundary requests, permits, and tax appeals.',
          'දේපළ මායිම් ඉල්ලීම්, බලපත්‍ර සහ බදු අභියාචනා ඉදිරිපත් කරන්න.',
        ),
        actionLabel: _text('Lodge Letter →', 'ලිපියක් යොමු කරන්න →'),
        iconColor: const Color(0xFF475467),
        iconBackgroundColor: const Color(0xFFF2F4F7),
        onAction: () => _selectTab('submit'),
      ),
      _quickServiceCard(
        key: const ValueKey('letters-quick-my-letters'),
        icon: Icons.assignment_turned_in_outlined,
        title: _text('My Submitted Letters', 'මා ඉදිරිපත් කළ ලිපි'),
        description: _text(
          'Track status and download signed departmental reply passes.',
          'තත්ත්වය නිරීක්ෂණය කර අංශවල පිළිතුරු බාගත කරන්න.',
        ),
        actionLabel: _text('View Letters →', 'ලිපි බලන්න →'),
        iconColor: const Color(0xFFF79009),
        iconBackgroundColor: const Color(0xFFFFFAEB),
        onAction: () => _selectTab('my'),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 700) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var index = 0; index < cards.length; index++) ...[
                Expanded(child: cards[index]),
                if (index != cards.length - 1) const SizedBox(width: 16),
              ],
            ],
          );
        }

        return Column(
          children: [
            for (var index = 0; index < cards.length; index++) ...[
              cards[index],
              if (index != cards.length - 1) const SizedBox(height: 12),
            ],
          ],
        );
      },
    );
  }

  Widget _letterCard({
    required String title,
    required String date,
    required String reference,
    required String department,
    required String status,
    required VoidCallback onTap,
  }) {
    final completed = status == 'COMPLETED';
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: _lettersBorder),
      ),
      child: InkWell(
        key: ValueKey('pending-letter-${reference.replaceAll('#', '')}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          constraints: const BoxConstraints(minHeight: 72),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: const Icon(
                  Icons.mail_outline,
                  color: Color(0xFF475467),
                  size: 16,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _lettersText,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '$date • $reference',
                      style: const TextStyle(color: _lettersGrey, fontSize: 8),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(
                          Icons.apartment_outlined,
                          size: 9,
                          color: _lettersGrey,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          department,
                          style: const TextStyle(
                            color: _lettersGrey,
                            fontSize: 8,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: completed
                      ? const Color(0xFFECFDF3)
                      : const Color(0xFFFFFAEB),
                  border: Border.all(
                    color: completed
                        ? const Color(0xFFABEFC6)
                        : const Color(0xFFFEDF89),
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: completed
                        ? const Color(0xFF027A48)
                        : const Color(0xFFB54708),
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPendingLetters() {
    final letters = _pendingLetters;
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 680 ? 2 : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: letters.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 72,
          ),
          itemBuilder: (context, index) {
            final letter = letters[index];
            return _letterCard(
              title: _letterText(letter.title),
              date: letter.date,
              reference: letter.reference,
              department: _letterText(letter.department),
              status: _letterText(letter.status),
              onTap: () {
                final selected = _myLetters.firstWhere(
                  (record) => '#${record.id}' == letter.reference,
                );
                _showLetterDetails(selected);
              },
            );
          },
        );
      },
    );
  }

  Widget _buildOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHero(),
        const SizedBox(height: 22),
        Text(
          _text('Quick Services', 'ක්ෂණික සේවා'),
          style: const TextStyle(
            color: _lettersText,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        _buildQuickServices(),
        const SizedBox(height: 24),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(11),
            border: Border.all(color: const Color(0xFFE9EAEC)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _text(
                        'Pending Review & Routing',
                        'සමාලෝචනය සහ යොමු කිරීම',
                      ),
                      style: const TextStyle(
                        color: _lettersText,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _selectTab('my'),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      _text('VIEW ALL', 'සියල්ල බලන්න'),
                      style: const TextStyle(
                        color: _lettersGrey,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildPendingLetters(),
            ],
          ),
        ),
      ],
    );
  }

  Color _statusColor(String status) => switch (status) {
    'RESOLVED' => const Color(0xFF027A48),
    'RETURNED' => const Color(0xFFB42318),
    'IN TRANSIT' => const Color(0xFF175CD3),
    _ => const Color(0xFFB54708),
  };

  Color _statusBackground(String status) => switch (status) {
    'RESOLVED' => const Color(0xFFECFDF3),
    'RETURNED' => const Color(0xFFFEF3F2),
    'IN TRANSIT' => const Color(0xFFEFF8FF),
    _ => const Color(0xFFFFFAEB),
  };

  Color _statusBorder(String status) => switch (status) {
    'RESOLVED' => const Color(0xFFABEFC6),
    'RETURNED' => const Color(0xFFFECDCA),
    'IN TRANSIT' => const Color(0xFFB2DDFF),
    _ => const Color(0xFFFEDF89),
  };

  void _showLetterDetails(_LetterRecord letter) {
    final size = MediaQuery.sizeOf(context);
    final dialogHeight = size.height - 40 < 618 ? size.height - 40 : 618.0;
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (context, animation, secondaryAnimation) => Stack(
        children: [
          Positioned.fill(
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                child: Container(color: const Color(0x99000000)),
              ),
            ),
          ),
          Center(
            child: Dialog(
              insetPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 20,
              ),
              backgroundColor: Colors.white,
              elevation: 18,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 478),
                child: SizedBox(
                  width: double.infinity,
                  height: dialogHeight,
                  child: Column(
                    children: [
                      _dossierHeader(letter),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _dossierStatus(letter),
                              const SizedBox(height: 16),
                              _dossierSubmissionDetails(letter),
                              const SizedBox(height: 18),
                              Text(
                                _text(
                                  'SECRETARIAT ROUTING & REVIEW LIFECYCLE',
                                  'ලේකම් කාර්යාලයේ යොමු කිරීම සහ සමාලෝචන අදියර',
                                ),
                                style: const TextStyle(
                                  color: Color(0xFF475467),
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.2,
                                ),
                              ),
                              const SizedBox(height: 10),
                              _dossierTimeline(letter),
                            ],
                          ),
                        ),
                      ),
                      _dossierFooter(context),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.97, end: 1).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  Widget _dossierHeader(_LetterRecord letter) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(17, 12, 12, 12),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_lettersMaroon, Color(0xFF5C0D27)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Text(
                  '#${letter.id}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                '•',
                style: TextStyle(color: Colors.white70, fontSize: 8),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  letter.category.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                key: const ValueKey('close-letter-dossier'),
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close, color: Colors.white, size: 15),
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 22,
                  height: 22,
                ),
              ),
            ],
          ),
          Text(
            _letterText(letter.title),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 3),
          Row(
            children: [
              const Icon(
                Icons.account_balance_outlined,
                color: Colors.white70,
                size: 9,
              ),
              const SizedBox(width: 4),
              Text(
                _text(
                  'Homagama Pradeshiya Sabha Secretariat',
                  'හෝමාගම ප්‍රාදේශීය සභා ලේකම් කාර්යාලය',
                ),
                style: const TextStyle(color: Colors.white70, fontSize: 7),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dossierStatus(_LetterRecord letter) {
    final resolved = letter.status == 'RESOLVED';
    final returned = letter.status == 'RETURNED';
    final title = resolved
        ? _text('Official Response Issued', 'නිල පිළිතුර නිකුත් කර ඇත')
        : returned
        ? _text('Additional Information Required', 'අමතර තොරතුරු අවශ්‍යයි')
        : letter.status == 'IN TRANSIT'
        ? _text('In Departmental Transit', 'අංශය වෙත යොමු කරමින් පවතී')
        : _text('Under Departmental Review', 'අංශයේ සමාලෝචනය යටතේ');
    final description = resolved
        ? _text(
            'The official response has been approved and issued by the secretariat.',
            'නිල පිළිතුර ලේකම් කාර්යාලය විසින් අනුමත කර නිකුත් කර ඇත.',
          )
        : returned
        ? letter.note
        : _text(
            'Assigned officer is currently reviewing your correspondence against municipal protocols.',
            'පවරන ලද නිලධාරියා ඔබගේ ලිපිය නගර සභා ක්‍රියාපටිපාටි අනුව සමාලෝචනය කරමින් සිටී.',
          );
    final color = _statusColor(letter.status);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _statusBackground(letter.status),
        border: Border.all(color: _statusBorder(letter.status)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            resolved
                ? Icons.check_circle_outline
                : returned
                ? Icons.warning_amber_rounded
                : Icons.work_outline,
            color: color,
            size: 12,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: TextStyle(color: color, fontSize: 7, height: 1.3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dossierSubmissionDetails(_LetterRecord letter) {
    final dateAndTime = letter.dateTime.split(' • ');
    final date = dateAndTime.first;
    final time = dateAndTime.length > 1 ? dateAndTime.last : '';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFCFD),
        border: Border.all(color: const Color(0xFFE4E7EC)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _dossierMetadata(
                  _text('Submission Date:', 'ඉදිරිපත් කළ දිනය:'),
                  date,
                ),
              ),
              Expanded(
                child: _dossierMetadata(
                  _text('Submission Time:', 'ඉදිරිපත් කළ වේලාව:'),
                  time,
                  valueColor: const Color(0xFFB42318),
                ),
              ),
              Expanded(
                child: _dossierMetadata(
                  _text('Service Domain:', 'සේවා අංශය:'),
                  letter.department,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _dossierMetadata(
            _text('Subject Header:', 'ලිපියේ මාතෘකාව:'),
            letter.title,
          ),
          const SizedBox(height: 7),
          Text(
            _text('Full Body Content:', 'ලිපියේ සම්පූර්ණ අන්තර්ගතය:'),
            style: const TextStyle(color: _lettersGrey, fontSize: 7),
          ),
          const SizedBox(height: 3),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: _lettersBorder),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              letter.description,
              style: const TextStyle(color: _lettersText, fontSize: 7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dossierMetadata(String label, String value, {Color? valueColor}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: _lettersGrey, fontSize: 7)),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: valueColor ?? _lettersText,
            fontSize: 7,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _dossierTimeline(_LetterRecord letter) {
    final activeStep = switch (letter.status) {
      'RESOLVED' => 3,
      'IN TRANSIT' => 1,
      _ => 2,
    };
    final steps = [
      (
        title: _text(
          '1. Letter Registered & Dispatched',
          '1. ලිපිය ලියාපදිංචි කර යොමු කරන ලදී',
        ),
        description: _text(
          'Formal correspondence received in central secretariat on ${letter.dateTime.split(' • ').first}.',
          'නිල ලිපිය ${letter.dateTime.split(' • ').first} දින ලේකම් කාර්යාලයට ලැබුණි.',
        ),
      ),
      (
        title: _text(
          '2. Secretarial Assignment & Division Routing',
          '2. ලේකම් කාර්යාලය මඟින් අංශයට යොමු කිරීම',
        ),
        description: _text(
          'Routed to ${letter.department} for review.',
          'සමාලෝචනය සඳහා ${letter.department} අංශයට යොමු කරන ලදී.',
        ),
      ),
      (
        title: _text(
          '3. Departmental Evaluation & Drafting',
          '3. අංශයේ ඇගයීම සහ කෙටුම්පත් කිරීම',
        ),
        description: _text(
          'Departmental reviewer is assessing the request against municipal bylaws.',
          'අංශයේ නිලධාරියා නගර සභා අතුරු ව්‍යවස්ථා අනුව ඉල්ලීම ඇගයීමට ලක් කරයි.',
        ),
      ),
      (
        title: _text(
          '4. Official Response Issued',
          '4. නිල පිළිතුර නිකුත් කිරීම',
        ),
        description: letter.status == 'RESOLVED'
            ? _text(
                'Official response approved and issued by the secretariat.',
                'ලේකම් කාර්යාලය විසින් නිල පිළිතුර අනුමත කර නිකුත් කර ඇත.',
              )
            : _text(
                'Pending final executive approval.',
                'අවසන් විධායක අනුමැතිය අපේක්ෂාවෙන් ඇත.',
              ),
      ),
    ];

    return Column(
      children: [
        for (var index = 0; index < steps.length; index++)
          _dossierTimelineStep(
            step: steps[index],
            index: index,
            activeStep: activeStep,
            isLast: index == steps.length - 1,
          ),
      ],
    );
  }

  Widget _dossierTimelineStep({
    required ({String title, String description}) step,
    required int index,
    required int activeStep,
    required bool isLast,
  }) {
    final completed = index < activeStep;
    final active = index == activeStep;
    final color = completed
        ? const Color(0xFF12B76A)
        : active
        ? const Color(0xFFF79009)
        : const Color(0xFFD0D5DD);
    return SizedBox(
      height: isLast ? 40 : 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 23,
            child: Column(
              children: [
                Container(
                  width: 18,
                  height: 18,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: color, width: 1.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    completed
                        ? Icons.check
                        : active
                        ? Icons.schedule
                        : Icons.circle,
                    color: color,
                    size: active ? 10 : 9,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      color: completed
                          ? const Color(0xFFD1FADF)
                          : const Color(0xFFE4E7EC),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: active ? const Color(0xFFB54708) : _lettersText,
                      fontSize: 7,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    step.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: _lettersGrey, fontSize: 7),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dossierFooter(BuildContext dialogContext) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
      decoration: const BoxDecoration(
        color: Color(0xFFFCFCFD),
        border: Border(top: BorderSide(color: Color(0xFFE4E7EC))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          OutlinedButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            style: OutlinedButton.styleFrom(
              foregroundColor: _lettersText,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              minimumSize: const Size(0, 26),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              side: const BorderSide(color: Color(0xFFD0D5DD)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: Text(
              _text('Close Dossier', 'ගොනුව වසන්න'),
              style: const TextStyle(fontSize: 8),
            ),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              _showMessage(
                'The official pass slip is not available yet.',
                'නිල අවසර පත්‍රය තවම ලබා ගත නොහැක.',
              );
            },
            icon: const Icon(Icons.download_outlined, size: 11),
            label: Text(
              _text('Download Official Pass Slip', 'නිල අවසර පත්‍රය බාගන්න'),
              style: const TextStyle(fontSize: 8),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: _lettersMaroon,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              minimumSize: const Size(0, 26),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLetterUnavailable() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _text(
            'The official letter document is not available yet.',
            'නිල ලිපි ලේඛනය තවම ලබා ගත නොහැක.',
          ),
        ),
      ),
    );
  }

  void _showOfficialLetter(_LetterRecord letter) {
    final size = MediaQuery.sizeOf(context);
    final dialogHeight = size.height - 40 < 650 ? size.height - 40 : 650.0;
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (context, animation, secondaryAnimation) => Stack(
        children: [
          Positioned.fill(
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                child: Container(color: const Color(0x99000000)),
              ),
            ),
          ),
          Center(
            child: Dialog(
              insetPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 20,
              ),
              backgroundColor: Colors.white,
              elevation: 18,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 650),
                child: SizedBox(
                  width: double.infinity,
                  height: dialogHeight,
                  child: Column(
                    children: [
                      _officialLetterHeader(letter),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(34, 24, 34, 16),
                          child: _officialLetterContent(letter),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.97, end: 1).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  Widget _officialLetterHeader(_LetterRecord letter) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 14, 14, 14),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_lettersMaroon, Color(0xFF5C0D27)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _text('Official Letter Format', 'නිල ලිපි ආකෘතිය'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _text(
                    'Homagama Pradeshiya Sabha Official Record Copy',
                    'හෝමාගම ප්‍රාදේශීය සභා නිල වාර්තා පිටපත',
                  ),
                  style: const TextStyle(color: Colors.white70, fontSize: 8),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              '#${letter.id}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _text(
                      'Printing is not available in this demo.',
                      'මෙම ආදර්ශයේ මුද්‍රණය ලබා ගත නොහැක.',
                    ),
                  ),
                ),
              );
            },
            icon: const Icon(Icons.print_outlined, size: 12),
            label: Text(
              _text('Print', 'මුද්‍රණය'),
              style: const TextStyle(fontSize: 8),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white70),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              minimumSize: const Size(0, 28),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
          const SizedBox(width: 6),
          IconButton(
            key: const ValueKey('close-official-letter'),
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close, color: Colors.white, size: 16),
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 28, height: 28),
          ),
        ],
      ),
    );
  }

  Widget _officialLetterContent(_LetterRecord letter) {
    final dateAndTime = letter.dateTime.split(' • ');
    final date = dateAndTime.first;
    final time = dateAndTime.length > 1 ? dateAndTime.last : '';
    final isResolved = letter.status == 'RESOLVED';
    final isInTransit = letter.status == 'IN TRANSIT';
    final isReturned = letter.status == 'RETURNED';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _officialLetterBrand(),
        const SizedBox(height: 18),
        Divider(height: 1, color: _lettersMaroon.withValues(alpha: 0.55)),
        const SizedBox(height: 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _officialLetterField(
                _text('My No:', 'මගේ අංකය:'),
                letter.id,
              ),
            ),
            Expanded(
              child: _officialLetterField(
                _text('Date:', 'දිනය:'),
                date,
                alignRight: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _officialLetterField(_text('Category:', 'වර්ගය:'), letter.category),
        const SizedBox(height: 18),
        _officialLetterField(
          _text('To:', 'වෙත:'),
          'The Applicant / Relevant Authority',
        ),
        _officialLetterField('', 'Homagama'),
        const SizedBox(height: 16),
        Text(
          _text('Subject: ', 'විෂයය: ') + _letterText(letter.title),
          style: const TextStyle(
            color: _lettersText,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.underline,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _text('Dear Sir/Madam,', 'මහත්වරු/මහත්මියනි,'),
          style: const TextStyle(color: _lettersText, fontSize: 9),
        ),
        const SizedBox(height: 10),
        Text(
          _text(
            'This is to acknowledge the receipt of your request regarding the above-mentioned subject on $date at $time.',
            'ඉහත සඳහන් විෂයයට අදාළ ඔබගේ ඉල්ලීම $date දින $time වේලාවට ලැබුණු බව මෙයින් දැනුම් දෙමි.',
          ),
          style: const TextStyle(color: _lettersText, fontSize: 9, height: 1.5),
        ),
        const SizedBox(height: 14),
        _officialLetterSection(
          _text('DESCRIPTION / REQUEST DETAILS:', 'විස්තර / ඉල්ලීම්:'),
          letter.description,
        ),
        const SizedBox(height: 12),
        _officialLetterSection(
          _text('CURRENT STATUS:', 'වර්තමාන තත්ත්වය:'),
          isResolved
              ? _text('Resolved', 'විසඳා ඇත')
              : isInTransit
              ? _text('In Transit', 'පරිවරණය වෙමින්')
              : isReturned
              ? _text('Returned', 'ආපසු යවන ලදී')
              : _text('In review', 'සමාලෝචනය වෙමින්'),
        ),
        const SizedBox(height: 12),
        _officialLetterSection(
          _text('ADDITIONAL NOTES:', 'අමතර සටහන්:'),
          isResolved
              ? _text(
                  'Approved. The certificate has been issued and is available for download.',
                  'අනුමත කර ඇත. සහතිකය නිකුත් කර බාගත කිරීමට ලබා දී ඇත.',
                )
              : isInTransit
              ? _text(
                  'Documents verified. Hard copy has been dispatched to applicant.',
                  'ලේඛන තහවුරු කර ඇත. දෘඩ පිටපත අයදුම්කරු වෙත යොමු කර ඇත.',
                )
              : isReturned
              ? _text(
                  'Please attach a valid income declaration statement certified by your Grama Niladhari.',
                  'ඔබගේ ග්‍රාම නිලධාරියා විසින් සහතික කරන ලද වලංගු ආදායම් ප්‍රකාශන පත්‍රයක් අමුණන්න.',
                )
              : letter.id == 'LTR-2229'
              ? _text(
                  'Awaiting valuation officer visit to local property area.',
                  'ස්ථानीय දේපල ප්‍රදේශයට තක්සේරු නිලධාරියා පැමිණීම අපේක්ෂාවෙන්.',
                )
              : _text(
                  'Awaiting site inspection from the planning department officer.',
                  'සැලසුම් අංශ නිලධාරියාගෙන් ස්ථාන පරීක්ෂාව අපේක්ෂාවෙන්.',
                ),
        ),
        const SizedBox(height: 14),
        Text(
          _text(
            'Please note that this is an electronically generated official correspondence record from the Homagama Pradeshiya Sabha Digital Citizen.',
            'මෙය හෝමාගම ප්‍රාදේශීය සභා ඩිජිටල් පුරවැසි ද්වාරයෙන් නිපදවන ලද ඉලෙක්ට්‍රොනික නිල ලිපි වාර්තාවක් බව කරුණාවෙන් සලකන්න.',
          ),
          style: const TextStyle(color: _lettersGrey, fontSize: 8, height: 1.4),
        ),
        const SizedBox(height: 14),
        Text(
          _text('Thank you.', 'ස්තුතියි.'),
          style: const TextStyle(color: _lettersText, fontSize: 9),
        ),
        const SizedBox(height: 26),
        Row(
          children: [
            Expanded(
              child: _officialLetterSignature(
                _text('Prepared By', 'සකස් කළේ'),
                _text('Citizen: Chaminda Perera', 'පුරවැසියා: චමින්ද පෙරේරා'),
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: _officialLetterSignature(
                _text('Authorized Officer', 'අනුමත නිලධාරියා'),
                _text('Homagama Pradeshiya Sabha', 'හෝමාගම ප්‍රාදේශීය සභාව'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _officialLetterBrand() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/logo.png',
              width: 54,
              height: 54,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'HOMAGAMA PRADESHIYA SABHA',
                  style: TextStyle(
                    color: _lettersMaroon,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Court Road, Homagama, Sri Lanka',
                  style: TextStyle(color: _lettersGrey, fontSize: 8),
                ),
                Text(
                  'Tel: +94 11 285 5230 | Email: homagamapradeshiya@gmail.com',
                  style: TextStyle(color: _lettersGrey, fontSize: 7),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _officialLetterField(
    String label,
    String value, {
    bool alignRight = false,
  }) {
    return Column(
      crossAxisAlignment: alignRight
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty)
          Text(
            label,
            style: const TextStyle(
              color: _lettersText,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
        Text(
          value,
          textAlign: alignRight ? TextAlign.right : TextAlign.left,
          style: const TextStyle(color: _lettersText, fontSize: 9),
        ),
      ],
    );
  }

  Widget _officialLetterSection(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: _lettersText,
            fontSize: 8,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(color: _lettersText, fontSize: 9, height: 1.4),
        ),
      ],
    );
  }

  Widget _officialLetterSignature(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(height: 1, color: const Color(0xFFD0D5DD)),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(
            color: _lettersText,
            fontSize: 8,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(value, style: const TextStyle(color: _lettersGrey, fontSize: 8)),
      ],
    );
  }

  Widget _buildLetterStatusFilter(String value, String label) {
    final selected = _letterStatusFilter == value;
    return InkWell(
      key: ValueKey(
        'letters-filter-${value.toLowerCase().replaceAll(' ', '-')}',
      ),
      onTap: () => setState(() => _letterStatusFilter = value),
      borderRadius: BorderRadius.circular(5),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? _lettersMaroon : Colors.white,
          border: Border.all(
            color: selected ? _lettersMaroon : const Color(0xFFE4E7EC),
          ),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : _lettersText,
            fontSize: 8,
            fontWeight: selected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _categoryFilter() {
    const categories = [
      'All Categories',
      'Building and planning',
      'Water and utilities',
      'Land and property',
      'Tax and finance',
    ];
    return DropdownButtonFormField<String>(
      key: const ValueKey('letters-category-filter'),
      initialValue: _letterCategoryFilter,
      isExpanded: true,
      iconSize: 14,
      style: const TextStyle(color: _lettersText, fontSize: 9),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
        isDense: true,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Color(0xFFE1E5EA)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: _lettersMaroon),
        ),
      ),
      items: categories
          .map(
            (category) => DropdownMenuItem(
              value: category,
              child: Text(category, overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
      onChanged: (value) {
        if (value == null) return;
        setState(() => _letterCategoryFilter = value);
      },
    );
  }

  Widget _buildMyLetterRecord(_LetterRecord letter) {
    final statusColor = _statusColor(letter.status);
    return Container(
      key: ValueKey('letter-record-${letter.id}'),
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD0D5DD)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: const BoxDecoration(
              color: Color(0xFFFCFCFD),
              border: Border(bottom: BorderSide(color: _lettersBorder)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF1F3),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    '#${letter.id}',
                    style: const TextStyle(
                      color: _lettersMaroon,
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 7),
                const Text(
                  '•',
                  style: TextStyle(color: _lettersGrey, fontSize: 8),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    letter.category,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: _lettersText, fontSize: 8),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: _statusBackground(letter.status),
                    border: Border.all(color: _statusBorder(letter.status)),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    _letterText(letter.status),
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 7,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 35,
                  height: 35,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: letter.iconBackground,
                    border: Border.all(
                      color: letter.iconColor.withValues(alpha: 0.2),
                    ),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Icon(letter.icon, color: letter.iconColor, size: 17),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        letter.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _lettersText,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        letter.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _lettersGrey,
                          fontSize: 8,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 10,
                        runSpacing: 3,
                        children: [
                          _letterMetadata(
                            Icons.calendar_month_outlined,
                            letter.dateTime,
                          ),
                          _letterMetadata(
                            Icons.apartment_outlined,
                            _letterText(letter.department),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Wrap(
                  spacing: 5,
                  children: [
                    _letterActionButton(
                      icon: Icons.visibility_outlined,
                      label: _text('Details', 'විස්තර'),
                      onPressed: () => _showLetterDetails(letter),
                    ),
                    _letterActionButton(
                      icon: Icons.description_outlined,
                      label: _text('Letter', 'ලිපිය'),
                      onPressed:
                          letter.id == 'LTR-2267' ||
                              letter.id == 'LTR-2260' ||
                              letter.id == 'LTR-2249' ||
                              letter.id == 'LTR-2230' ||
                              letter.id == 'LTR-2229'
                          ? () => _showOfficialLetter(letter)
                          : _showLetterUnavailable,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
            decoration: BoxDecoration(
              color: _statusBackground(letter.status),
              border: Border(
                top: BorderSide(color: _statusBorder(letter.status)),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  letter.status == 'RETURNED'
                      ? Icons.warning_amber_rounded
                      : letter.status == 'RESOLVED'
                      ? Icons.check
                      : Icons.work_outline,
                  color: statusColor,
                  size: 10,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    letter.note,
                    style: TextStyle(color: statusColor, fontSize: 8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _letterMetadata(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 10, color: _lettersGrey),
        const SizedBox(width: 3),
        Text(text, style: const TextStyle(color: _lettersGrey, fontSize: 8)),
      ],
    );
  }

  Widget _letterActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 10),
      label: Text(label, style: const TextStyle(fontSize: 8)),
      style: OutlinedButton.styleFrom(
        foregroundColor: _lettersText,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        minimumSize: const Size(0, 25),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        side: const BorderSide(color: Color(0xFFD0D5DD)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      ),
    );
  }

  Widget _buildMyLetters() {
    final filters = Wrap(
      spacing: 5,
      runSpacing: 5,
      children: [
        _buildLetterStatusFilter('All', _text('All', 'සියල්ල')),
        _buildLetterStatusFilter('IN REVIEW', _text('In Review', 'සමාලෝචනයේ')),
        _buildLetterStatusFilter('RESOLVED', _text('Resolved', 'විසඳා ඇත')),
        _buildLetterStatusFilter('RETURNED', _text('Returned', 'ආපසු යවා ඇත')),
      ],
    );
    final filteredLetters = _filteredLetters;

    return Container(
      key: const ValueKey('my-letters-panel'),
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFFE9EAEC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _text(
                        'My Submitted Correspondence & Requests',
                        'මා ඉදිරිපත් කළ ලිපි සහ ඉල්ලීම්',
                      ),
                      style: const TextStyle(
                        color: _lettersText,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _text(
                        'Monitor departmental progress, executive endorsements, and download official response letters.',
                        'අංශ ප්‍රගතිය නිරීක්ෂණය කර නිල පිළිතුරු ලිපි බාගත කරන්න.',
                      ),
                      style: const TextStyle(color: _lettersGrey, fontSize: 8),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              FilledButton.icon(
                key: const ValueKey('new-letter-button'),
                onPressed: () => _selectTab('submit'),
                icon: const Icon(Icons.add, size: 12),
                label: Text(
                  _text('New Letter', 'නව ලිපියක්'),
                  style: const TextStyle(fontSize: 8),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: _lettersMaroon,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  minimumSize: const Size(0, 28),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, color: Color(0xFF98A2B3)),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 640) {
                return Row(
                  children: [
                    Expanded(child: filters),
                    const SizedBox(width: 10),
                    SizedBox(width: 136, child: _categoryFilter()),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  filters,
                  const SizedBox(height: 8),
                  SizedBox(width: double.infinity, child: _categoryFilter()),
                ],
              );
            },
          ),
          const SizedBox(height: 9),
          SizedBox(
            height: 34,
            child: TextField(
              key: const ValueKey('letters-search-field'),
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              style: const TextStyle(fontSize: 9, color: _lettersText),
              decoration: InputDecoration(
                hintText: _text(
                  'Search letters by subject, department, or reference #...',
                  'මාතෘකාව, අංශය හෝ යොමු අංකය අනුව ලිපි සොයන්න...',
                ),
                hintStyle: const TextStyle(color: _lettersGrey, fontSize: 8),
                prefixIcon: const Icon(
                  Icons.search,
                  color: _lettersGrey,
                  size: 14,
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 32,
                  minHeight: 32,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 0,
                ),
                filled: true,
                fillColor: const Color(0xFFFCFCFD),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: const BorderSide(color: Color(0xFFE4E7EC)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: const BorderSide(color: _lettersMaroon),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          if (filteredLetters.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: Text(
                  _text('No letters match your filters.', 'ලිපි හමු නොවීය.'),
                  style: const TextStyle(color: _lettersGrey, fontSize: 10),
                ),
              ),
            )
          else
            for (final letter in filteredLetters) _buildMyLetterRecord(letter),
        ],
      ),
    );
  }

  void _showMessage(String english, String sinhala) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(_text(english, sinhala))));
  }

  Future<void> _pickLetterAttachment() async {
    final PlatformFile? file;
    try {
      file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['pdf', 'docx', 'png', 'jpg'],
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
    setState(() => _letterAttachment = file);
  }

  Widget _letterFormLabel(String label, {bool required = false}) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          color: Color(0xFF475467),
          fontSize: 8,
          fontWeight: FontWeight.w600,
        ),
        children: [
          TextSpan(text: label),
          if (required)
            const TextSpan(
              text: ' *',
              style: TextStyle(color: Color(0xFFD92D20)),
            ),
        ],
      ),
    );
  }

  Widget _letterInput({
    Key? key,
    required String label,
    required String hint,
    TextEditingController? controller,
    bool required = false,
    int minLines = 1,
    int maxLines = 1,
  }) {
    final multiline = maxLines > 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _letterFormLabel(label, required: required),
        const SizedBox(height: 4),
        SizedBox(
          height: multiline ? null : 28,
          child: TextField(
            key: key,
            controller: controller,
            minLines: minLines,
            maxLines: maxLines,
            style: const TextStyle(color: _lettersText, fontSize: 8),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: _lettersGrey, fontSize: 8),
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 8,
                vertical: multiline ? 8 : 4,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Color(0xFFE4E7EC)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: _lettersMaroon),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _letterDropdown({
    Key? key,
    required String label,
    required String value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
    bool required = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _letterFormLabel(label, required: required),
        const SizedBox(height: 4),
        SizedBox(
          height: 28,
          child: DropdownButtonFormField<String>(
            key: key,
            initialValue: value,
            isExpanded: true,
            iconSize: 14,
            style: const TextStyle(color: _lettersText, fontSize: 8),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 3,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Color(0xFFE4E7EC)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: _lettersMaroon),
              ),
            ),
            items: options
                .map(
                  (option) => DropdownMenuItem(
                    value: option,
                    child: Text(option, overflow: TextOverflow.ellipsis),
                  ),
                )
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _letterSection({
    Key? key,
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Container(
      key: key,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFCFD),
        border: Border.all(color: const Color(0xFFE4E7EC)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 12, color: const Color(0xFF475467)),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF475467),
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  void _insertLetterTool(String insertion) {
    final text = _bodyController.text;
    final selection = _bodyController.selection;
    final start = selection.start < 0 ? text.length : selection.start;
    final end = selection.end < 0 ? start : selection.end;
    final updatedText = text.replaceRange(start, end, insertion);
    _bodyController.value = TextEditingValue(
      text: updatedText,
      selection: TextSelection.collapsed(offset: start + insertion.length),
    );
  }

  Widget _letterAttachmentBox() {
    return CustomPaint(
      painter: _DashedRoundedBorderPainter(),
      child: InkWell(
        key: const ValueKey('letter-attachment-picker'),
        onTap: _pickLetterAttachment,
        borderRadius: BorderRadius.circular(7),
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
            child: _letterAttachment == null
                ? Column(
                    children: [
                      const Icon(
                        Icons.attach_file,
                        color: _lettersText,
                        size: 18,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _text(
                          'Click to upload or drag & drop files',
                          'ගොනු උඩුගත කිරීමට හෝ මෙතැනට ඇද දමන්න',
                        ),
                        style: const TextStyle(
                          color: _lettersText,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'PDF, DOCX, PNG, JPG (Max 10MB)',
                        style: TextStyle(color: _lettersGrey, fontSize: 7),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      const Icon(
                        Icons.attach_file,
                        color: _lettersMaroon,
                        size: 16,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          _letterAttachment!.name,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: _lettersText,
                            fontSize: 9,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: _text('Remove file', 'ගොනුව ඉවත් කරන්න'),
                        onPressed: () =>
                            setState(() => _letterAttachment = null),
                        icon: const Icon(Icons.close, size: 14),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildLetterContentSection() {
    return _letterSection(
      key: const ValueKey('letter-content-section'),
      icon: Icons.description_outlined,
      title: _text(
        'Letter Content & Documentation',
        'ලිපියේ අන්තර්ගතය සහ ලේඛන',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _letterInput(
            key: const ValueKey('letter-subject-field'),
            label: _text('Subject of the Letter', 'ලිපියේ මාතෘකාව'),
            hint: _text(
              'e.g. Request for Building Plan Approval & Site Inspection',
              'උදා: ගොඩනැගිලි සැලැස්ම අනුමත කිරීම සඳහා ඉල්ලීම',
            ),
            controller: _subjectController,
            required: true,
          ),
          const SizedBox(height: 10),
          _letterFormLabel(
            _text(
              'Letter Body & Detailed Explanation',
              'ලිපියේ අන්තර්ගතය සහ විස්තර',
            ),
            required: true,
          ),
          const SizedBox(height: 4),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFD0D5DD)),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Column(
              children: [
                TextField(
                  key: const ValueKey('letter-body-field'),
                  controller: _bodyController,
                  minLines: 7,
                  maxLines: 10,
                  style: const TextStyle(color: _lettersText, fontSize: 8),
                  decoration: InputDecoration(
                    hintText: _text(
                      'Dear Sir / Madam,\n\nI am writing to formally request / inquire regarding...',
                      'මහත්මයාණෙනි / මහත්මියනි,\n\nවිධිමත් ලෙස ඉල්ලීමක් කිරීමට / විමසීමට ලියමි...',
                    ),
                    hintStyle: const TextStyle(
                      color: _lettersGrey,
                      fontSize: 8,
                      height: 1.6,
                    ),
                    contentPadding: const EdgeInsets.all(8),
                    border: InputBorder.none,
                  ),
                ),
                const Divider(height: 1, color: Color(0xFFE4E7EC)),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  child: Row(
                    children: [
                      Text(
                        _text('Quick Tools:', 'ක්ෂණික මෙවලම්:'),
                        style: const TextStyle(
                          color: _lettersGrey,
                          fontSize: 7,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () => _insertLetterTool('\n• '),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          minimumSize: const Size(0, 20),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          '+ Bullet List',
                          style: TextStyle(color: _lettersGrey, fontSize: 7),
                        ),
                      ),
                      TextButton(
                        onPressed: () => _insertLetterTool('\nReference: '),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          minimumSize: const Size(0, 20),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          '+ Reference Ref',
                          style: TextStyle(color: _lettersGrey, fontSize: 7),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _letterFormLabel(
            _text(
              'Supporting Documents & Attachments (Optional)',
              'අමතර ලේඛන සහ ඇමුණුම් (විකල්ප)',
            ),
          ),
          const SizedBox(height: 5),
          _letterAttachmentBox(),
        ],
      ),
    );
  }

  void _submitLetterRequest() {
    if (_senderNameController.text.trim().isEmpty ||
        _mobileController.text.trim().isEmpty ||
        _subjectController.text.trim().isEmpty ||
        _bodyController.text.trim().isEmpty) {
      _showMessage(
        'Complete all required fields before submitting.',
        'ඉදිරිපත් කිරීමට පෙර අවශ්‍ය සියලු තොරතුරු සම්පූර්ණ කරන්න.',
      );
      return;
    }
    _showMessage(
      'Letter submission is not connected yet.',
      'ලිපි ඉදිරිපත් කිරීමේ සේවාව තවම සම්බන්ධ කර නැත.',
    );
  }

  Widget _buildSubmitLetter() {
    final citizenSection = _letterSection(
      key: const ValueKey('letter-citizen-section'),
      icon: Icons.person_outline,
      title: _text(
        'Sender / Citizen Identification',
        'යවන්නා / පුරවැසි හඳුනාගැනීම',
      ),
      child: Column(
        children: [
          _letterInput(
            key: const ValueKey('letter-sender-name-field'),
            label: _text('Full Name', 'සම්පූර්ණ නම'),
            hint: _text(
              'Enter your full legal name',
              'සම්පූර්ණ නම ඇතුළත් කරන්න',
            ),
            controller: _senderNameController,
            required: true,
          ),
          const SizedBox(height: 9),
          _letterInput(
            key: const ValueKey('letter-mobile-field'),
            label: _text('Contact Mobile Number', 'ජංගම දුරකථන අංකය'),
            hint: '07X XXX XXXX',
            controller: _mobileController,
            required: true,
          ),
          const SizedBox(height: 9),
          _letterInput(
            key: const ValueKey('letter-email-field'),
            label: _text(
              'Email Address (Optional)',
              'විද්‍යුත් තැපෑල (විකල්ප)',
            ),
            hint: 'citizen@example.com',
            controller: _emailController,
          ),
        ],
      ),
    );
    final routingSection = _letterSection(
      key: const ValueKey('letter-routing-section'),
      icon: Icons.account_balance_outlined,
      title: _text('Departmental Routing & Recipient', 'අංශය සහ ලිපි ලබන්නා'),
      child: Column(
        children: [
          _letterDropdown(
            key: const ValueKey('letter-department-dropdown'),
            label: _text('Department / Subject Category', 'අංශය / විෂය කාණ්ඩය'),
            value: _selectedDepartment,
            required: true,
            options: const [
              'Building & Planning Division',
              'Land & Property Division',
              'Water & Utilities Division',
              'Tax & Finance Division',
              'Administration & Secretariat',
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() => _selectedDepartment = value);
              }
            },
          ),
          const SizedBox(height: 9),
          _letterInput(
            key: const ValueKey('letter-recipient-field'),
            label: _text(
              'Addressed To (Official Designation)',
              'ලබන්නා (නිල තනතුර)',
            ),
            hint: '',
            controller: _recipientController,
            required: true,
          ),
          const SizedBox(height: 9),
          _letterDropdown(
            key: const ValueKey('letter-urgency-dropdown'),
            label: _text('Urgency Level', 'හදිසි මට්ටම'),
            value: _selectedUrgency,
            options: const [
              'Normal Priority (3 - 5 Working Days)',
              'Urgent (1 - 2 Working Days)',
              'Low Priority (5 - 10 Working Days)',
            ],
            onChanged: (value) {
              if (value != null) setState(() => _selectedUrgency = value);
            },
          ),
        ],
      ),
    );

    return Container(
      key: const ValueKey('submit-letter-panel'),
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFFE4E7EC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _text(
                        'Submit Official Correspondence & Letter Request',
                        'නිල ලිපියක් සහ ඉල්ලීමක් ඉදිරිපත් කරන්න',
                      ),
                      style: const TextStyle(
                        color: _lettersText,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _text(
                        'Submit formal letters and requests directly to the municipal secretariat and departmental officers.',
                        'නගර සභා ලේකම් කාර්යාලයට සහ අංශ නිලධාරීන්ට නිල ලිපි සහ ඉල්ලීම් යොමු කරන්න.',
                      ),
                      style: const TextStyle(color: _lettersGrey, fontSize: 8),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => _selectTab('overview'),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.only(left: 8),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  _text('← Back to Letter Requests', '← ලිපි ඉල්ලීම් වෙත'),
                  style: const TextStyle(
                    color: _lettersGrey,
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1, color: Color(0xFF98A2B3)),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 560) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: citizenSection),
                    const SizedBox(width: 16),
                    Expanded(child: routingSection),
                  ],
                );
              }
              return Column(
                children: [
                  citizenSection,
                  const SizedBox(height: 12),
                  routingSection,
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          _buildLetterContentSection(),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(height: 1, color: Color(0xFFE4E7EC)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OutlinedButton(
                onPressed: () => _selectTab('overview'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _lettersText,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  minimumSize: const Size(0, 28),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  side: const BorderSide(color: Color(0xFFD0D5DD)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: Text(
                  _text('Cancel', 'අවලංගු කරන්න'),
                  style: const TextStyle(fontSize: 8),
                ),
              ),
              FilledButton.icon(
                key: const ValueKey('submit-official-letter'),
                onPressed: _submitLetterRequest,
                icon: const Icon(Icons.mail_outline, size: 12),
                label: Text(
                  _text(
                    'Submit Official Letter Request',
                    'නිල ලිපි ඉල්ලීම ඉදිරිපත් කරන්න',
                  ),
                  style: const TextStyle(fontSize: 8),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: _lettersMaroon,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  minimumSize: const Size(0, 28),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _lettersBackground,
      body: SafeArea(
        child: Column(
          children: [
            portal.PortalHeader(languageCode: widget.languageCode),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: _buildTabs(),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: _selectedTab == 'submit' ? 638 : 820,
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          child: _selectedTab == 'overview'
                              ? _buildOverview()
                              : _selectedTab == 'my'
                              ? _buildMyLetters()
                              : _buildSubmitLetter(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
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
}

class _DashedRoundedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(7)),
      );
    final paint = Paint()
      ..color = const Color(0xFFD0D5DD)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = (distance + 4).clamp(0, metric.length).toDouble();
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += 8;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
