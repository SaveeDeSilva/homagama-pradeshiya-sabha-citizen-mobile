import 'package:flutter/material.dart';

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

  bool get _isSinhala => widget.languageCode == 'si';

  List<_ApplicationItem> get _catalog => _isSinhala
      ? const [
          _ApplicationItem(
            title: 'ප්‍රචාරක දැන්වීම් සහ ප්‍රදර්ශන පුවරු අවසර පත්‍රය',
            description: 'ප්‍රචාරක දැන්වීම් සහ නාම පුවරු ප්‍රදර්ශනය කිරීම සඳහා අවසර ලබා ගන්න.',
            code: 'BM/AD/01/3',
            icon: Icons.campaign_outlined,
          ),
          _ApplicationItem(
            title: 'වාහන සහ පදික වෙළඳාම සඳහා අවසර පත්‍රය',
            description:
                'වාහන වෙළඳාම සහ පදික වෙළඳාම සඳහා අවශ්‍ය බලපත්‍රය ලබා ගන්න.',
            code: 'VM-SWM-02',
            icon: Icons.delete_outline,
          ),
          _ApplicationItem(
            title: 'පොළ සහ සතිපොළ සඳහා වෙළඳ කුටි ඉල්ලීම',
            description:
                'පොළ සහ සතිපොළ තුළ වෙළඳ කුටියක් වෙන්කරවා ගැනීමට අයදුම් කරන්න.',
            code: 'BM/Market/03',
            icon: Icons.handyman_outlined,
          ),
          _ApplicationItem(
            title: 'වැලි ප්‍රවාහනය සඳහා බලපත්‍ර අයදුම්පත',
            description:
                'වැලි ප්‍රවාහනය සහ අදාළ සේවා සඳහා බලපත්‍රයක් ඉල්ලුම් කරන්න.',
            code: 'TR/04',
            icon: Icons.local_shipping_outlined,
          ),
          _ApplicationItem(
            title: 'කර්මාන්ත හා ව්‍යාපාර බදු අයදුම්පත - "ඒ" කොටස',
            description: 'ව්‍යාපාර සහ කර්මාන්ත බදු ලියාපදිංචිය සඳහා අවශ්‍ය තොරතුරු ලබා දෙන්න.',
            code: 'TX/IND-05',
            icon: Icons.account_balance_outlined,
          ),
          _ApplicationItem(
            title: 'විවාහ, ගොඩනැගිලි සහතික ලබා ගැනීමේ ඉල්ලීම',
            description:
                'විවාහ, ගොඩනැගිලි සහ වෙනත් ප්‍රාදේශීය සහතික සඳහා අයදුම් කරන්න.',
            code: 'SL-NVC-01',
            icon: Icons.description_outlined,
          ),
        ]
      : const [
          _ApplicationItem(
            title: 'Advertising and Signboard Permit',
            description:
                'Request permission to display advertisements and signboards.',
            code: 'BM/AD/01/3',
            icon: Icons.campaign_outlined,
          ),
          _ApplicationItem(
            title: 'Vehicle and Street Vending Permit',
            description:
                'Apply for permits required for vehicle and street vending.',
            code: 'VM-SWM-02',
            icon: Icons.delete_outline,
          ),
          _ApplicationItem(
            title: 'Market Stall Reservation',
            description: 'Request a stall at the public market or weekly fair.',
            code: 'BM/Market/03',
            icon: Icons.handyman_outlined,
          ),
          _ApplicationItem(
            title: 'Sand Transport Permit',
            description:
                'Apply for a permit for sand transport and related services.',
            code: 'TR/04',
            icon: Icons.local_shipping_outlined,
          ),
          _ApplicationItem(
            title: 'Industry and Business Tax Application',
            description: 'Provide details required to register for industry and business tax.',
            code: 'TX/IND-05',
            icon: Icons.account_balance_outlined,
          ),
          _ApplicationItem(
            title: 'Marriage and Building Certificate Request',
            description: 'Request marriage, building, or other local authority certificates.',
            code: 'SL-NVC-01',
            icon: Icons.description_outlined,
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
    final message = _isSinhala
        ? '${application.title} සඳහා මාර්ගගත පෝරමය තවම සම්බන්ධ කර නැත.'
        : 'The online form for ${application.title} is not connected yet.';
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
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
                        Text(
                          _isSinhala
                              ? 'අයදුම්පත් සොයන්න'
                              : 'Search applications',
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
                        if (_showMyApplications)
                          _buildMyApplicationsEmptyState()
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
        ? 'විවිධ ප්‍රාදේශීය අයදුම්පත් හා බලපත්‍ර නාමාවලිය'
        : 'Local Applications and Permits';
    final description = _isSinhala
        ? 'හෝමාගම ප්‍රාදේශීය සභාව මගින් ලබාදෙන අයදුම්පත් සහ බලපත්‍ර සඳහා මෙතැනින් පිවිසෙන්න.'
        : 'Browse applications and permits provided by Homagama Pradeshiya Sabha.';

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
              label: _isSinhala ? 'අයදුම්පත් නාමාවලිය' : 'Permit Catalog',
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

  Widget _buildMyApplicationsEmptyState() {
    return _EmptyState(
      title: _isSinhala ? 'ඔබගේ අයදුම්පත්' : 'My Applications',
      description: _isSinhala
          ? 'ඔබ ඉදිරිපත් කළ අයදුම්පත් මෙහි පෙන්වනු ඇත.'
          : 'Applications you submit will appear here.',
    );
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

  const _ApplicationItem({
    required this.title,
    required this.description,
    required this.code,
    required this.icon,
  });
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
                            ? 'නව • සියලු තත්ත්වයන්'
                            : 'New • All applicants',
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isSinhala ? 'අයදුම්පත අරඹන්න' : 'Start application',
                      style: const TextStyle(
                        color: _maroon,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          application.code,
                          style: const TextStyle(color: _textGrey, fontSize: 9),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.arrow_forward,
                          color: _maroon,
                          size: 13,
                        ),
                      ],
                    ),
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
