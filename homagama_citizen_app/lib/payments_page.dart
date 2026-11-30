import 'package:flutter/material.dart';

const Color _maroon = Color(0xFF8C1538);
const Color _background = Color(0xFFF9FAFB);
const Color _textDark = Color(0xFF1F2937);
const Color _textGrey = Color(0xFF6B7280);
const Color _borderGrey = Color(0xFFE5E7EB);

class PaymentsPage extends StatelessWidget {
  final String languageCode;

  const PaymentsPage({super.key, this.languageCode = 'en'});

  bool get _isSinhala => languageCode == 'si';

  void _showNotConnected(BuildContext context) {
    final message = _isSinhala
        ? 'මෙම ගෙවීම් සේවාව තවම සම්බන්ධ කර නැත.'
        : 'This payment service is not connected yet.';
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
                              Text(
                                _isSinhala ? 'ගෙවීම් කරන්න' : 'Make Payments',
                                style: const TextStyle(
                                  color: _textDark,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _isSinhala
                                    ? 'ආරක්ෂිතව සහ පහසුවෙන් ඔබගේ බිල්පත් හා අනෙකුත් ගෙවීම් සිදු කරන්න.'
                                    : 'Pay your bills and other charges securely and conveniently.',
                                style: const TextStyle(
                                  color: _textGrey,
                                  fontSize: 14,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 24),
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final cards = [
                                    _PaymentServiceCard(
                                      icon: Icons.water_drop_outlined,
                                      title: _isSinhala
                                          ? 'පොදු සේවා බිල්පත්'
                                          : 'Utility Bills',
                                      description: _isSinhala
                                          ? 'ජල ගාස්තු, වරිපනම් සහ අනෙකුත් පොදු සේවා බිල්පත් ගෙවන්න.'
                                          : 'Pay water charges, rates, and other municipal utility bills.',
                                      actionLabel: _isSinhala
                                          ? 'තෝරන්න'
                                          : 'Choose',
                                      onTap: () => _showNotConnected(context),
                                    ),
                                    _PaymentServiceCard(
                                      icon: Icons.description_outlined,
                                      title: _isSinhala
                                          ? 'විවිධ ගෙවීම්'
                                          : 'Other Payments',
                                      description: _isSinhala
                                          ? 'සහතික, බලපත්‍ර, දඩ සහ අනෙකුත් ගාස්තු ගෙවන්න.'
                                          : 'Pay for certificates, permits, fines, and other charges.',
                                      actionLabel: _isSinhala
                                          ? 'තෝරන්න'
                                          : 'Choose',
                                      onTap: () => _showNotConnected(context),
                                    ),
                                  ];

                                  if (constraints.maxWidth >= 620) {
                                    return Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(child: cards[0]),
                                        const SizedBox(width: 16),
                                        Expanded(child: cards[1]),
                                      ],
                                    );
                                  }
                                  return Column(
                                    children: [
                                      cards[0],
                                      const SizedBox(height: 16),
                                      cards[1],
                                    ],
                                  );
                                },
                              ),
                              const SizedBox(height: 20),
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final history = _HistoryCard(
                                    isSinhala: _isSinhala,
                                    onTap: () => _showNotConnected(context),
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
                    'Email: homagamapradeshyasabava@gmail.com',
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
