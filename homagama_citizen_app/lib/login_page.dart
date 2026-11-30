import 'package:flutter/material.dart';

import 'main.dart'
    show HomePage, maroon, pageBackground, textDark, textGrey, borderGrey;
import 'otp_verification_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isLoginTab = true;
  bool useEmail = false;
  bool obscurePassword = true;
  bool agreedToTerms = false;

  final TextEditingController mobileController = TextEditingController(
    text: '+94 71 234 5678',
  );
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController nicController = TextEditingController();
  final TextEditingController registerPhoneController = TextEditingController();
  final TextEditingController registerEmailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  @override
  void dispose() {
    mobileController.dispose();
    emailController.dispose();
    passwordController.dispose();
    fullNameController.dispose();
    nicController.dispose();
    registerPhoneController.dispose();
    registerEmailController.dispose();
    addressController.dispose();
    super.dispose();
  }

  void _goToHome() {
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  InputDecoration _fieldDecoration({required String hint, Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: borderGrey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: maroon, width: 1.4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 900;
            final horizontalPadding = isWide ? 32.0 : 20.0;

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                20,
                horizontalPadding,
                24,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildBrandHeader(),
                      const SizedBox(height: 20),
                      isWide
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: _buildHeroPanel()),
                                const SizedBox(width: 24),
                                Expanded(child: _buildFormCard()),
                              ],
                            )
                          : Column(
                              children: [
                                _buildHeroPanel(compact: true),
                                const SizedBox(height: 20),
                                _buildFormCard(),
                              ],
                            ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBrandHeader() {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      runSpacing: 12,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/logo.png',
              width: 44,
              height: 44,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.account_balance, color: maroon, size: 40),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'හෝමාගම ප්‍රාදේශීය සභාව',
                  style: TextStyle(
                    fontSize: 12,
                    color: textGrey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Homagama Pradeshiya Sabha',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: textDark,
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: borderGrey),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.phone_in_talk_outlined, size: 16, color: maroon),
              SizedBox(width: 8),
              Text(
                '+94 11 285 5230',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: textDark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroPanel({bool compact = false}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 24 : 32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF991B4B), maroon, Color(0xFF6F102C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x338C1538),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
            ),
            child: const Text(
              'CITIZEN DIGITAL SERVICES',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          SizedBox(height: compact ? 20 : 36),
          Text(
            'Empowering\nHomagama',
            style: TextStyle(
              color: Colors.white,
              fontSize: compact ? 34 : 44,
              fontWeight: FontWeight.w800,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Welcome to our Unified Digital Gateway. Celebrating one year of digital transformation, we are committed to providing a seamless, transparent, and efficient administrative experience for all our citizens.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.92),
              fontSize: 14,
              height: 1.7,
            ),
          ),
          SizedBox(height: compact ? 24 : 36),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _HeroFeatureChip(
                icon: Icons.verified_user_outlined,
                label: 'Secure Access',
              ),
              _HeroFeatureChip(
                icon: Icons.mobile_friendly_outlined,
                label: 'Mobile Ready',
              ),
              _HeroFeatureChip(
                icon: Icons.support_agent_outlined,
                label: 'Citizen Support',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFECE7EE)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTabs(),
          const SizedBox(height: 28),
          if (isLoginTab) _buildLoginForm() else _buildRegisterForm(),
        ],
      ),
    );
  }

  Widget _buildLoginForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Civilian Login',
          style: TextStyle(
            fontSize: 34 / 1.2,
            fontWeight: FontWeight.w800,
            color: textDark,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Please provide your details to receive an authentication code.',
          style: TextStyle(fontSize: 14, color: textGrey, height: 1.5),
        ),
        const SizedBox(height: 24),
        _buildTestingModeBanner(),
        const SizedBox(height: 24),
        _buildLabel(useEmail ? 'Email Address' : 'Mobile Number'),
        const SizedBox(height: 8),
        TextField(
          controller: useEmail ? emailController : mobileController,
          keyboardType: useEmail
              ? TextInputType.emailAddress
              : TextInputType.phone,
          decoration: _fieldDecoration(
            hint: useEmail ? 'you@example.com' : '+94 71 234 5678',
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            const Expanded(child: _FieldLabel(text: 'Password')),
            TextButton(
              onPressed: () =>
                  _showMessage('Forgot password flow is not connected yet.'),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'Forgot Password?',
                style: TextStyle(
                  color: maroon,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: passwordController,
          obscureText: obscurePassword,
          decoration: _fieldDecoration(
            hint: 'Enter your password',
            suffixIcon: IconButton(
              onPressed: () =>
                  setState(() => obscurePassword = !obscurePassword),
              icon: Icon(
                obscurePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: textGrey,
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              useEmail ? 'Want to use Mobile?' : 'Want to use Email?',
              style: const TextStyle(color: textGrey, fontSize: 14),
            ),
            GestureDetector(
              onTap: () => setState(() => useEmail = !useEmail),
              child: Text(
                useEmail ? 'Login with Mobile' : 'Login with Email',
                style: const TextStyle(
                  color: maroon,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            onPressed: () {
              final contact = useEmail
                  ? emailController.text.trim()
                  : mobileController.text.trim();
              if (contact.isEmpty) {
                _showMessage(
                  useEmail
                      ? 'Please enter your email address.'
                      : 'Please enter your mobile number.',
                );
                return;
              }
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => OtpVerificationPage(contact: contact),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: maroon,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Send OTP  →',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Citizen Registration',
                    style: TextStyle(
                      fontSize: 34 / 1.2,
                      fontWeight: FontWeight.w800,
                      color: textDark,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Create your digital profile for government services.',
                    style: TextStyle(
                      fontSize: 14,
                      color: textGrey,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            _buildStepBadge(),
          ],
        ),
        const SizedBox(height: 24),
        _buildIdentityBanner(),
        const SizedBox(height: 24),
        _buildLabel('Full Name (as per NIC)'),
        const SizedBox(height: 8),
        TextField(
          controller: fullNameController,
          textCapitalization: TextCapitalization.words,
          decoration: _fieldDecoration(hint: 'Enter your full legal name'),
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final sideBySide = constraints.maxWidth >= 520;
            final nicField = _buildLabeledField(
              label: 'National Identity Card (NIC)',
              child: TextField(
                controller: nicController,
                decoration: _fieldDecoration(hint: 'e.g., 199012345678'),
              ),
            );
            final phoneField = _buildLabeledField(
              label: 'Phone Number',
              child: TextField(
                controller: registerPhoneController,
                keyboardType: TextInputType.phone,
                decoration: _fieldDecoration(hint: 'e.g., 071 234 5678'),
              ),
            );
            if (sideBySide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: nicField),
                  const SizedBox(width: 16),
                  Expanded(child: phoneField),
                ],
              );
            }
            return Column(
              children: [nicField, const SizedBox(height: 18), phoneField],
            );
          },
        ),
        const SizedBox(height: 18),
        _buildLabel('Email Address'),
        const SizedBox(height: 8),
        TextField(
          controller: registerEmailController,
          keyboardType: TextInputType.emailAddress,
          decoration: _fieldDecoration(hint: 'example@domain.com'),
        ),
        const SizedBox(height: 18),
        _buildLabel('Home Address'),
        const SizedBox(height: 8),
        TextField(
          controller: addressController,
          decoration: _fieldDecoration(hint: 'Street name, City, Postal Code'),
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Checkbox(
                value: agreedToTerms,
                activeColor: maroon,
                side: const BorderSide(color: Color(0xFFD1D5DB)),
                onChanged: (value) =>
                    setState(() => agreedToTerms = value ?? false),
              ),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'I confirm that the information provided is accurate and belongs to me. I understand that false information may lead to the rejection of future service applications.',
                style: TextStyle(fontSize: 13, color: textGrey, height: 1.5),
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => isLoginTab = true),
                style: OutlinedButton.styleFrom(
                  foregroundColor: maroon,
                  side: const BorderSide(color: Color(0xFFE6BFCB)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Cancel',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: ElevatedButton(
                onPressed: _handleRegisterContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: maroon,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Continue  →',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStepBadge() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'STEP 1 OF 3',
          style: TextStyle(
            color: maroon,
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 2),
        Text(
          'Details',
          style: TextStyle(
            color: textGrey,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildIdentityBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF4FBF7),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD7ECE0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: Color(0xFF198754),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.verified_user,
              color: Colors.white,
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF4B6358),
                  height: 1.5,
                ),
                children: [
                  TextSpan(
                    text: 'IDENTITY VERIFICATION\n',
                    style: TextStyle(
                      color: Color(0xFF198754),
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                      letterSpacing: 0.4,
                    ),
                  ),
                  TextSpan(
                    text: 'Information provided will be cross-referenced with the national registry for a ',
                  ),
                  TextSpan(
                    text: 'Verified Citizen',
                    style: TextStyle(
                      color: Color(0xFF198754),
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  TextSpan(text: ' badge.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabeledField({required String label, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_buildLabel(label), const SizedBox(height: 8), child],
    );
  }

  void _handleRegisterContinue() {
    if (fullNameController.text.trim().isEmpty ||
        nicController.text.trim().isEmpty ||
        registerPhoneController.text.trim().isEmpty ||
        registerEmailController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      _showMessage('Please fill in all registration details.');
      return;
    }
    if (!agreedToTerms) {
      _showMessage('Please confirm that the information provided is accurate.');
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OtpVerificationPage(
          contact: registerPhoneController.text.trim(),
          isRegistration: true,
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE7E5E4))),
      ),
      child: Row(
        children: [
          _TabButton(
            label: 'Civilian Login',
            selected: isLoginTab,
            onTap: () => setState(() => isLoginTab = true),
          ),
          _TabButton(
            label: 'Civilian Register',
            selected: !isLoginTab,
            onTap: () => setState(() => isLoginTab = false),
          ),
        ],
      ),
    );
  }

  Widget _buildTestingModeBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F4),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFF3CBD5)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 12,
        children: [
          const SizedBox(
            width: 280,
            child: Text(
              'Testing Mode: Bypass OTP and login immediately as dummy citizen.',
              style: TextStyle(
                color: Color(0xFFBE123C),
                fontSize: 14,
                height: 1.45,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ElevatedButton.icon(
            onPressed: _goToHome,
            icon: const Icon(Icons.bolt, size: 18),
            label: const Text('Login to Portal'),
            style: ElevatedButton.styleFrom(
              backgroundColor: maroon,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              textStyle: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textDark,
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;

  const _FieldLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textDark,
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? maroon : textGrey,
              fontSize: 15,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroFeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HeroFeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
