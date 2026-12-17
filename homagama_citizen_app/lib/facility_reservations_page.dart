import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color _facilityMaroon = Color(0xFF8C1538);
const Color _facilityText = Color(0xFF111827);
const Color _facilityGrey = Color(0xFF6B7280);
const Color _facilityBorder = Color(0xFFE1E4E8);

class FacilityReservationsPage extends StatefulWidget {
  final String languageCode;

  const FacilityReservationsPage({super.key, required this.languageCode});

  @override
  State<FacilityReservationsPage> createState() =>
      _FacilityReservationsPageState();
}

class _FacilityReservationsPageState extends State<FacilityReservationsPage> {
  static const _categories = [
    (en: 'Event Halls', si: 'උත්සව ශාලා'),
    (en: 'Sports Grounds', si: 'ක්‍රීඩාංගණ'),
    (en: 'Community Centers', si: 'ප්‍රජා මධ්‍යස්ථාන'),
    (en: 'Public Parks', si: 'පොදු උද්‍යාන'),
    (en: 'Crematoriums', si: 'ආදාහනාගාර'),
    (en: 'Funeral Parlours', si: 'අවමංගල්‍ය ශාලා'),
    (en: 'Gully Bowser', si: 'ගලි බවුසර'),
    (en: 'Vehicles & Machinery', si: 'වාහන සහ යන්ත්‍රෝපකරණ'),
  ];

  static const _assets = [
    _FacilityAsset(
      id: 'central-town-hall',
      nameEn: 'Central Town Hall',
      nameSi: 'මධ්‍යම නගර ශාලාව',
      categoryEn: 'Community Centers',
      categorySi: 'ප්‍රජා මධ්‍යස්ථාන',
      descriptionEn: 'Main auditorium suitable for public meetings, conferences and receptions with full AV support.',
      descriptionSi: 'ශ්‍රව්‍ය දෘශ්‍ය පහසුකම් සහිත මහජන රැස්වීම්, සම්මන්ත්‍රණ සහ උත්සව සඳහා සුදුසු ප්‍රධාන ශ්‍රවණාගාරය.',
      capacity: 500,
      price: '25,000',
      icon: Icons.apartment_outlined,
      imageAsset: 'assets/facilities/central_town_hall.png',
    ),
    _FacilityAsset(
      id: 'sports-ground',
      nameEn: 'Homagama Public Sports Ground',
      nameSi: 'හෝමාගම පොදු ක්‍රීඩාංගණය',
      categoryEn: 'Sports Grounds',
      categorySi: 'ක්‍රීඩාංගණ',
      descriptionEn: 'Standard cricket and athletic grounds with floodlights and pavilion.',
      descriptionSi:
          'ආලෝක පද්ධති සහ නැරඹුම් මණ්ඩපයක් සහිත ක්‍රිකට් හා මලල ක්‍රීඩාංගණය.',
      capacity: 2000,
      price: '15,000',
      icon: Icons.sports_cricket_outlined,
      imageAsset: 'assets/facilities/sports_ground.png',
    ),
    _FacilityAsset(
      id: 'crematorium',
      nameEn: 'Homagama Crematorium',
      nameSi: 'හෝමාගම ආදාහනාගාරය',
      categoryEn: 'Crematoriums',
      categorySi: 'ආදාහනාගාර',
      descriptionEn: 'Modern LP Gas crematorium with chapel and ceremony hall.',
      descriptionSi:
          'දේවස්ථානයක් සහ උත්සව ශාලාවක් සහිත නවීන LP ගෑස් ආදාහනාගාරය.',
      capacity: 150,
      price: '5,000',
      icon: Icons.local_fire_department_outlined,
      imageAsset: 'assets/facilities/crematorium.png',
    ),
    _FacilityAsset(
      id: 'water-bowser',
      nameEn: 'Municipal Water Bowser (6000L)',
      nameSi: 'නගර සභා ජල බවුසරය (6000L)',
      categoryEn: 'Vehicles & Machinery',
      categorySi: 'වාහන සහ යන්ත්‍රෝපකරණ',
      descriptionEn: 'Municipal potable water delivery service for community functions or domestic shortage.',
      descriptionSi: 'ප්‍රජා උත්සව හෝ ගෘහස්ථ ජල හිඟය සඳහා පානීය ජලය සැපයීමේ නගර සභා සේවාව.',
      capacity: 1,
      price: '4,500',
      icon: Icons.local_shipping_outlined,
      imageAsset: 'assets/facilities/water_bowser.png',
    ),
    _FacilityAsset(
      id: 'avamangala-hall',
      nameEn: 'Avamangala Uthsawa Shala',
      nameSi: 'අවමංගල උත්සව ශාලාව',
      categoryEn: 'Funeral Parlours',
      categorySi: 'අවමංගල්‍ය ශාලා',
      descriptionEn: 'Funeral hall facility with air-conditioned and non-air-conditioned booking options.',
      descriptionSi:
          'වායුසමීකරණය සහිත හෝ රහිතව වෙන්කරවා ගත හැකි අවමංගල්‍ය ශාලාව.',
      capacity: 200,
      price: '20,000',
      icon: Icons.home_work_outlined,
      imageAsset: 'assets/facilities/funeral_hall.png',
    ),
    _FacilityAsset(
      id: 'gully-bowser',
      nameEn: 'Gully Bowser Service (6000L)',
      nameSi: 'ගලි බවුසර සේවාව (6000L)',
      categoryEn: 'Gully Bowser',
      categorySi: 'ගලි බවුසර',
      descriptionEn: 'Scheduled septic-tank and wastewater pit cleaning with municipal vehicle and operator.',
      descriptionSi: 'නගර සභා රථයක් සහ රියදුරෙකු සමඟ ගලි ටැංකි සහ අපජල වළවල් පිරිසිදු කිරීමේ සේවාව.',
      capacity: 1,
      price: '6,000 / Load',
      icon: Icons.local_shipping_outlined,
      imageAsset: 'assets/facilities/gully_bowser.png',
    ),
  ];

