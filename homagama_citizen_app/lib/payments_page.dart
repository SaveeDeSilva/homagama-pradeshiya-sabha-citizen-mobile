import 'package:flutter/material.dart';

const Color _maroon = Color(0xFF8C1538);
const Color _background = Color(0xFFF9FAFB);
const Color _textDark = Color(0xFF1F2937);
const Color _textGrey = Color(0xFF6B7280);
const Color _borderGrey = Color(0xFFE5E7EB);

class PaymentsPage extends StatefulWidget {
  final String languageCode;

  const PaymentsPage({super.key, this.languageCode = 'en'});

  @override
  State<PaymentsPage> createState() => _PaymentsPageState();
}

class _PaymentsPageState extends State<PaymentsPage> {
  final TextEditingController _accountController = TextEditingController();
  final TextEditingController _payerController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _historySearchController =
      TextEditingController();
  String? _selectedCategory;
  String? _selectedServiceId;
  String _paymentMethod = 'card';
  String _historyQuery = '';

  bool get _isSinhala => widget.languageCode == 'si';

  String _text(String english, String sinhala) =>
      _isSinhala ? sinhala : english;

  String get _formattedAmount {
    final amount = double.tryParse(_amountController.text.trim());
    if (amount == null) return _amountController.text.trim();
    final fixed = amount.toStringAsFixed(2).split('.');
    final reversed = fixed.first.split('').reversed.toList();
    final grouped = StringBuffer();
    for (var index = 0; index < reversed.length; index++) {
      if (index > 0 && index % 3 == 0) grouped.write(',');
      grouped.write(reversed[index]);
    }
    return '${grouped.toString().split('').reversed.join()}.${fixed[1]}';
  }

  static const List<_PaymentService> _services = [
    _PaymentService(
      id: 'water',
      category: 'utility',
      titleEn: 'Water Supply & Utility Bills',
      titleSi: 'ජල සම්පාදන හා පොදු සේවා බිල්පත්',
      descriptionEn:
          'Pay your monthly municipal water charges and other bills.',
      descriptionSi: 'ඔබගේ මාසික නගර සභා ජල ගාස්තු සහ අනෙකුත් බිල්පත් ගෙවන්න.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter water account number (e.g. W-99104)',
      hintSi: 'ජල ගිණුම් අංකය ඇතුළත් කරන්න (උදා: W-99104)',
      amount: '2450.00',
      icon: Icons.water_drop_outlined,
    ),
    _PaymentService(
      id: 'assessment',
      category: 'utility',
      titleEn: 'Property Assessment & Tax',
      titleSi: 'දේපළ තක්සේරු සහ බදු',
      descriptionEn:
          'Pay quarterly property assessment charges and municipal taxes.',
      descriptionSi: 'කාර්තුමය දේපළ තක්සේරු ගාස්තු සහ නගර සභා බදු ගෙවන්න.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter property number (e.g. ASM-4421)',
      hintSi: 'දේපළ අංකය ඇතුළත් කරන්න (උදා: ASM-4421)',
      amount: '4800.00',
      icon: Icons.home_work_outlined,
    ),
    _PaymentService(
      id: 'shop-rent',
      category: 'utility',
      titleEn: 'Municipal Shop Rent',
      titleSi: 'නගර සභා වෙළඳසැල් කුලිය',
      descriptionEn: 'Monthly rent for municipal commercial stalls and shops.',
      descriptionSi: 'නගර සභා වාණිජ වෙළඳ කුටි සහ වෙළඳසැල් සඳහා මාසික කුලිය.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter shop or stall account number',
      hintSi: 'වෙළඳසැල් හෝ කුටි ගිණුම් අංකය ඇතුළත් කරන්න',
      amount: '0.00',
      icon: Icons.storefront_outlined,
    ),
    _PaymentService(
      id: 'certificates',
      category: 'other',
      titleEn: 'Certificates & Official Document Fees',
      titleSi: 'සහතික සහ නිල ලේඛන ගාස්තු',
      descriptionEn:
          'Pay fees for birth, marriage, ownership or title certificates.',
      descriptionSi:
          'උප්පැන්න, විවාහ, අයිතිවාසිකම් හෝ හිමිකම් සහතික සඳහා ගාස්තු ගෙවන්න.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter application reference number',
      hintSi: 'අයදුම්පත් යොමු අංකය ඇතුළත් කරන්න',
      amount: '1200.00',
      icon: Icons.description_outlined,
    ),
    _PaymentService(
      id: 'permits',
      category: 'other',
      titleEn: 'Trade & Building Permit Processing',
      titleSi: 'වෙළඳ සහ ගොඩනැගිලි බලපත්‍ර සැකසීම',
      descriptionEn:
          'Fees for trade permits, building approvals and inspections.',
      descriptionSi:
          'වෙළඳ බලපත්‍ර, ගොඩනැගිලි අනුමත කිරීම් සහ පරීක්ෂණ සඳහා ගාස්තු.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter application reference number',
      hintSi: 'අයදුම්පත් යොමු අංකය ඇතුළත් කරන්න',
      amount: '3200.00',
      icon: Icons.assignment_outlined,
    ),
    _PaymentService(
      id: 'fines',
      category: 'other',
      titleEn: 'Municipal Fines & Violations',
      titleSi: 'නගර සභා දඩ සහ උල්ලංඝනය කිරීම්',
      descriptionEn: 'Pay environmental, parking or administrative fines.',
      descriptionSi: 'පරිසර, වාහන නැවැත්වීමේ හෝ පරිපාලන දඩ මුදල් ගෙවන්න.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter fine or notice reference number',
      hintSi: 'දඩ හෝ දැන්වීම් යොමු අංකය ඇතුළත් කරන්න',
      amount: '0.00',
      icon: Icons.receipt_long_outlined,
    ),
  ];

