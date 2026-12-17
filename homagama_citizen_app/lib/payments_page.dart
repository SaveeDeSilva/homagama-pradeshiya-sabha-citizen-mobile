import 'package:flutter/material.dart';

import 'main.dart' as portal;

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
  bool get _isTamil => widget.languageCode == 'ta';

  String _text(String english, String sinhala, [String? tamil]) {
    if (_isTamil) {
      if (tamil != null) return tamil;
      const translations = <String, String>{
        'Utility': 'பொதுச் சேவை',
        'Miscellaneous': 'இதர கட்டணங்கள்',
        'Select': 'தேர்ந்தெடுக்கவும்',
        'Back to payment categories': 'கட்டண வகைகளுக்குத் திரும்பவும்',
        'Utility Bills': 'பொதுச் சேவை கட்டணங்கள்',
        'Other Payments': 'இதர கட்டணங்கள்',
        'Payments': 'கட்டணங்கள்',
        '1. Select the service': '1. சேவையைத் தேர்ந்தெடுக்கவும்',
        'Payer name (optional)': 'கட்டணம் செலுத்துபவர் பெயர் (விருப்பம்)',
        'Amount due (LKR)': 'செலுத்த வேண்டிய தொகை (LKR)',
        'Payment method': 'கட்டண முறை',
        'Credit / Debit Card': 'கடன் / டெபிட் அட்டை',
        'LankaQR': 'லங்கா QR',
        'Online Banking': 'இணைய வங்கி',
        'Proceed to payment': 'கட்டணத்திற்கு தொடரவும்',
        'Make a payment': 'கட்டணம் செலுத்தவும்',
        'Payment history': 'கட்டண வரலாறு',
        'Transaction & Payment History': 'பரிவர்த்தனை மற்றும் கட்டண வரலாறு',
        'Digital receipts for your account':
            'உங்கள் கணக்கிற்கான டிஜிட்டல் ரசீதுகள்',
        'Search by receipt, account or service...':
            'ரசீது, கணக்கு அல்லது சேவையைத் தேடுங்கள்...',
        'Close': 'மூடு',
        'Payment gateway': 'கட்டண நுழைவாயில்',
        'Digital receipt': 'டிஜிட்டல் ரசீது',
        'Receipt': 'ரசீது',
        'Account': 'கணக்கு',
        'Date': 'தேதி',
      };
      return translations[english] ?? english;
    }
    return _isSinhala ? sinhala : english;
  }

  String _recordServiceName(_PaymentRecord record) {
    if (_isTamil) {
      switch (record.service) {
        case 'Water Charges & Assessment Rates':
          return 'குடிநீர் கட்டணங்கள் மற்றும் மதிப்பீட்டு வரிகள்';
        case 'Environment & Health Certificate Fee':
          return 'சுற்றுச்சூழல் மற்றும் சுகாதாரச் சான்றிதழ் கட்டணம்';
        case 'Property & Assessment Tax (Q1)':
          return 'சொத்து மற்றும் மதிப்பீட்டு வரி (Q1)';
        case 'Building Permit Renewal Fee':
          return 'கட்டிட அனுமதி புதுப்பிப்பு கட்டணம்';
        default:
          return record.service;
      }
    }
    if (!_isSinhala) return record.service;
    switch (record.service) {
      case 'Water Charges & Assessment Rates':
        return 'ජල ගාස්තු සහ තක්සේරු ගෙවීම්';
      case 'Environment & Health Certificate Fee':
        return 'පරිසර සහ සෞඛ්‍ය සහතික ගාස්තුව';
      case 'Property & Assessment Tax (Q1)':
        return 'දේපළ සහ තක්සේරු බදු (Q1)';
      case 'Building Permit Renewal Fee':
        return 'ගොඩනැගිලි බලපත්‍ර නවීකරණ ගාස්තුව';
      default:
        return record.service;
    }
  }

  String _recordMethod(String method) {
    if (_isTamil) {
      switch (method) {
        case 'Online Card':
          return 'இணைய அட்டை';
        case 'LankaQR':
          return 'லங்கா QR';
        case 'Bank Transfer':
          return 'வங்கி பரிமாற்றம்';
        default:
          return method;
      }
    }
    if (!_isSinhala) return method;
    switch (method) {
      case 'Online Card':
        return 'මාර්ගගත කාඩ්පත';
      case 'LankaQR':
        return 'ලංකා QR';
      case 'Bank Transfer':
        return 'බැංකු හරවා යැවීම';
      default:
        return method;
    }
  }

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
      titleTa: 'குடிநீர் விநியோகம் மற்றும் பொதுச் சேவை கட்டணங்கள்',
      descriptionEn:
          'Pay your monthly municipal water charges and other bills.',
      descriptionSi: 'ඔබගේ මාසික නගර සභා ජල ගාස්තු සහ අනෙකුත් බිල්පත් ගෙවන්න.',
      descriptionTa: 'உங்கள் மாதாந்திர நகரசபை குடிநீர் கட்டணங்கள் மற்றும் பிற பில்களை செலுத்துங்கள்.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      referenceLabelTa: 'கணக்கு / குறிப்பு எண்',
      hintEn: 'Enter water account number (e.g. W-99104)',
      hintSi: 'ජල ගිණුම් අංකය ඇතුළත් කරන්න (උදා: W-99104)',
      hintTa: 'குடிநீர் கணக்கு எண்ணை உள்ளிடவும் (எ.கா: W-99104)',
      amount: '2450.00',
      icon: Icons.water_drop_outlined,
    ),
    _PaymentService(
      id: 'assessment',
      category: 'utility',
      titleEn: 'Property Assessment & Tax',
      titleSi: 'දේපළ තක්සේරු සහ බදු',
      titleTa: 'சொத்து மதிப்பீடு மற்றும் வரி',
      descriptionEn:
          'Pay quarterly property assessment charges and municipal taxes.',
      descriptionSi: 'කාර්තුමය දේපළ තක්සේරු ගාස්තු සහ නගර සභා බදු ගෙවන්න.',
      descriptionTa: 'காலாண்டு சொத்து மதிப்பீட்டு கட்டணம் மற்றும் நகரசபை வரிகளை செலுத்துங்கள்.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter property number (e.g. ASM-4421)',
      hintSi: 'දේපළ අංකය ඇතුළත් කරන්න (උදා: ASM-4421)',
      hintTa: 'சொத்து எண்ணை உள்ளிடவும் (எ.கா: ASM-4421)',
      amount: '4800.00',
      icon: Icons.home_work_outlined,
    ),
    _PaymentService(
      id: 'shop-rent',
      category: 'utility',
      titleEn: 'Municipal Shop Rent',
      titleSi: 'නගර සභා වෙළඳසැල් කුලිය',
      titleTa: 'நகரசபை கடை வாடகை',
      descriptionEn: 'Monthly rent for municipal commercial stalls and shops.',
      descriptionSi: 'නගර සභා වාණිජ වෙළඳ කුටි සහ වෙළඳසැල් සඳහා මාසික කුලිය.',
      descriptionTa: 'நகரசபை வணிக stalls மற்றும் கடைகளுக்கான மாதாந்திர வாடகை.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter shop or stall account number',
      hintSi: 'වෙළඳසැල් හෝ කුටි ගිණුම් අංකය ඇතුළත් කරන්න',
      hintTa: 'கடை அல்லது stalls கணக்கு எண்ணை உள்ளிடவும்',
      amount: '0.00',
      icon: Icons.storefront_outlined,
    ),
    _PaymentService(
      id: 'certificates',
      category: 'other',
      titleEn: 'Certificates & Official Document Fees',
      titleSi: 'සහතික සහ නිල ලේඛන ගාස්තු',
      titleTa: 'சான்றிதழ்கள் மற்றும் அதிகாரப்பூர்வ ஆவணக் கட்டணம்',
      descriptionEn:
          'Pay fees for birth, marriage, ownership or title certificates.',
      descriptionSi:
          'උප්පැන්න, විවාහ, අයිතිවාසිකම් හෝ හිමිකම් සහතික සඳහා ගාස්තු ගෙවන්න.',
      descriptionTa: 'பிறப்பு, திருமணம், உரிமை அல்லது தன்மைச் சான்றிதழ் கட்டணங்களை செலுத்துங்கள்.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter application reference number',
      hintSi: 'අයදුම්පත් යොමු අංකය ඇතුළත් කරන්න',
      hintTa: 'விண்ணப்பக் குறிப்பு எண்ணை உள்ளிடவும்',
      amount: '1200.00',
      icon: Icons.description_outlined,
    ),
    _PaymentService(
      id: 'permits',
      category: 'other',
      titleEn: 'Trade & Building Permit Processing',
      titleSi: 'වෙළඳ සහ ගොඩනැගිලි බලපත්‍ර සැකසීම',
      titleTa: 'வர்த்தக மற்றும் கட்டிட அனுமதி செயலாக்கம்',
      descriptionEn:
          'Fees for trade permits, building approvals and inspections.',
      descriptionSi:
          'වෙළඳ බලපත්‍ර, ගොඩනැගිලි අනුමත කිරීම් සහ පරීක්ෂණ සඳහා ගාස්තු.',
      descriptionTa: 'வர்த்தக அனுமதி, கட்டிட அனுமதி மற்றும் ஆய்வுக் கட்டணங்களை செலுத்துங்கள்.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter application reference number',
      hintSi: 'අයදුම්පත් යොමු අංකය ඇතුළත් කරන්න',
      hintTa: 'விண்ணப்பக் குறிப்பு எண்ணை உள்ளிடவும்',
      amount: '3200.00',
      icon: Icons.assignment_outlined,
    ),
    _PaymentService(
      id: 'fines',
      category: 'other',
      titleEn: 'Municipal Fines & Violations',
      titleSi: 'නගර සභා දඩ සහ උල්ලංඝනය කිරීම්',
      titleTa: 'நகரசபை அபராதங்கள் மற்றும் மீறல்கள்',
      descriptionEn: 'Pay environmental, parking or administrative fines.',
      descriptionSi: 'පරිසර, වාහන නැවැත්වීමේ හෝ පරිපාලන දඩ මුදල් ගෙවන්න.',
      descriptionTa: 'சுற்றுச்சூழல், வாகன நிறுத்தம் அல்லது நிர்வாக அபராதங்களை செலுத்துங்கள்.',
      referenceLabelEn: 'Account / Reference Number',
      referenceLabelSi: 'ගිණුම් / යොමු අංකය',
      hintEn: 'Enter fine or notice reference number',
      hintSi: 'දඩ හෝ දැන්වීම් යොමු අංකය ඇතුළත් කරන්න',
      hintTa: 'அபராத அல்லது அறிவிப்பு குறிப்பு எண்ணை உள்ளிடவும்',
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
                          isSinhala: _isSinhala,
                          isTamil: _isTamil,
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
            Text(_recordServiceName(record)),
            const SizedBox(height: 8),
            Text('${_text('Receipt', 'රිසිට්පත')}: ${record.receipt}'),
            Text('${_text('Account', 'ගිණුම')}: ${record.account}'),
            Text('${_text('Date', 'දිනය')}: ${record.date}'),
            Text('LKR ${record.amount} • ${_recordMethod(record.method)}'),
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
            title: _text('Utility', 'පොදු සේවා බිල්පත්', 'பொதுச் சேவை'),
            description: _text(
              'Pay water charges, assessment rates, and other recurring municipal utility bills.',
              'ජල ගාස්තු, වරිපනම් බදු සහ අනෙකුත් පොදු සේවා බිල්පත් ගෙවන්න.',
              'குடிநீர் கட்டணங்கள், மதிப்பீட்டு வரிகள் மற்றும் பிற பொதுச் சேவை பில்களை செலுத்துங்கள்.',
            ),
            actionLabel: _text('Select', 'තෝරන්න'),
            onTap: () => _selectCategory('utility'),
          ),
          _PaymentServiceCard(
            icon: Icons.description_outlined,
            title: _text('Miscellaneous', 'විවිධ ගෙවීම්', 'இதர கட்டணங்கள்'),
            description: _text(
              'Settle one-off charges such as certificates, permits, fines, and other municipal fees.',
              'සහතික, බලපත්‍ර, දඩ සහ අනෙකුත් නගර සභා ගාස්තු ගෙවන්න.',
              'சான்றிதழ்கள், அனுமதிகள், அபராதங்கள் மற்றும் பிற நகரசபை கட்டணங்களை செலுத்துங்கள்.',
            ),
            actionLabel: _text('Select', 'තෝරන්න'),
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
                isTamil: _isTamil,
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
          '${_text('2. Payment & billing details', '2. ගෙවීම් සහ බිල්පත් විස්තර', '2. கட்டண மற்றும் பில்லிங் விவரங்கள்')} — ${_isTamil ? (service.titleTa ?? service.titleEn) : (_isSinhala ? service.titleSi : service.titleEn)}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PaymentField(
            controller: _accountController,
            label: _isSinhala
                ? service.referenceLabelSi
                : (_isTamil
                      ? (service.referenceLabelTa ?? service.referenceLabelEn)
                      : service.referenceLabelEn),
            hint: _isTamil
                ? (service.hintTa ?? service.hintEn)
                : (_isSinhala ? service.hintSi : service.hintEn),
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
            portal.PortalHeader(
              languageCode: widget.languageCode,
              currentSection: 'payments',
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 72),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 900),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (_selectedCategory == null) ...[
                                Text(
                                  _text('Make a payment', 'ගෙවීමක් කරන්න'),
                                  style: const TextStyle(
                                    color: _textDark,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  _text(
                                    "Choose a payment category to get started. You'll select the specific service to pay for on the next step.",
                                    'ආරම්භ කිරීමට ගෙවීම් කාණ්ඩයක් තෝරන්න. ඊළඟ පියවරේදී ඔබට අදාළ සේවාව තෝරාගත හැක.',
                                  ),
                                  style: const TextStyle(
                                    color: _textGrey,
                                    fontSize: 12,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Divider(height: 1, color: _borderGrey),
                                const SizedBox(height: 28),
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

class _PaymentService {
  final String id;
  final String category;
  final String titleEn;
  final String titleSi;
  final String? titleTa;
  final String descriptionEn;
  final String descriptionSi;
  final String? descriptionTa;
  final String referenceLabelEn;
  final String referenceLabelSi;
  final String? referenceLabelTa;
  final String hintEn;
  final String hintSi;
  final String? hintTa;
  final String amount;
  final IconData icon;

  const _PaymentService({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleSi,
    this.titleTa,
    required this.descriptionEn,
    required this.descriptionSi,
    this.descriptionTa,
    required this.referenceLabelEn,
    required this.referenceLabelSi,
    this.referenceLabelTa,
    required this.hintEn,
    required this.hintSi,
    this.hintTa,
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
  final bool isTamil;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentSubserviceCard({
    required this.service,
    required this.isSinhala,
    required this.isTamil,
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
                      isTamil
                          ? (service.titleTa ?? service.titleEn)
                          : (isSinhala ? service.titleSi : service.titleEn),
                      style: const TextStyle(
                        color: _textDark,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      isTamil
                          ? (service.descriptionTa ?? service.descriptionEn)
                          : (isSinhala
                                ? service.descriptionSi
                                : service.descriptionEn),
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
  final bool isSinhala;
  final bool isTamil;
  final VoidCallback onReceipt;

  const _PaymentHistoryRecordCard({
    required this.record,
    required this.isSinhala,
    required this.isTamil,
    required this.onReceipt,
  });

  @override
  Widget build(BuildContext context) {
    final serviceName = switch (record.service) {
      'Water Charges & Assessment Rates' when isTamil =>
        'குடிநீர் கட்டணங்கள் மற்றும் மதிப்பீட்டு வரிகள்',
      'Environment & Health Certificate Fee' when isTamil =>
        'சுற்றுச்சூழல் மற்றும் சுகாதாரச் சான்றிதழ் கட்டணம்',
      'Property & Assessment Tax (Q1)' when isTamil =>
        'சொத்து மற்றும் மதிப்பீட்டு வரி (Q1)',
      'Building Permit Renewal Fee' when isTamil =>
        'கட்டிட அனுமதி புதுப்பிப்பு கட்டணம்',
      'Water Charges & Assessment Rates' when isSinhala =>
        'ජල ගාස්තු සහ තක්සේරු ගෙවීම්',
      'Environment & Health Certificate Fee' when isSinhala =>
        'පරිසර සහ සෞඛ්‍ය සහතික ගාස්තුව',
      'Property & Assessment Tax (Q1)' when isSinhala =>
        'දේපළ සහ තක්සේරු බදු (Q1)',
      'Building Permit Renewal Fee' when isSinhala =>
        'ගොඩනැගිලි බලපත්‍ර නවීකරණ ගාස්තුව',
      _ => record.service,
    };
    final methodName = switch (record.method) {
      'Online Card' when isTamil => 'இணைய அட்டை',
      'LankaQR' when isTamil => 'லங்கா QR',
      'Bank Transfer' when isTamil => 'வங்கி பரிமாற்றம்',
      'Online Card' when isSinhala => 'මාර්ගගත කාඩ්පත',
      'LankaQR' when isSinhala => 'ලංකා QR',
      'Bank Transfer' when isSinhala => 'බැංකු හරවා යැවීම',
      _ => record.method,
    };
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
                  serviceName,
                  style: const TextStyle(
                    color: _textDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                isSinhala ? 'ගෙවා ඇත' : 'Paid',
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
            '${isSinhala ? 'රිසිට්පත' : 'Receipt'}: ${record.receipt}',
            style: const TextStyle(fontSize: 10),
          ),
          Text(
            '${isSinhala ? 'ගිණුම' : 'Account'}: ${record.account}',
            style: const TextStyle(fontSize: 10),
          ),
          Text(
            '${isSinhala ? 'දිනය' : 'Date'}: ${record.date}',
            style: const TextStyle(fontSize: 10),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  'LKR ${record.amount} • $methodName',
                  style: const TextStyle(
                    color: _textDark,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              TextButton(
                onPressed: onReceipt,
                child: Text(isSinhala ? 'රිසිට්පත' : 'Receipt'),
              ),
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
          constraints: const BoxConstraints(minHeight: 213),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _borderGrey),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8E9EE),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, color: _maroon, size: 18),
              ),
              const SizedBox(height: 18),
              Text(
                title,
                style: const TextStyle(
                  color: _textDark,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                description,
                style: const TextStyle(
                  color: _textGrey,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    actionLabel,
                    style: const TextStyle(
                      color: _maroon,
                      fontSize: 10,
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
      constraints: const BoxConstraints(minHeight: 108),
      padding: const EdgeInsets.all(22),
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
                      : 'Need a history of your transactions?',
                  style: const TextStyle(
                    color: _textDark,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  isSinhala ? 'ඔබගේ පෙර ගෙවීම් පිළිබඳ විස්තර මෙතැනින් බලන්න.' : 'Access your digital receipts and payment history directly from your citizen dashboard.',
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
          SizedBox(
            width: 74,
            height: 46,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF650A1F),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 6),
              ),
              child: Text(
                isSinhala ? 'ඉතිහාසය බලන්න' : 'View\nHistory',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 10, height: 1.1),
              ),
            ),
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
      constraints: const BoxConstraints(minHeight: 108),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFECdd3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.help_outline, color: _maroon, size: 16),
          const SizedBox(height: 7),
          Text(
            isSinhala ? 'උදව් සහ සහාය' : 'Help & Support',
            style: const TextStyle(
              color: _textDark,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            isSinhala
                ? 'ගෙවීම් පිළිබඳ විමසීම් සඳහා අප අමතන්න.'
                : 'Available 24/7 for payment inquiries.',
            style: const TextStyle(color: _textGrey, fontSize: 10, height: 1.4),
          ),
        ],
      ),
    );
  }
}