  static const _timeSlots = [
    (en: '08:30 AM - 10:30 AM', si: 'පෙ.ව. 08:30 - පෙ.ව. 10:30'),
    (en: '10:30 AM - 12:30 PM', si: 'පෙ.ව. 10:30 - ප.ව. 12:30'),
    (en: '01:30 PM - 03:30 PM', si: 'ප.ව. 01:30 - ප.ව. 03:30'),
    (en: '03:30 PM - 05:30 PM', si: 'ප.ව. 03:30 - ප.ව. 05:30'),
  ];

  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _nicController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _gnController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _purposeController = TextEditingController();
  final TextEditingController _attendanceController = TextEditingController(
    text: '100',
  );
  final TextEditingController _specialRequestsController =
      TextEditingController();

  final Set<String> _selectedCategories = {};
  late final DateTime _today;
  late DateTime _calendarMonth;
  DateTime? _selectedDate;
  _FacilityAsset? _selectedFacility;
  PlatformFile? _supportingDocument;
  String _searchQuery = '';
  String _sortOrder = 'capacityHigh';
  bool _hasSelectedSortOrder = false;
  int? _selectedSlot;
  int _wizardStep = 1;
  bool _agreedToTerms = false;

  bool get _isSinhala => widget.languageCode == 'si';
  bool get _isTamil => widget.languageCode == 'ta';

  String _text(String english, String sinhala, [String? tamil]) {
    if (_isTamil) {
      if (tamil != null) return tamil;
      return switch (english) {
        'Facility Reservation Catalog' => 'வசதி முன்பதிவு பட்டியல்',
        'Search facilities...' => 'வசதிகளைத் தேடுங்கள்...',
        'Facility' => 'வசதி',
        'Category' => 'வகை',
        'Capacity' => 'திறன்',
        'Price' => 'கட்டணம்',
        'Book Now' => 'இப்போது முன்பதிவு செய்யவும்',
        'Next' => 'அடுத்து',
        'Back' => 'பின்செல்',
        'Submit' => 'சமர்ப்பிக்கவும்',
        'Cancel' => 'ரத்து செய்',
        'Time' => 'நேரம்',
        'Date' => 'தேதி',
        'Applicant name' => 'விண்ணப்பதாரர் பெயர்',
        _ => english,
      };
    }
    return _isSinhala ? sinhala : english;
  }

  @override
  void initState() {
    super.initState();
    _today = _dateOnly(DateTime.now());
    _calendarMonth = DateTime(_today.year, _today.month);
    _selectedDate = _firstAvailableDate();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _nameController.dispose();
    _nicController.dispose();
    _addressController.dispose();
    _gnController.dispose();
    _phoneController.dispose();
    _purposeController.dispose();
    _attendanceController.dispose();
    _specialRequestsController.dispose();
    super.dispose();
  }

  DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  DateTime? _firstAvailableDate() {
    for (var offset = 1; offset <= 180; offset++) {
      final date = _today.add(Duration(days: offset));
      if (_dateStatus(date) != 'full') return date;
    }
    return null;
  }

  String _dateStatus(DateTime date) {
    if (date.day % 11 == 0) return 'full';
    if (date.day % 4 == 0) return 'limited';
    return 'available';
  }

  bool _sameDate(DateTime? first, DateTime second) =>
      first != null &&
      first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;

  List<_FacilityAsset> get _filteredAssets {
    final normalizedQuery = _searchQuery.toLowerCase();
    final results = _assets.where((asset) {
      final matchesCategory =
          _selectedCategories.isEmpty ||
          _selectedCategories.contains(asset.categoryEn);
      final searchable =
          '${asset.nameEn} ${asset.nameSi} ${asset.categoryEn} ${asset.categorySi} '
                  '${asset.descriptionEn} ${asset.descriptionSi}'
              .toLowerCase();
      return matchesCategory &&
          (normalizedQuery.isEmpty || searchable.contains(normalizedQuery));
    }).toList();

    if (_hasSelectedSortOrder) {
      switch (_sortOrder) {
        case 'capacityLow':
          results.sort(
            (first, second) => first.capacity.compareTo(second.capacity),
          );
          break;
        case 'priceLow':
          results.sort(
            (first, second) =>
                _priceValue(first).compareTo(_priceValue(second)),
          );
          break;
        default:
          results.sort(
            (first, second) => second.capacity.compareTo(first.capacity),
          );
      }
    }
    return results;
  }