  static const List<_PaymentRecord> _paymentRecords = [
    _PaymentRecord(
      service: 'Water Charges & Assessment Rates',
      receipt: 'HPS-PAY-2026-8921',
      account: 'W-99104',
      date: '2026-06-28',
      amount: '2,450.00',
      method: 'Online Card',
    ),
    _PaymentRecord(
      service: 'Environment & Health Certificate Fee',
      receipt: 'HPS-PAY-2026-7410',
      account: 'CERT-2026-402',
      date: '2026-05-14',
      amount: '1,500.00',
      method: 'LankaQR',
    ),
    _PaymentRecord(
      service: 'Property & Assessment Tax (Q1)',
      receipt: 'HPS-PAY-2026-6102',
      account: 'ASM-4421',
      date: '2026-04-03',
      amount: '4,800.00',
      method: 'Online Card',
    ),
    _PaymentRecord(
      service: 'Building Permit Renewal Fee',
      receipt: 'HPS-PAY-2026-5309',
      account: 'PERM-8812',
      date: '2026-02-19',
      amount: '3,200.00',
      method: 'Bank Transfer',
    ),
  ];

  _PaymentService? get _selectedService {
    for (final service in _services) {
      if (service.id == _selectedServiceId) return service;
    }
    return null;
  }

  List<_PaymentService> _servicesFor(String category) =>
      _services.where((service) => service.category == category).toList();

  @override
  void dispose() {
    _accountController.dispose();
    _payerController.dispose();
    _amountController.dispose();
    _historySearchController.dispose();
    super.dispose();
  }

  void _selectCategory(String category) {
    final service = _servicesFor(category).first;
    setState(() {
      _selectedCategory = category;
      _selectedServiceId = service.id;
      _accountController.clear();
      _payerController.clear();
      _amountController.text = service.amount;
    });
  }

  void _selectService(_PaymentService service) {
    setState(() {
      _selectedServiceId = service.id;
      _accountController.clear();
      _amountController.text = service.amount;
    });
  }