  int _priceValue(_FacilityAsset asset) =>
      int.tryParse(asset.price.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

  void _startReservation(_FacilityAsset facility) {
    final firstAvailableDate = _firstAvailableDate();
    if (firstAvailableDate == null) {
      _showMessage(
        'No dates are currently available.',
        'දැනට දිනයන් ලබාගත නොහැක.',
      );
      return;
    }
    setState(() {
      _selectedFacility = facility;
      _wizardStep = 1;
      _selectedDate = firstAvailableDate;
      _calendarMonth = DateTime(
        firstAvailableDate.year,
        firstAvailableDate.month,
      );
      _selectedSlot = null;
      _agreedToTerms = false;
      _supportingDocument = null;
    });
  }

  void _cancelReservation() {
    setState(() {
      _selectedFacility = null;
      _wizardStep = 1;
      _selectedSlot = null;
    });
  }

  void _showMessage(String english, String sinhala) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(_text(english, sinhala))));
  }

  Future<void> _pickSupportingDocument() async {
    final PlatformFile? file;
    try {
      file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'],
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
    setState(() => _supportingDocument = file);
  }

  void _continueToInformationForm() {
    if (_selectedDate == null || _selectedSlot == null) {
      _showMessage(
        'Please select a date and time slot.',
        'කරුණාකර දිනයක් සහ වේලාවක් තෝරන්න.',
      );
      return;
    }
    setState(() => _wizardStep = 2);
  }

  void _confirmReservation() {
    if (_nameController.text.trim().isEmpty ||
        _nicController.text.trim().isEmpty ||
        _addressController.text.trim().isEmpty ||
        _gnController.text.trim().isEmpty ||
        _phoneController.text.trim().isEmpty ||
        _purposeController.text.trim().isEmpty) {
      _showMessage(
        'Complete all required applicant and event details.',
        'අයදුම්කරුගේ සහ උත්සවයේ සියලුම අනිවාර්ය තොරතුරු පුරවන්න.',
      );
      return;
    }
    if (_supportingDocument == null) {
      _showMessage(
        'Attach your NIC or supporting permission letter.',
        'ඔබගේ ජාතික හැඳුනුම්පත හෝ අදාළ අවසර ලිපිය අමුණන්න.',
      );
      return;
    }
    if (!_agreedToTerms) {
      _showMessage(
        'Confirm that you agree to the facility rules.',
        'පහසුකම් භාවිත කිරීමේ නීතිවලට එකඟ බව තහවුරු කරන්න.',
      );
      return;
    }

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          _text('Reservation request', 'පහසුකම් වෙන්කිරීමේ ඉල්ලීම'),
          style: const TextStyle(
            color: _facilityMaroon,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          _text(
            'Online facility reservations are not connected yet. Your details have not been submitted.',
            'මාර්ගගත පහසුකම් වෙන්කිරීමේ සේවාව තවම සම්බන්ධ කර නැත. ඔබගේ තොරතුරු ඉදිරිපත් කර නොමැත.',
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

  Widget _buildCatalog() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 820;
        if (!wide) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCatalogHeader(),
              const SizedBox(height: 16),
              _buildSearchField(),
              const SizedBox(height: 12),
              _buildMobileFilters(),
              const SizedBox(height: 16),
              _buildSortAndCount(),
              const SizedBox(height: 12),
              _buildAssetList(),
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: 188, child: _buildFilterPanel()),
            const SizedBox(width: 22),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCatalogHeader(),
                  const SizedBox(height: 16),
                  _buildAssetList(),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCatalogHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _text(
                  'Reserve Community Facilities',
                  'ප්‍රජා පහසුකම් වෙන්කරවා ගන්න',
                ),
                style: const TextStyle(
                  color: _facilityText,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                _text(
                  'Book venues for your next event, sports match, or community gathering.',
                  'ඔබගේ මීළඟ උත්සවය, ක්‍රීඩා තරගය හෝ ප්‍රජා රැස්වීම සඳහා ස්ථානයක් වෙන්කරවා ගන්න.',
                ),
                style: const TextStyle(
                  color: _facilityGrey,
                  fontSize: 9,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          _text('Sort by:', 'අනුපිළිවෙළ:'),
          style: const TextStyle(color: _facilityGrey, fontSize: 9),
        ),
        const SizedBox(width: 6),
        _buildSortDropdown(),
      ],
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: (value) => setState(() => _searchQuery = value.trim()),
      style: const TextStyle(fontSize: 10),
      decoration: InputDecoration(
        hintText: _text('Search facilities...', 'පහසුකම් සොයන්න...'),
        hintStyle: const TextStyle(fontSize: 9, color: _facilityGrey),
        prefixIcon: const Icon(Icons.search, color: _facilityGrey, size: 14),
        prefixIconConstraints: const BoxConstraints.tightFor(
          width: 30,
          height: 30,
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
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(9),
          borderSide: const BorderSide(color: _facilityBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(9),
          borderSide: const BorderSide(color: _facilityBorder),
        ),
      ),
    );
  }

  Widget _buildMobileFilters() {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(9),
        side: const BorderSide(color: _facilityBorder),
      ),
      child: ExpansionTile(
        title: Text(_text('Filter assets', 'පහසුකම් පෙරහන')),
        leading: const Icon(Icons.tune, color: _facilityMaroon),
        childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        children: [
          _buildCategoryOptions(),
          const SizedBox(height: 12),
          _buildClearAllFiltersButton(),
        ],
      ),
    );
  }

  Widget _buildFilterPanel() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _facilityBorder),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _text('FILTER ASSETS', 'පහසුකම් පෙරහන'),
            style: const TextStyle(
              color: _facilityText,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          _buildSearchField(),
          const SizedBox(height: 14),
          Text(
            _text('Category', 'වර්ගය'),
            style: const TextStyle(
              color: _facilityText,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          _buildCategoryOptions(),
          const SizedBox(height: 12),
          _buildClearAllFiltersButton(),
        ],
      ),
    );
  }

  Widget _buildClearAllFiltersButton() {
    return SizedBox(
      width: double.infinity,
      height: 26,
      child: FilledButton(
        key: const ValueKey('clear-facility-filters'),
        onPressed: _clearFilters,
        style: FilledButton.styleFrom(
          backgroundColor: _facilityMaroon,
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        child: Text(
          _text('Clear All Filters', 'සියලු පෙරහන් ඉවත් කරන්න'),
          style: const TextStyle(fontSize: 9),
        ),
      ),
    );
  }

  Widget _buildCategoryOptions() {
    return Column(
      children: [
        for (final category in _categories)
          SizedBox(
            height: 18,
            child: InkWell(
              onTap: () => _toggleCategory(
                category.en,
                !_selectedCategories.contains(category.en),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: Checkbox(
                      value: _selectedCategories.contains(category.en),
                      onChanged: (selected) =>
                          _toggleCategory(category.en, selected == true),
                      activeColor: _facilityMaroon,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      side: const BorderSide(color: Color(0xFF98A2B3)),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      _isTamil
                          ? switch (category.en) {
                              'Event Halls' => 'நிகழ்வு மண்டபங்கள்',
                              'Sports Grounds' => 'விளையாட்டு மைதானங்கள்',
                              'Community Centers' => 'சமூக மையங்கள்',
                              'Public Parks' => 'பொது பூங்காக்கள்',
                              'Crematoriums' => 'தகன மண்டபங்கள்',
                              'Funeral Parlours' => 'இறப்பு சடங்கு மண்டபங்கள்',
                              'Gully Bowser' => 'குளி பவுசர்',
                              'Vehicles & Machinery' =>
                                'வாகனங்களும் இயந்திரங்களும்',
                              _ => category.en,
                            }
                          : (_isSinhala ? category.si : category.en),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 9, color: _facilityText),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  void _toggleCategory(String category, bool selected) {
    setState(() {
      if (selected) {
        _selectedCategories.add(category);
      } else {
        _selectedCategories.remove(category);
      }
    });
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _selectedCategories.clear();
      _sortOrder = 'capacityHigh';
      _hasSelectedSortOrder = false;
    });
  }

  Widget _buildSortAndCount() {
    return Row(
      children: [
        Expanded(
          child: Text(
            _text(
              '${_filteredAssets.length} facilities',
              'පහසුකම් ${_filteredAssets.length}ක්',
            ),
            style: const TextStyle(
              color: _facilityGrey,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Text(
          _text('Sort by:', 'අනුපිළිවෙළ:'),
          style: const TextStyle(color: _facilityGrey, fontSize: 10),
        ),
        const SizedBox(width: 7),
        _buildSortDropdown(),
      ],
    );
  }

  Widget _buildSortDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD0D5DD)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: DropdownButton<String>(
        value: _sortOrder,
        underline: const SizedBox.shrink(),
        isDense: true,
        style: const TextStyle(color: _facilityText, fontSize: 9),
        items: [
          DropdownMenuItem(
            value: 'capacityHigh',
            child: Text(
              _text('Capacity (High to Low)', 'ධාරිතාව (වැඩි සිට අඩු)'),
            ),
          ),
          DropdownMenuItem(
            value: 'capacityLow',
            child: Text(
              _text('Capacity (Low to High)', 'ධාරිතාව (අඩු සිට වැඩි)'),
            ),
          ),
          DropdownMenuItem(
            value: 'priceLow',
            child: Text(_text('Price (Low to High)', 'මිල (අඩු සිට වැඩි)')),
          ),
        ],
        onChanged: (value) {
          if (value != null) {
            setState(() {
              _sortOrder = value;
              _hasSelectedSortOrder = true;
            });
          }
        },
      ),
    );
  }

  Widget _buildAssetList() {
    final assets = _filteredAssets;
    if (assets.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: _facilityBorder),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            const Icon(Icons.search_off, color: _facilityGrey, size: 26),
            const SizedBox(height: 7),
            Text(
              _text(
                'No facilities match your filters.',
                'ඔබගේ පෙරහන්වලට ගැළපෙන පහසුකම් නොමැත.',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(color: _facilityGrey, fontSize: 12),
            ),
            TextButton(
              onPressed: _clearFilters,
              child: Text(_text('Clear filters', 'පෙරහන් ඉවත් කරන්න')),
            ),
          ],
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 560
            ? 3
            : constraints.maxWidth >= 360
            ? 2
            : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 285,
          ),
          itemCount: assets.length + 1,
          itemBuilder: (context, index) {
            if (index == assets.length) return _suggestFacilityCard();
            return _assetCard(assets[index]);
          },
        );
      },
    );
  }

  Widget _assetCard(_FacilityAsset asset) {
    return Container(
      key: ValueKey('facility-card-${asset.id}'),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF667085)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            height: 126,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(asset.imageAsset, fit: BoxFit.cover),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      (_isTamil
                              ? asset.categoryTa
                              : (_isSinhala
                                    ? asset.categorySi
                                    : asset.categoryEn))
                          .toUpperCase(),
                      style: const TextStyle(
                        color: _facilityText,
                        fontSize: 7,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(11),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _isTamil
                        ? asset.nameTa
                        : (_isSinhala ? asset.nameSi : asset.nameEn),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _facilityText,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _isTamil
                        ? asset.descriptionTa
                        : (_isSinhala
                              ? asset.descriptionSi
                              : asset.descriptionEn),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _facilityGrey,
                      fontSize: 9,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.person, size: 9, color: _facilityText),
                      const SizedBox(width: 3),
                      Text(
                        _text(
                          '${asset.capacity} Persons',
                          asset.capacity == 1
                              ? 'පුද්ගලයෙකු'
                              : 'පුද්ගලයන් ${asset.capacity}',
                        ),
                        style: const TextStyle(
                          color: _facilityGrey,
                          fontSize: 8,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.payments_outlined,
                        size: 9,
                        color: _facilityGrey,
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Divider(height: 12, color: Color(0xFFE9EAEC)),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _text('STARTING AT', 'මිල ආරම්භය'),
                              style: const TextStyle(
                                color: _facilityGrey,
                                fontSize: 7,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              _text('Rs. ${asset.price}', 'රු. ${asset.price}'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFFB00020),
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 4),
                      FilledButton(
                        key: ValueKey('reserve-facility-${asset.id}'),
                        onPressed: () => _startReservation(asset),
                        style: FilledButton.styleFrom(
                          backgroundColor: _facilityMaroon,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          minimumSize: const Size(0, 25),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: Text(
                          _text('Reserve Now', 'දැන් වෙන්කරවා ගන්න'),
                          style: const TextStyle(fontSize: 8),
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
    );
  }

  Widget _suggestFacilityCard() {
    return InkWell(
      onTap: () => _showMessage(
        'Facility suggestions are not connected yet.',
        'පහසුකම් යෝජනා කිරීමේ සේවාව තවම සම්බන්ධ කර නැත.',
      ),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFFFCFCFD),
          border: Border.all(color: const Color(0xFFD8DDE5)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FB),
                border: Border.all(color: const Color(0xFF98A2B3)),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.add_circle_outline,
                color: _facilityGrey,
                size: 18,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _text('Suggest a Facility', 'පහසුකමක් යෝජනා කරන්න'),
              style: const TextStyle(
                color: _facilityText,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _text(
                "Can't find what you're looking for? Let us know about a community asset.",
                'ඔබට අවශ්‍ය පහසුකම සොයාගත නොහැකිද? අපට ඒ පිළිබඳ දැනුම් දෙන්න.',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: _facilityGrey,
                fontSize: 8,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _monthName(int month) {
    const english = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    const sinhala = [
      'ජනවාරි',
      'පෙබරවාරි',
      'මාර්තු',
      'අප්‍රේල්',
      'මැයි',
      'ජූනි',
      'ජූලි',
      'අගෝස්තු',
      'සැප්තැම්බර්',
      'ඔක්තෝබර්',
      'නොවැම්බර්',
      'දෙසැම්බර්',
    ];
    const tamil = [
      'ஜனவரி',
      'பிப்ரவரி',
      'மார்ச்',
      'ஏப்ரல்',
      'மே',
      'ஜூன்',
      'ஜூலை',
      'ஆகஸ்ட்',
      'செப்டம்பர்',
      'அக்டோபர்',
      'நவம்பர்',
      'டிசம்பர்',
    ];
    return (_isTamil ? tamil : (_isSinhala ? sinhala : english))[month - 1];
  }

  Widget _buildWizard() {
    final facility = _selectedFacility!;
    return Column(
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
                      'Step $_wizardStep of 2: ${_wizardStep == 1 ? 'Booking Schedule' : 'Information Form'}',
                      _wizardStep == 1
                          ? 'පියවර 1 / 2: වෙන්කිරීමේ කාලසටහන'
                          : 'පියවර 2 / 2: තොරතුරු පෝරමය',
                    ),
                    style: const TextStyle(
                      color: _facilityMaroon,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    _wizardStep == 1
                        ? _text('Select Date & Time', 'දිනය සහ වේලාව තෝරන්න')
                        : _text(
                            'Facility Reservation Request Form',
                            'පහසුකම් වෙන්කිරීමේ ඉල්ලුම් පත්‍රය',
                          ),
                    style: const TextStyle(
                      color: _facilityText,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: _wizardStep == 1
                  ? _cancelReservation
                  : () => setState(() => _wizardStep = 1),
              child: Text(
                _wizardStep == 1
                    ? _text('Cancel Reservation', 'වෙන්කිරීම අවලංගු කරන්න')
                    : _text('Back to Schedule', 'කාලසටහනට ආපසු'),
                style: const TextStyle(fontSize: 10),
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        _facilitySummary(facility),
        const SizedBox(height: 14),
        if (_wizardStep == 1) _buildScheduleStep() else _buildInformationStep(),
      ],
    );
  }

  Widget _facilitySummary(_FacilityAsset facility) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _facilityBorder),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: _facilityMaroon.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Icon(facility.icon, color: _facilityMaroon, size: 25),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _text(
                    facility.categoryEn,
                    facility.categorySi,
                    facility.categoryTa,
                  ),
                  style: const TextStyle(
                    color: _facilityMaroon,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _text(facility.nameEn, facility.nameSi, facility.nameTa),
                  style: const TextStyle(
                    color: _facilityText,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _text(
                    facility.descriptionEn,
                    facility.descriptionSi,
                    facility.descriptionTa,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _facilityGrey,
                    fontSize: 9,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 7),
          Text(
            _text('From Rs. ${facility.price}', 'රු. ${facility.price} සිට'),
            style: const TextStyle(
              color: _facilityMaroon,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleStep() {
    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final calendarAndSlots = constraints.maxWidth >= 720
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _calendar()),
                      const SizedBox(width: 14),
                      Expanded(child: _availableSlots()),
                    ],
                  )
                : Column(
                    children: [
                      _calendar(),
                      const SizedBox(height: 14),
                      _availableSlots(),
                    ],
                  );
            return _stepPanel(
              title: _text('Select a Date', 'දිනයක් තෝරන්න'),
              icon: Icons.calendar_month_outlined,
              child: calendarAndSlots,
            );
          },
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.icon(
            key: const ValueKey('facility-next-step'),
            onPressed: _selectedDate != null && _selectedSlot != null
                ? _continueToInformationForm
                : null,
            style: FilledButton.styleFrom(
              backgroundColor: _facilityMaroon,
              disabledBackgroundColor: const Color(0xFFD0D5DD),
            ),
            icon: const Icon(Icons.arrow_forward, size: 16),
            label: Text(_text('Next Step', 'ඊළඟ පියවර')),
          ),
        ),
      ],
    );
  }

  Widget _stepPanel({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _facilityBorder),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 17, color: _facilityMaroon),
              const SizedBox(width: 7),
              Text(
                title,
                style: const TextStyle(
                  color: _facilityText,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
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

  Widget _calendar() {
    final firstOfMonth = DateTime(_calendarMonth.year, _calendarMonth.month, 1);
    final firstVisibleDate = firstOfMonth.subtract(
      Duration(days: firstOfMonth.weekday % 7),
    );
    final maxMonth = DateTime(_today.year, _today.month + 6);
    final minMonth = DateTime(_today.year, _today.month);
    final dayNames = _isTamil
        ? const ['ஞா', 'தி', 'செ', 'பு', 'வி', 'வெ', 'சனி']
        : (_isSinhala
              ? const ['ඉ', 'ස', 'අ', 'බ', 'බ්‍ර', 'සි', 'සෙ']
              : const ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: _facilityBorder),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: _calendarMonth.isAfter(minMonth)
                    ? () => setState(() {
                        _calendarMonth = DateTime(
                          _calendarMonth.year,
                          _calendarMonth.month - 1,
                        );
                      })
                    : null,
                icon: const Icon(Icons.chevron_left, size: 18),
                visualDensity: VisualDensity.compact,
              ),
              Expanded(
                child: Text(
                  '${_monthName(_calendarMonth.month)} ${_calendarMonth.year}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: _facilityText,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: _calendarMonth.isBefore(maxMonth)
                    ? () => setState(() {
                        _calendarMonth = DateTime(
                          _calendarMonth.year,
                          _calendarMonth.month + 1,
                        );
                      })
                    : null,
                icon: const Icon(Icons.chevron_right, size: 18),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          Row(
            children: [
              for (final day in dayNames)
                Expanded(
                  child: Center(
                    child: Text(
                      day,
                      style: const TextStyle(color: _facilityGrey, fontSize: 8),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          for (var week = 0; week < 6; week++)
            Row(
              children: [
                for (var weekday = 0; weekday < 7; weekday++)
                  Expanded(
                    child: _calendarDay(
                      firstVisibleDate.add(Duration(days: week * 7 + weekday)),
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 9),
          Wrap(
            spacing: 10,
            runSpacing: 6,
            children: [
              _legend(_text('Available', 'ලබාගත හැක'), const Color(0xFF169B62)),
              _legend(_text('Limited Slots', 'සීමිත වේලාවන්'), Colors.orange),
              _legend(
                _text('Fully Booked', 'සම්පූර්ණයෙන් වෙන් කර ඇත'),
                Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _calendarDay(DateTime date) {
    final inMonth = date.month == _calendarMonth.month;
    final isFuture =
        !_dateOnly(date).isBefore(_today) &&
        !_dateOnly(date).isAfter(_today.add(const Duration(days: 180)));
    final status = inMonth && isFuture ? _dateStatus(date) : 'unavailable';
    final selectable = status != 'full' && status != 'unavailable';
    final selected = _sameDate(_selectedDate, date);

    return SizedBox(
      height: 34,
      child: Center(
        child: InkWell(
          key: inMonth ? ValueKey('facility-date-${date.day}') : null,
          onTap: selectable
              ? () => setState(() {
                  _selectedDate = date;
                  _selectedSlot = null;
                })
              : null,
          customBorder: const CircleBorder(),
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? _facilityMaroon : Colors.transparent,
              border: !selected && status == 'limited'
                  ? Border.all(color: Colors.orange, width: 1)
                  : null,
            ),
            child: Center(
              child: Text(
                '${date.day}',
                style: TextStyle(
                  color: selected
                      ? Colors.white
                      : selectable
                      ? _facilityText
                      : const Color(0xFFC7CBD1),
                  fontSize: 10,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _legend(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: _facilityGrey, fontSize: 8)),
      ],
    );
  }

  Widget _availableSlots() {
    final date = _selectedDate;
    if (date == null) {
      return Text(_text('Choose a date first.', 'පළමුව දිනයක් තෝරන්න.'));
    }
    final status = _dateStatus(date);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _text(
            'Available Time Slots for ${_weekdayName(date.weekday)}, ${_monthName(date.month)} ${date.day}',
            '${_weekdayName(date.weekday)} ${date.day} ${_monthName(date.month)} සඳහා වේලාවන්',
          ),
          style: const TextStyle(
            color: _facilityText,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 7),
        Row(
          children: [
            Expanded(
              child: Text(
                _text('Status', 'තත්ත්වය'),
                style: const TextStyle(fontSize: 9),
              ),
            ),
            Text(
              status == 'limited'
                  ? _text('Limited Slots', 'සීමිත වේලාවන්')
                  : _text('Available', 'ලබාගත හැක'),
              style: TextStyle(
                color: status == 'limited'
                    ? Colors.orange.shade800
                    : const Color(0xFF16834A),
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (var index = 0; index < _timeSlots.length; index++)
          _timeSlot(index, date, status),
      ],
    );
  }

  String _weekdayName(int weekday) {
    const english = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const sinhala = [
      'සඳුදා',
      'අඟහරුවාදා',
      'බදාදා',
      'බ්‍රහස්පතින්දා',
      'සිකුරාදා',
      'සෙනසුරාදා',
      'ඉරිදා',
    ];
    return (_isSinhala ? sinhala : english)[weekday - 1];
  }

  Widget _timeSlot(int index, DateTime date, String dateStatus) {
    final booked = dateStatus == 'limited' && (date.day + index) % 3 == 0;
    final selected = _selectedSlot == index;
    final label = _isTamil
        ? switch (index) {
            0 => 'மு.ப. 08:30 - மு.ப. 10:30',
            1 => 'மு.ப. 10:30 - பி.ப. 12:30',
            2 => 'பி.ப. 01:30 - பி.ப. 03:30',
            _ => 'பி.ப. 03:30 - பி.ப. 05:30',
          }
        : (_isSinhala ? _timeSlots[index].si : _timeSlots[index].en);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: OutlinedButton(
        key: ValueKey('facility-time-slot-$index'),
        onPressed: booked ? null : () => setState(() => _selectedSlot = index),
        style: OutlinedButton.styleFrom(
          alignment: Alignment.centerLeft,
          minimumSize: const Size.fromHeight(38),
          padding: const EdgeInsets.symmetric(horizontal: 9),
          foregroundColor: selected ? Colors.white : _facilityText,
          backgroundColor: selected ? _facilityMaroon : Colors.white,
          side: BorderSide(
            color: selected
                ? _facilityMaroon
                : booked
                ? const Color(0xFFD0D5DD)
                : const Color(0xFF667085),
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: booked
                      ? _facilityGrey
                      : selected
                      ? Colors.white
                      : _facilityText,
                  fontSize: 10,
                ),
              ),
            ),
            if (booked)
              Text(
                _text('Booked', 'වෙන් කර ඇත'),
                style: const TextStyle(fontSize: 8, color: _facilityGrey),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInformationStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _facilityMaroon.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Wrap(
            spacing: 14,
            runSpacing: 6,
            children: [
              Text(
                '${_text('Facility', 'පහසුකම')}: ${_text(_selectedFacility!.nameEn, _selectedFacility!.nameSi)}',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${_text('Date', 'දිනය')}: ${_selectedDate!.day} ${_monthName(_selectedDate!.month)}',
                style: const TextStyle(fontSize: 10),
              ),
              Text(
                '${_text('Time', 'වේලාව', 'நேரம்')}: ${_isTamil ? switch (_selectedSlot!) {
                        0 => 'மு.ப. 08:30 - மு.ப. 10:30',
                        1 => 'மு.ப. 10:30 - பி.ப. 12:30',
                        2 => 'பி.ப. 01:30 - பி.ப. 03:30',
                        _ => 'பி.ப. 03:30 - பி.ப. 05:30',
                      } : (_isSinhala ? _timeSlots[_selectedSlot!].si : _timeSlots[_selectedSlot!].en)}',
                style: const TextStyle(fontSize: 10),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _stepPanel(
          title: _text(
            'Part A: Applicant Information',
            'කොටස A: අයදුම්කරුගේ තොරතුරු',
          ),
          icon: Icons.person_outline,
          child: Column(
            children: [
              _formField(
                _nameController,
                _text("Applicant's Full Name", 'අයදුම්කරුගේ සම්පූර්ණ නම'),
              ),
              _formField(
                _nicController,
                _text('NIC Number', 'ජාතික හැඳුනුම්පත් අංකය'),
                hint: '198812345678 / 881234567V',
              ),
              _formField(
                _addressController,
                _text('Address of Applicant', 'අයදුම්කරුගේ ලිපිනය'),
              ),
              _formField(
                _gnController,
                _text('Grama Niladhari Division', 'ග්‍රාම නිලධාරී කොට්ඨාසය'),
                hint: 'Homagama North - 482',
              ),
              _formField(
                _phoneController,
                _text('Telephone / Contact Number', 'දුරකථන / සම්බන්ධතා අංකය'),
                hint: '+94 77 123 4567',
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _stepPanel(
          title: _text(
            'Part B: Event & Reservation Information',
            'කොටස B: උත්සවය සහ වෙන්කිරීම පිළිබඳ තොරතුරු',
          ),
          icon: Icons.event_note_outlined,
          child: Column(
            children: [
              _formField(
                _purposeController,
                _text(
                  'Purpose of Booking / Description of Event',
                  'වෙන්කිරීමේ අරමුණ / උත්සවයේ විස්තර',
                ),
                minLines: 3,
                maxLines: 4,
              ),
              _formField(
                _attendanceController,
                _text('Expected Attendance (Persons)', 'අපේක්ෂිත සහභාගීවන්නන්'),
                keyboardType: TextInputType.number,
              ),
              _formField(
                _specialRequestsController,
                _text(
                  'Special Equipment or Services Requested',
                  'අවශ්‍ය විශේෂ උපකරණ හෝ සේවා',
                ),
                required: false,
                hint: _text(
                  'Extra chairs, AV system, public address setup',
                  'අමතර පුටු, ශ්‍රව්‍ය දෘශ්‍ය හෝ ශබ්ද විකාශන පහසුකම්',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _stepPanel(
          title: _text(
            'Part C: Attachments & Sign-off',
            'කොටස C: ලේඛන සහ එකඟතාව',
          ),
          icon: Icons.attach_file,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _text(
                  'Attach National Identity Card (NIC) / Supporting Permission Letter *',
                  'ජාතික හැඳුනුම්පත / අදාළ අවසර ලිපිය අමුණන්න *',
                ),
                style: const TextStyle(
                  color: _facilityText,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _pickSupportingDocument,
                icon: const Icon(Icons.upload_file, size: 17),
                label: Text(
                  _supportingDocument == null
                      ? _text('Upload Document', 'ලේඛනය උඩුගත කරන්න')
                      : _supportingDocument!.name,
                  overflow: TextOverflow.ellipsis,
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _facilityMaroon,
                  side: const BorderSide(color: _facilityBorder),
                ),
              ),
              if (_supportingDocument != null)
                IconButton(
                  tooltip: _text('Remove document', 'ලේඛනය ඉවත් කරන්න'),
                  onPressed: () => setState(() => _supportingDocument = null),
                  icon: const Icon(Icons.close, size: 17),
                ),
              Material(
                color: Colors.transparent,
                child: CheckboxListTile(
                  value: _agreedToTerms,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: _facilityMaroon,
                  onChanged: (value) =>
                      setState(() => _agreedToTerms = value ?? false),
                  title: Text(
                    _text(
                      'I certify that the information provided is correct, and I agree to adhere to the rules and guidelines governing the reservation of facilities under the Pradeshiya Sabha.',
                      'ලබාදුන් තොරතුරු නිවැරදි බවත් ප්‍රාදේශීය සභාවේ පහසුකම් වෙන්කිරීමේ නීති හා මාර්ගෝපදේශ පිළිපදින බවත් සහතික කරමි.',
                    ),
                    style: const TextStyle(fontSize: 10, height: 1.4),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            OutlinedButton(
              onPressed: () => setState(() => _wizardStep = 1),
              child: Text(_text('Back to Schedule', 'කාලසටහනට ආපසු')),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton(
                key: const ValueKey('facility-confirm-reservation'),
                onPressed: _confirmReservation,
                style: FilledButton.styleFrom(
                  backgroundColor: _facilityMaroon,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                child: Text(
                  _text(
                    'Confirm & Reserve Facility',
                    'තහවුරු කර පහසුකම වෙන්කරන්න',
                  ),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _formField(
    TextEditingController controller,
    String label, {
    String? hint,
    bool required = true,
    int minLines = 1,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextField(
        controller: controller,
        minLines: minLines,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: required ? '$label *' : label,
          hintText: hint,
          labelStyle: const TextStyle(fontSize: 11),
          hintStyle: const TextStyle(fontSize: 10, color: _facilityGrey),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: const BorderSide(color: _facilityBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: const BorderSide(color: _facilityBorder),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _selectedFacility == null ? _buildCatalog() : _buildWizard();
  }
}

class _FacilityAsset {
  final String id;
  final String nameEn;
  final String nameSi;
  final String categoryEn;
  final String categorySi;
  final String descriptionEn;
  final String descriptionSi;
  final int capacity;
  final String price;
  final IconData icon;
  final String imageAsset;

  const _FacilityAsset({
    required this.id,
    required this.nameEn,
    required this.nameSi,
    required this.categoryEn,
    required this.categorySi,
    required this.descriptionEn,
    required this.descriptionSi,
    required this.capacity,
    required this.price,
    required this.icon,
    required this.imageAsset,
  });

  String get nameTa => switch (id) {
    'central-town-hall' => 'மத்திய நகர மண்டபம்',
    'sports-ground' => 'ஹோமகம பொது விளையாட்டு மைதானம்',
    'crematorium' => 'ஹோமகம தகன மண்டபம்',
    'water-bowser' => 'நகரசபை குடிநீர் பவுசர் (6000L)',
    'avamangala-hall' => 'அவமங்கல உத்சவ சாலா',
    'gully-bowser' => 'குளி பவுசர் சேவை (6000L)',
    _ => nameEn,
  };

  String get categoryTa => switch (categoryEn) {
    'Community Centers' => 'சமூக மையங்கள்',
    'Sports Grounds' => 'விளையாட்டு மைதானங்கள்',
    'Crematoriums' => 'தகன மண்டபங்கள்',
    'Vehicles & Machinery' => 'வாகனங்களும் இயந்திரங்களும்',
    'Funeral Parlours' => 'இறப்பு சடங்கு மண்டபங்கள்',
    'Gully Bowser' => 'குளி பவுசர்',
    _ => categoryEn,
  };

  String get descriptionTa => switch (id) {
    'central-town-hall' => 'ஒலி/ஒளி வசதிகளுடன் மக்களின் கூட்டங்கள், மாநாடுகள் மற்றும் விழாக்களுக்கான முக்கிய மண்டபம்.',
    'sports-ground' => 'விளக்கு மற்றும் பார்வையாளர் மண்டபத்துடன் கூடிய கிரிக்கெட் மற்றும் தடகள மைதானம்.',
    'crematorium' =>
      'அர்ச்சனை மண்டபம் மற்றும் விழா மண்டபத்துடன் நவீன LP எரிவாயு தகன மண்டபம்.',
    'water-bowser' => 'சமூக நிகழ்வுகள் அல்லது வீட்டு குடிநீர் தட்டுப்பாட்டுக்கு நகரசபை குடிநீர் வழங்கும் சேவை.',
    'avamangala-hall' => 'குளிர்சாதன மற்றும் குளிர்சாதன வசதி இல்லாத முன்பதிவு விருப்பங்களுடன் இறப்பு மண்டபம்.',
    'gully-bowser' => 'நகரசபை வாகனம் மற்றும் இயக்குனருடன் கழிவுநீர் குளங்கள் மற்றும் கழிவறை தொட்டி சுத்தம் செய்யும் சேவை.',
    _ => descriptionEn,
  };
}