  void _showPaymentMessage() {
    final service = _selectedService;
    if (service == null) return;
    if (_accountController.text.trim().isEmpty ||
        _amountController.text.trim().isEmpty ||
        (double.tryParse(_amountController.text.trim()) ?? 0) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _text(
              'Enter a reference number and a valid amount to continue.',
              'ඉදිරියට යාමට යොමු අංකයක් සහ නිවැරදි මුදලක් ඇතුළත් කරන්න.',
            ),
          ),
        ),
      );
      return;
    }
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_text('Payment gateway', 'ගෙවීම් ද්වාරය')),
        content: Text(
          _text(
            'Online payments are not connected in this demo. No payment has been processed.',
            'මෙම ආදර්ශ යෙදුමේ මාර්ගගත ගෙවීම් සම්බන්ධ කර නැත. කිසිදු ගෙවීමක් සිදු කර නොමැත.',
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

  void _showHistory() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          final records = _paymentRecords.where((record) {
            final query = _historyQuery.toLowerCase();
            return record.service.toLowerCase().contains(query) ||
                record.receipt.toLowerCase().contains(query) ||
                record.account.toLowerCase().contains(query);
          }).toList();
          return AlertDialog(
            titlePadding: const EdgeInsets.fromLTRB(20, 17, 8, 8),
            contentPadding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            title: Row(
              children: [
                Expanded(
                  child: Text(
                    _text(
                      'Transaction & Payment History',
                      'ගනුදෙනු සහ ගෙවීම් ඉතිහාසය',
                    ),
                    style: const TextStyle(fontSize: 17),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            content: SizedBox(
              width: 650,
              height: MediaQuery.sizeOf(context).height * 0.62,
              child: Column(
                children: [
                  Text(
                    _text(
                      'Digital receipts for your account',
                      'ඔබගේ ගිණුම සඳහා ඩිජිටල් රිසිට්පත්',
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _historySearchController,
                    onChanged: (value) => setDialogState(() {
                      _historyQuery = value.trim();
                    }),
                    decoration: InputDecoration(
                      hintText: _text(
                        'Search by receipt, account or service...',
                        'රිසිට්පත් අංකය, ගිණුම හෝ සේවා නාමය මගින් සොයන්න...',
                      ),
                      prefixIcon: const Icon(Icons.search),
                      border: const OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.separated(
                      itemCount: records.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final record = records[index];
                        return _PaymentHistoryRecordCard(
                          record: record,
                          onReceipt: () => _showReceipt(record),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: Text(_text('Close', 'වසා දමන්න')),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showReceipt(_PaymentRecord record) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_text('Digital receipt', 'ඩිජිටල් රිසිට්පත')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(record.service),
            const SizedBox(height: 8),
            Text('${_text('Receipt', 'රිසිට්පත')}: ${record.receipt}'),
            Text('${_text('Account', 'ගිණුම')}: ${record.account}'),
            Text('${_text('Date', 'දිනය')}: ${record.date}'),
            Text('LKR ${record.amount} • ${record.method}'),
          ],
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

  Widget _buildCategorySelection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cards = [
          _PaymentServiceCard(
            icon: Icons.water_drop_outlined,
            title: _text('Utility Bills', 'පොදු සේවා බිල්පත්'),
            description: _text(
              'Pay water charges, assessment rates and other municipal utility bills.',
              'ජල ගාස්තු, වරිපනම් බදු සහ අනෙකුත් පොදු සේවා බිල්පත් ගෙවන්න.',
            ),
            actionLabel: _text('Choose', 'තෝරන්න'),
            onTap: () => _selectCategory('utility'),
          ),
          _PaymentServiceCard(
            icon: Icons.description_outlined,
            title: _text('Other Payments', 'විවිධ ගෙවීම්'),
            description: _text(
              'Pay for certificates, permits, fines and other municipal charges.',
              'සහතික, බලපත්‍ර, දඩ සහ අනෙකුත් නගර සභා ගාස්තු ගෙවන්න.',
            ),
            actionLabel: _text('Choose', 'තෝරන්න'),
            onTap: () => _selectCategory('other'),
          ),
        ];
        if (constraints.maxWidth >= 620) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: cards[0]),
              const SizedBox(width: 16),
              Expanded(child: cards[1]),
            ],
          );
        }
        return Column(
          children: [cards[0], const SizedBox(height: 16), cards[1]],
        );
      },
    );
  }

  Widget _buildPaymentFlow() {
    final service = _selectedService;
    if (service == null) return const SizedBox.shrink();
    final services = _servicesFor(_selectedCategory!);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton.icon(
          onPressed: () => setState(() {
            _selectedCategory = null;
            _selectedServiceId = null;
          }),
          icon: const Icon(Icons.arrow_back),
          label: Text(
            _text('Back to payment categories', 'ගෙවීම් කාණ්ඩ වෙත ආපසු'),
          ),
        ),
        Text(
          '${_selectedCategory == 'utility' ? _text('Utility Bills', 'පොදු සේවා බිල්පත්') : _text('Other Payments', 'විවිධ ගෙවීම්')} ${_text('Payments', 'ගෙවීම්')}',
          style: const TextStyle(
            color: _textDark,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _text(
            'Select a service below and enter your account details to continue.',
            'පහතින් අදාළ සේවාව තෝරා ඔබගේ ගිණුම් විස්තර ඇතුළත් කර ගෙවීම් කරන්න.',
          ),
          style: const TextStyle(color: _textGrey, height: 1.5),
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            final servicePicker = _buildServicePicker(services);
            final paymentDetails = _buildPaymentDetails(service);
            if (constraints.maxWidth >= 760) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: 310, child: servicePicker),
                  const SizedBox(width: 18),
                  Expanded(child: paymentDetails),
                ],
              );
            }
            return Column(
              children: [
                servicePicker,
                const SizedBox(height: 16),
                paymentDetails,
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildServicePicker(List<_PaymentService> services) {
    return _PaymentPanel(
      title: _text('1. Select the service', '1. අදාළ සේවාව තෝරන්න'),
      child: Column(
        children: [
          for (final service in services)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _PaymentSubserviceCard(
                service: service,
                isSinhala: _isSinhala,
                selected: service.id == _selectedServiceId,
                onTap: () => _selectService(service),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPaymentDetails(_PaymentService service) {
    return _PaymentPanel(
      title:
          '${_text('2. Payment & billing details', '2. ගෙවීම් සහ බිල්පත් විස්තර')} — ${_isSinhala ? service.titleSi : service.titleEn}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PaymentField(
            controller: _accountController,
            label: _isSinhala
                ? service.referenceLabelSi
                : service.referenceLabelEn,
            hint: _isSinhala ? service.hintSi : service.hintEn,
            required: true,
          ),
          const SizedBox(height: 12),
          _PaymentField(
            controller: _payerController,
            label: _text('Payer name (optional)', 'ගෙවන්නාගේ නම (විකල්ප)'),
            hint: _text(
              'Enter citizen or business name',
              'පුරවැසියාගේ හෝ ව්‍යාපාරයේ නම ඇතුළත් කරන්න',
            ),
          ),
          const SizedBox(height: 12),
          _PaymentField(
            controller: _amountController,
            label: _text('Amount due (LKR)', 'ගෙවිය යුතු මුදල (රු.)'),
            hint: '0.00',
            required: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 14),
          Text(
            _text('Payment method', 'ගෙවීම් ක්‍රමය'),
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _PaymentMethodButton(
                label: _text('Credit / Debit Card', 'ක්‍රෙඩිට් / ඩෙබිට් කාඩ්'),
                selected: _paymentMethod == 'card',
                onTap: () => setState(() => _paymentMethod = 'card'),
              ),
              _PaymentMethodButton(
                label: _text('LankaQR', 'ලංකාQR'),
                selected: _paymentMethod == 'qr',
                onTap: () => setState(() => _paymentMethod = 'qr'),
              ),
              _PaymentMethodButton(
                label: _text('Online Banking', 'මාර්ගගත බැංකු සේවා'),
                selected: _paymentMethod == 'bank',
                onTap: () => setState(() => _paymentMethod = 'bank'),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _showPaymentMessage,
              style: FilledButton.styleFrom(
                backgroundColor: _maroon,
                foregroundColor: Colors.white,
              ),
              child: Text(
                '${_text('Proceed to payment', 'ගෙවීම් කරන්න')} • LKR $_formattedAmount',
              ),
            ),
          ),
        ],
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
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 24,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1000),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (_selectedCategory == null) ...[
                                Text(
                                  _text('Make a Payment', 'ගෙවීමක් කරන්න'),
                                  style: const TextStyle(
                                    color: _textDark,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _text(
                                    'Select a payment category to get started. You can choose a service in the next step.',
                                    'ආරම්භ කිරීමට ගෙවීම් කාණ්ඩයක් තෝරන්න. ඊළඟ පියවරේදී ඔබට අදාළ සේවාව තෝරාගත හැක.',
                                  ),
                                  style: const TextStyle(
                                    color: _textGrey,
                                    fontSize: 14,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                _buildCategorySelection(),
                              ] else
                                _buildPaymentFlow(),
                              const SizedBox(height: 20),
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final history = _HistoryCard(
                                    isSinhala: _isSinhala,
                                    onTap: _showHistory,
                                  );
                                  final help = _HelpCard(isSinhala: _isSinhala);
                                  if (constraints.maxWidth >= 620) {
                                    return Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(flex: 7, child: history),
                                        const SizedBox(width: 16),
                                        Expanded(flex: 4, child: help),
                                      ],
                                    );
                                  }
                                  return Column(
                                    children: [
                                      history,
                                      const SizedBox(height: 16),
                                      help,
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    _buildFooter(),
                  ],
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
                  Text(
                    _isSinhala
                        ? 'හෝමාගම ප්‍රාදේශීය සභාව'
                        : 'Homagama Pradeshiya Sabha',
                    style: const TextStyle(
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

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      color: const Color(0xFF18181B),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Wrap(
            spacing: 48,
            runSpacing: 24,
            children: [
              SizedBox(
                width: 220,
                child: _FooterColumn(
                  title: _isSinhala
                      ? 'සම්බන්ධතා තොරතුරු'
                      : 'Contact Information',
                  lines: const [
                    'හෝමාගම ප්‍රාදේශීය සභාව',
                    'දුරකථන: +94 11 285 5230',
                    'Email: homagamapradeshiyasabawa@gmail.com',
                  ],
                ),
              ),
              SizedBox(
                width: 180,
                child: _FooterColumn(
                  title: _isSinhala ? 'ඉක්මන් සබැඳි' : 'Quick Links',
                  lines: _isSinhala
                      ? const ['මුල් පිටුව', 'සේවාවන්', 'අප අමතන්න']
                      : const ['Home', 'Services', 'Contact Us'],
                ),
              ),
              SizedBox(
                width: 220,
                child: _FooterColumn(
                  title: _isSinhala ? 'වැදගත් සබැඳි' : 'Important Links',
                  lines: _isSinhala
                      ? const ['ගෙවීම්', 'අයදුම්පත්', 'පුරවැසි සේවා']
                      : const ['Payments', 'Applications', 'Citizen Services'],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentService {
  final String id;
  final String category;
  final String titleEn;
  final String titleSi;
  final String descriptionEn;
  final String descriptionSi;
  final String referenceLabelEn;
  final String referenceLabelSi;
  final String hintEn;
  final String hintSi;
  final String amount;
  final IconData icon;

  const _PaymentService({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleSi,
    required this.descriptionEn,
    required this.descriptionSi,
    required this.referenceLabelEn,
    required this.referenceLabelSi,
    required this.hintEn,
    required this.hintSi,
    required this.amount,
    required this.icon,
  });
}

class _PaymentRecord {
  final String service;
  final String receipt;
  final String account;
  final String date;
  final String amount;
  final String method;

  const _PaymentRecord({
    required this.service,
    required this.receipt,
    required this.account,
    required this.date,
    required this.amount,
    required this.method,
  });
}

class _PaymentPanel extends StatelessWidget {
  final String title;
  final Widget child;

  const _PaymentPanel({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _borderGrey),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: _textDark,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _PaymentField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final bool required;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;

  const _PaymentField({
    required this.controller,
    required this.label,
    required this.hint,
    this.required = false,
    this.keyboardType,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          required ? '$label *' : label,
          style: const TextStyle(
            color: _textDark,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: _borderGrey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: _borderGrey),
            ),
          ),
        ),
      ],
    );
  }
}

class _PaymentMethodButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentMethodButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: selected ? _maroon : _textDark,
        backgroundColor: selected ? const Color(0xFFFFF1F4) : Colors.white,
        side: BorderSide(color: selected ? _maroon : _borderGrey),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
      child: Text(label, style: const TextStyle(fontSize: 11)),
    );
  }
}

class _PaymentSubserviceCard extends StatelessWidget {
  final _PaymentService service;
  final bool isSinhala;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentSubserviceCard({
    required this.service,
    required this.isSinhala,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFFFFF1F4) : Colors.white,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: selected ? _maroon : _borderGrey),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            children: [
              Icon(service.icon, color: _maroon, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isSinhala ? service.titleSi : service.titleEn,
                      style: const TextStyle(
                        color: _textDark,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      isSinhala ? service.descriptionSi : service.descriptionEn,
                      style: const TextStyle(
                        color: _textGrey,
                        fontSize: 10,
                        height: 1.4,
                      ),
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

class _PaymentHistoryRecordCard extends StatelessWidget {
  final _PaymentRecord record;
  final VoidCallback onReceipt;

  const _PaymentHistoryRecordCard({
    required this.record,
    required this.onReceipt,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _borderGrey),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  record.service,
                  style: const TextStyle(
                    color: _textDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              const Text(
                'Paid',
                style: TextStyle(
                  color: Color(0xFF16834A),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Text(
            'Receipt: ${record.receipt}',
            style: const TextStyle(fontSize: 10),
          ),
          Text(
            'Account: ${record.account}',
            style: const TextStyle(fontSize: 10),
          ),
          Text('Date: ${record.date}', style: const TextStyle(fontSize: 10)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  'LKR ${record.amount} • ${record.method}',
                  style: const TextStyle(
                    color: _textDark,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(onPressed: onReceipt, child: const Text('Receipt')),
            ],
          ),
        ],
      ),
    );
  }
}

class _PaymentServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String actionLabel;
  final VoidCallback onTap;

  const _PaymentServiceCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.actionLabel,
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
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 210),
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _borderGrey),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8E9EE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: _maroon, size: 22),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  color: _textDark,
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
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
              const SizedBox(height: 16),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    actionLabel,
                    style: const TextStyle(
                      color: _maroon,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward, color: _maroon, size: 15),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final bool isSinhala;
  final VoidCallback onTap;

  const _HistoryCard({required this.isSinhala, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 130),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _borderGrey),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isSinhala
                      ? 'ඔබගේ ගෙවීම් ඉතිහාසය අවශ්‍යද?'
                      : 'Need your payment history?',
                  style: const TextStyle(
                    color: _textDark,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  isSinhala
                      ? 'ඔබගේ පෙර ගෙවීම් පිළිබඳ විස්තර මෙතැනින් බලන්න.'
                      : 'View details of your previous payments here.',
                  style: const TextStyle(
                    color: _textGrey,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: _maroon,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            child: Text(isSinhala ? 'ඉතිහාසය බලන්න' : 'View History'),
          ),
        ],
      ),
    );
  }
}

class _HelpCard extends StatelessWidget {
  final bool isSinhala;

  const _HelpCard({required this.isSinhala});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 130),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFECdd3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.help_outline, color: _maroon, size: 20),
          const SizedBox(height: 10),
          Text(
            isSinhala ? 'උදව් සහ සහාය' : 'Help and Support',
            style: const TextStyle(
              color: _textDark,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            isSinhala
                ? 'ගෙවීම් පිළිබඳ විමසීම් සඳහා අප අමතන්න.'
                : 'Contact us if you need help with a payment.',
            style: const TextStyle(color: _textGrey, fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> lines;

  const _FooterColumn({required this.title, required this.lines});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        for (final line in lines)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              line,
              style: const TextStyle(
                color: Color(0xFFD1D5DB),
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
      ],
    );
  }
}
