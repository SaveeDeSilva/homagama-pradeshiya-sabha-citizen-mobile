import 'package:flutter/material.dart';

import 'appointment_request_form.dart';
import 'facility_reservations_page.dart';

const Color appointmentMaroon = Color(0xFF8C1538);
const Color appointmentBackground = Color(0xFFF8F7FA);
const Color appointmentText = Color(0xFF111827);
const Color appointmentGrey = Color(0xFF6B7280);

class AppointmentsPage extends StatefulWidget {
  final String languageCode;

  const AppointmentsPage({super.key, this.languageCode = 'en'});

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _bookingsKey = GlobalKey();

  String _selectedTab = 'overview';
  String _selectedBookingType = 'consultations';

  final List<Map<String, String>> _consultations = [
    {
      'id': 'PS-2026-0842',
      'categoryEn': 'Building Plan Approvals & Site Inspections',
      'categorySi': 'ගොඩනැගිලි සැලසුම් අනුමැතිය සහ ස්ථාන පරීක්ෂණ',
      'nameEn': 'Eng. Priyantha Bandara',
      'nameSi': 'ඉංජි. ප්‍රියන්ත බණ්ඩාර',
      'roleEn': 'Chief Planning Engineer • Planning Dept, 1st Floor',
      'roleSi': 'ප්‍රධාන සැලසුම් ඉංජිනේරු • සැලසුම් අංශය, 1 වන මහල',
      'dateEn': 'Oct 05, 2026',
      'dateSi': '2026 ඔක්තෝබර් 05',
      'timeEn': '09:30 AM - 10:30 AM',
      'timeSi': 'පෙ.ව. 09:30 - පෙ.ව. 10:30',
      'locationEn': 'Homagama North',
      'locationSi': 'හෝමාගම උතුර',
      'counter': '04',
      'documents': '3',
      'status': 'APPROVED',
      'detailEn': 'Bring the approved building plan and identity documents for the site inspection consultation.',
      'detailSi': 'ස්ථාන පරීක්ෂණ හමුව සඳහා අනුමත ගොඩනැගිලි සැලැස්ම සහ අනන්‍යතා ලේඛන රැගෙන එන්න.',
    },
    {
      'id': 'PS-2026-0850',
      'categoryEn': 'Assessment Tax & Ownership Registration',
      'categorySi': 'තක්සේරු බදු සහ හිමිකම් ලියාපදිංචිය',
      'nameEn': 'Mrs. Jayani Fernando',
      'nameSi': 'ජයනි ප්‍රනාන්දු මහත්මිය',
      'roleEn': 'Chief Revenue Officer • Finance & Revenue Division',
      'roleSi': 'ප්‍රධාන ආදායම් නිලධාරී • මුදල් හා ආදායම් අංශය',
      'dateEn': 'Oct 07, 2026',
      'dateSi': '2026 ඔක්තෝබර් 07',
      'timeEn': '02:00 PM - 03:00 PM',
      'timeSi': 'ප.ව. 02:00 - ප.ව. 03:00',
      'locationEn': 'Pitipana North',
      'locationSi': 'පිටිපන උතුර',
      'counter': '02',
      'documents': '2',
      'status': 'RESCHEDULED',
      'statusNoteEn': 'Officer assigned to an urgent court valuation session on Oct 05. Rescheduled to Oct 07 afternoon at Counter 02. Report to Counter 02 - Revenue & Assessment Taxes.',
      'statusNoteSi': 'ඔක්තෝබර් 05 දින හදිසි අධිකරණ තක්සේරු කටයුත්තක් සඳහා නිලධාරියා යොමු කර ඇත. හමුව ඔක්තෝබර් 07 පස්වරුවේ කවුන්ටරය 02 වෙත නැවත වෙන් කර ඇත. ආදායම් සහ තක්සේරු බදු කවුන්ටරය 02 වෙත පැමිණෙන්න.',
      'detailEn': 'Your consultation has been rescheduled by the officer. Please bring the property ownership documents.',
      'detailSi': 'නිලධාරියා විසින් ඔබගේ හමුව නැවත වෙන් කර ඇත. දේපළ හිමිකම් ලේඛන රැගෙන එන්න.',
    },
    {
      'id': 'PS-2026-0855',
      'categoryEn': 'Trade, Liquor & Business Licenses',
      'categorySi': 'වෙළඳ, මත්පැන් සහ ව්‍යාපාර බලපත්‍ර',
      'nameEn': 'Dr. Rohan Wickramasinghe',
      'nameSi': 'වෛද්‍ය රොහාන් වික්‍රමසිංහ',
      'roleEn': 'Supervisory Public Health Inspector • Public Health Division',
      'roleSi': 'මහජන සෞඛ්‍ය පරීක්ෂක අධීක්ෂක • මහජන සෞඛ්‍ය අංශය',
      'dateEn': 'Oct 02, 2026',
      'dateSi': '2026 ඔක්තෝබර් 02',
      'timeEn': '11:00 AM - 11:30 AM',
      'timeSi': 'පෙ.ව. 11:00 - පෙ.ව. 11:30',
      'locationEn': 'Meegoda',
      'locationSi': 'මීගොඩ',
      'counter': '05',
      'documents': '1',
      'status': 'REJECTED',
      'statusNoteEn': 'Mandatory Food Handler Medical Examination reports and Water Quality Laboratory test reports were not attached. Please attach valid certificates and resubmit.',
      'statusNoteSi': 'ආහාර පරිහරණය කරන්නන්ගේ වෛද්‍ය පරීක්ෂණ වාර්තා සහ ජල තත්ත්ව පරීක්ෂණාගාර වාර්තා අමුණා නැත. වලංගු සහතික අමුණා නැවත ඉදිරිපත් කරන්න.',
      'detailEn': 'The application was rejected because required health and water-quality documents were missing.',
      'detailSi': 'අවශ්‍ය සෞඛ්‍ය සහ ජල තත්ත්ව ලේඛන නොමැති බැවින් අයදුම්පත ප්‍රතික්ෂේප කර ඇත.',
    },
    {
      'id': 'PS-2026-0830',
      'categoryEn': 'Certificate of Conformity (COC)',
      'categorySi': 'අනුකූලතා සහතිකය (COC)',
      'nameEn': 'Mr. K. Samarasinghe',
      'nameSi': 'කේ. සමරසිංහ මහතා',
      'roleEn':
          'Senior Administrative Officer • Administration & Licensing Office',
      'roleSi': 'ජ්‍යෙෂ්ඨ පරිපාලන නිලධාරී • පරිපාලන හා බලපත්‍ර කාර්යාලය',
      'dateEn': 'Sep 28, 2026',
      'dateSi': '2026 සැප්තැම්බර් 28',
      'timeEn': '10:00 AM - 10:30 AM',
      'timeSi': 'පෙ.ව. 10:00 - පෙ.ව. 10:30',
      'locationEn': 'Katuwana',
      'locationSi': 'කටුවන',
      'counter': '03',
      'documents': '2',
      'status': 'COMPLETED',
      'statusNoteEn': 'Site inspection report verified against the approved architectural plan. COC certificate recommendation endorsed to the Council Secretary.',
      'statusNoteSi': 'අනුමත ගෘහ නිර්මාණ සැලැස්ම සමඟ ස්ථාන පරීක්ෂණ වාර්තාව තහවුරු කර ඇත. COC සහතික නිර්දේශය සභා ලේකම් වෙත යොමු කර ඇත.',
      'detailEn': 'The consultation is complete and the conformity certificate recommendation has been endorsed.',
      'detailSi': 'හමුව සම්පූර්ණ කර ඇති අතර අනුකූලතා සහතික නිර්දේශය අනුමත කර යොමු කර ඇත.',
    },
    {
      'id': 'PS-2026-0862',
      'categoryEn': 'Building Plan Approvals & Site Inspections',
      'categorySi': 'ගොඩනැගිලි සැලසුම් අනුමැතිය සහ ස්ථාන පරීක්ෂණ',
      'nameEn': 'Eng. Priyantha Bandara',
      'nameSi': 'ඉංජි. ප්‍රියන්ත බණ්ඩාර',
      'roleEn': 'Chief Planning Engineer • Planning Dept, 1st Floor',
      'roleSi': 'ප්‍රධාන සැලසුම් ඉංජිනේරු • සැලසුම් අංශය, 1 වන මහල',
      'dateEn': 'Oct 09, 2026',
      'dateSi': '2026 ඔක්තෝබර් 09',
      'timeEn': '11:30 AM - 12:00 PM',
      'timeSi': 'පෙ.ව. 11:30 - ප.ව. 12:00',
      'locationEn': 'Godagama North',
      'locationSi': 'ගොඩගම උතුර',
      'counter': '04',
      'documents': '1',
      'status': 'PENDING',
      'statusNoteEn': 'Awaiting official approval.',
      'statusNoteSi': 'නිල අනුමැතිය අපේක්ෂාවෙන් ඇත.',
      'detailEn': 'This booking is awaiting official approval.',
      'detailSi': 'මෙම වෙන්කිරීම නිල අනුමැතිය අපේක්ෂාවෙන් ඇත.',
    },
    {
      'id': 'PS-2026-0815',
      'categoryEn': 'Assessment Tax & Ownership Registration',
      'categorySi': 'තක්සේරු බදු සහ හිමිකම් ලියාපදිංචිය',
      'nameEn': 'Mrs. Jayani Fernando',
      'nameSi': 'ජයනි ප්‍රනාන්දු මහත්මිය',
      'roleEn': 'Chief Revenue Officer • Finance & Revenue Division',
      'roleSi': 'ප්‍රධාන ආදායම් නිලධාරී • මුදල් හා ආදායම් අංශය',
      'dateEn': 'Sep 20, 2026',
      'dateSi': '2026 සැප්තැම්බර් 20',
      'timeEn': '09:30 AM - 10:00 AM',
      'timeSi': 'පෙ.ව. 09:30 - පෙ.ව. 10:00',
      'locationEn': 'Homagama South',
      'locationSi': 'හෝමාගම දකුණ',
      'counter': '02',
      'documents': '1',
      'status': 'NO-SHOW',
      'detailEn': 'The applicant did not attend the scheduled consultation. Please request a new booking.',
      'detailSi': 'නියමිත හමුවට අයදුම්කරු පැමිණියේ නැත. කරුණාකර නව වෙන්කිරීමක් ඉල්ලන්න.',
    },
  ];

  final List<Map<String, String>> _facilityReservations = [
    {
      'id': 'PS-FB-2026-0014',
      'categoryEn': 'Community & Cultural Event',
      'categorySi': 'ප්‍රජා හා සංස්කෘතික උත්සවය',
      'nameEn': 'Central Town Hall & Banquet Complex',
      'nameSi': 'මධ්‍යම නගර ශාලා සහ භෝජන සංකීර්ණය',
      'roleEn': 'Annual District Youth Cultural Festival',
      'roleSi': 'වාර්ෂික දිස්ත්‍රික් තරුණ සංස්කෘතික උළෙල',
      'dateEn': 'Oct 28 - 29, 2026',
      'dateSi': '2026 ඔක්තෝබර් 28 - 29',
      'timeEn': '08:30 AM - 05:30 PM (Full Day)',
      'timeSi': 'පෙ.ව. 08:30 - ප.ව. 05:30 (සම්පූර්ණ දවස)',
      'locationEn': 'South Wing, Level 1, Homagama',
      'locationSi': 'දකුණු අංශය, 1 වන මහල, හෝමාගම',
      'amountEn': 'Rs. 50,000 Total',
      'amountSi': 'රු. 50,000 මුළු මුදල',
      'attendeesEn': '~450 Attendees',
      'attendeesSi': 'අමුත්තන් 450ක් පමණ',
      'documents': '2',
      'status': 'APPROVED',
      'paymentStatus': 'PAID',
      'detailEn': 'Reserved for the Annual District Youth Cultural Festival.',
      'detailSi': 'වාර්ෂික දිස්ත්‍රික් තරුණ සංස්කෘතික උළෙල සඳහා වෙන් කර ඇත.',
    },
    {
      'id': 'PS-FB-2026-0018',
      'categoryEn': 'Cremation & Funeral Service',
      'categorySi': 'ආදාහන හා අවමංගල්‍ය සේවාව',
      'nameEn': 'Homagama Modern Crematorium',
      'nameSi': 'හෝමාගම නවීන ආදාහනාගාරය',
      'roleEn': 'Funeral Demise & Cremation Service (Late W. Jayasuriya)',
      'roleSi': 'අභාවප්‍රාප්ත ඩබ්ලිව්. ජයසූරිය මහතාගේ අවමංගල්‍ය හා ආදාහන සේවාව',
      'dateEn': 'Oct 06, 2026',
      'dateSi': '2026 ඔක්තෝබර් 06',
      'timeEn': '03:00 PM - 05:00 PM',
      'timeSi': 'ප.ව. 03:00 - ප.ව. 05:00',
      'locationEn': 'Homagama Municipal Cemetery Grounds',
      'locationSi': 'හෝමාගම නගර සභා සුසාන භූමිය',
      'amountEn': 'Rs. 8,500 Total',
      'amountSi': 'රු. 8,500 මුළු මුදල',
      'attendeesEn': '~150 Attendees',
      'attendeesSi': 'අමුත්තන් 150ක් පමණ',
      'documents': '2',
      'status': 'PENDING',
      'statusNoteEn': 'Awaiting official approval.',
      'statusNoteSi': 'නිල අනුමැතිය අපේක්ෂාවෙන් ඇත.',
      'paymentStatus': 'PAID',
      'detailEn': 'Reservation request for a funeral and cremation service.',
      'detailSi': 'අවමංගල්‍ය සහ ආදාහන සේවාවක් සඳහා වෙන්කිරීමේ ඉල්ලීම.',
    },
    {
      'id': 'PS-FB-2026-0022',
      'categoryEn': 'Sports Tournament',
      'categorySi': 'ක්‍රීඩා තරගාවලිය',
      'nameEn': 'Homagama Public Sports Ground',
      'nameSi': 'හෝමාගම පොදු ක්‍රීඩාංගණය',
      'roleEn': 'Western Province Inter-School Cricket Championship',
      'roleSi': 'බස්නාහිර පළාත් අන්තර් පාසල් ක්‍රිකට් ශූරතාවලිය',
      'dateEn': 'Nov 02 - 03, 2026',
      'dateSi': '2026 නොවැම්බර් 02 - 03',
      'timeEn': '08:00 AM - 06:00 PM (2 Days)',
      'timeSi': 'පෙ.ව. 08:00 - ප.ව. 06:00 (දින 2ක්)',
      'locationEn': 'Hospital Road, Homagama',
      'locationSi': 'රෝහල් පාර, හෝමාගම',
      'amountEn': 'Rs. 20,000 Total',
      'amountSi': 'රු. 20,000 මුළු මුදල',
      'attendeesEn': '~800 Attendees',
      'attendeesSi': 'අමුත්තන් 800ක් පමණ',
      'documents': '2',
      'status': 'APPROVED',
      'paymentStatus': 'PAID',
      'detailEn': 'Reserved for the Western Province Inter-School Cricket Championship.',
      'detailSi':
          'බස්නාහිර පළාත් අන්තර් පාසල් ක්‍රිකට් ශූරතාවලිය සඳහා වෙන් කර ඇත.',
    },
    {
      'id': 'PS-FB-2026-0025',
      'categoryEn': 'Community Welfare Service',
      'categorySi': 'ප්‍රජා සුබසාධන සේවාව',
      'nameEn': 'Water Bowser Rental (6000L)',
      'nameSi': 'ජල බවුසරය කුලියට දීම (6000L)',
      'roleEn': 'Community Poson Poya Dansala Water Supply',
      'roleSi': 'ප්‍රජා පොසොන් පොහොය දන්සල සඳහා ජල සැපයුම',
      'dateEn': 'Oct 14, 2026',
      'dateSi': '2026 ඔක්තෝබර් 14',
      'timeEn': '07:00 AM - 09:00 AM',
      'timeSi': 'පෙ.ව. 07:00 - පෙ.ව. 09:00',
      'locationEn': 'Water Supply & Engineering Yard',
      'locationSi': 'ජල සැපයුම් හා ඉංජිනේරු අංගනය',
      'amountEn': 'Rs. 4,500 Total',
      'amountSi': 'රු. 4,500 මුළු මුදල',
      'attendeesEn': '~600 Attendees',
      'attendeesSi': 'අමුත්තන් 600ක් පමණ',
      'documents': '1',
      'status': 'APPROVED',
      'paymentStatus': 'PAID',
      'detailEn': 'Water bowser reserved for the community Poson Poya dansala.',
      'detailSi': 'ප්‍රජා පොසොන් පොහොය දන්සල සඳහා ජල බවුසරය වෙන් කර ඇත.',
    },
  ];

  bool get _isSinhala => widget.languageCode == 'si';

  String _text(String english, String sinhala) =>
      _isSinhala ? sinhala : english;

  @override
  void dispose() {
    _scrollController.dispose();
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
      (key: 'overview', label: _text('Overview', 'සාරාංශය')),
      (key: 'my', label: _text('My Bookings', 'මගේ වෙන්කිරීම්')),
      (
        key: 'appointment',
        label: _text('Book Appointment', 'හමුවීමක් වෙන්කරවා ගන්න'),
      ),
      (
        key: 'facility',
        label: _text('Reserve Facility', 'පහසුකමක් වෙන්කරවා ගන්න'),
      ),
    ];

    return Container(
      color: Colors.white,
      height: 54,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: tabs.map((tab) {
            final selected = _selectedTab == tab.key;
            return InkWell(
              onTap: () => _selectTab(tab.key),
              child: Container(
                height: 54,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: selected ? appointmentMaroon : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Text(
                  tab.label,
                  style: TextStyle(
                    color: selected ? appointmentMaroon : appointmentGrey,
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildHero() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(13),
      child: SizedBox(
        width: double.infinity,
        height: 160,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/hero.png', fit: BoxFit.cover),
            Container(color: Colors.black.withValues(alpha: 0.55)),
            Positioned(
              left: 18,
              right: 18,
              bottom: 17,
              child: Text(
                _text(
                  'Citizen Appointments & Public Facility Reservations',
                  'පුරවැසි හමුවීම් සහ පොදු පහසුකම් වෙන්කරවා ගැනීම',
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
                  color: appointmentMaroon.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: appointmentMaroon, size: 20),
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
              color: appointmentText,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            description,
            style: const TextStyle(
              color: appointmentGrey,
              fontSize: 11,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 6),
          TextButton(
            onPressed: onAction,
            child: Text(
              actionLabel,
              style: const TextStyle(
                color: appointmentMaroon,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingsSection() {
    return Container(
      key: _bookingsKey,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
                    'Upcoming Bookings & Reservations',
                    'ඉදිරි හමුවීම් සහ වෙන්කිරීම්',
                  ),
                  style: const TextStyle(
                    color: appointmentText,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => _selectTab('my'),
                child: Text(
                  _text('View All', 'සියල්ල බලන්න'),
                  style: const TextStyle(
                    color: appointmentMaroon,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 22),
            decoration: BoxDecoration(
              color: const Color(0xFFFCFCFD),
              border: Border.all(
                color: const Color(0xFFE7E9ED),
                style: BorderStyle.solid,
              ),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              _text(
                'No upcoming bookings. Get started by booking an appointment or facility.',
                'ඉදිරි වෙන්කිරීම් නොමැත. හමුවීමක් හෝ පහසුකමක් වෙන්කරවා ගැනීමෙන් ආරම්භ කරන්න.',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: appointmentGrey,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _bookingValue(Map<String, String> booking, String field) =>
      booking['$field${_isSinhala ? 'Si' : 'En'}'] ?? '';

  String _statusLabel(String status) {
    switch (status) {
      case 'APPROVED':
        return _text('Approved', 'අනුමතයි');
      case 'RESCHEDULED':
        return _text('Rescheduled', 'නැවත වේලාවක් නියම කර ඇත');
      case 'REJECTED':
        return _text('Rejected', 'ප්‍රතික්ෂේපිතයි');
      case 'COMPLETED':
        return _text('Completed', 'සම්පූර්ණයි');
      case 'PENDING':
        return _text('Pending', 'අපේක්ෂාවෙන්');
      case 'NO-SHOW':
        return _text('No-show', 'පැමිණ නැත');
      default:
        return status;
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'APPROVED':
        return const Color(0xFF16834A);
      case 'RESCHEDULED':
        return const Color(0xFF2266A8);
      case 'REJECTED':
        return const Color(0xFFB42318);
      case 'COMPLETED':
        return const Color(0xFF6D45A6);
      case 'PENDING':
        return const Color(0xFFB26A00);
      default:
        return appointmentGrey;
    }
  }

  void _showActionNotice(String english, String sinhala) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          _text('Booking information', 'වෙන්කිරීම පිළිබඳ තොරතුරු'),
          style: const TextStyle(
            color: appointmentMaroon,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(_text(english, sinhala)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(_text('Close', 'වසන්න')),
          ),
        ],
      ),
    );
  }

  void _showBookingDetails(Map<String, String> booking) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          _bookingValue(booking, 'category'),
          style: const TextStyle(
            color: appointmentMaroon,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${_text('Reference', 'යොමු අංකය')}: ${booking['id']}'),
              const SizedBox(height: 8),
              Text(
                '${_text('Status', 'තත්ත්වය')}: ${_statusLabel(booking['status'] ?? '')}',
              ),
              if (booking['paymentStatus'] != null) ...[
                const SizedBox(height: 8),
                Text(
                  '${_text('Payment', 'ගෙවීම')}: ${_text('Paid', 'ගෙවා ඇත')}',
                ),
                Text(
                  '${_text('Total', 'මුළු මුදල')}: ${_bookingValue(booking, 'amount')}',
                ),
                Text(
                  '${_text('Attendance', 'සහභාගීවන්නන්')}: ${_bookingValue(booking, 'attendees')}',
                ),
              ],
              const SizedBox(height: 8),
              Text(
                '${_text('Date', 'දිනය')}: ${_bookingValue(booking, 'date')}',
              ),
              Text(
                '${_text('Time', 'වේලාව')}: ${_bookingValue(booking, 'time')}',
              ),
              Text(
                '${_text('Location', 'ස්ථානය')}: ${_bookingValue(booking, 'location')}',
              ),
              const SizedBox(height: 12),
              Text(_bookingValue(booking, 'detail')),
            ],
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

  Widget _bookingMetadata(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: appointmentGrey),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: 11, color: appointmentGrey),
          ),
        ),
      ],
    );
  }

  Widget _buildBookingCard(
    Map<String, String> booking, {
    required bool isFacility,
  }) {
    final status = booking['status'] ?? '';
    final color = _statusColor(status);
    final statusNote = _bookingValue(booking, 'statusNote');

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(13, 12, 13, 10),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F4F6),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    booking['id'] ?? '',
                    style: const TextStyle(
                      color: appointmentText,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _bookingValue(booking, 'category'),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: appointmentText,
                    ),
                  ),
                ),
                const SizedBox(width: 7),
                if (booking['paymentStatus'] == 'PAID') ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16834A).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _text('PAID', 'ගෙවා ඇත'),
                      style: const TextStyle(
                        color: Color(0xFF16834A),
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                ],
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _statusLabel(status),
                    style: TextStyle(
                      color: color,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFEEF0F2)),
          Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 19,
                      backgroundColor: appointmentMaroon.withValues(
                        alpha: 0.08,
                      ),
                      child: Icon(
                        isFacility
                            ? Icons.apartment_outlined
                            : Icons.person_outline,
                        color: appointmentMaroon,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _bookingValue(booking, 'name'),
                            style: const TextStyle(
                              color: appointmentText,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _bookingValue(booking, 'role'),
                            style: const TextStyle(
                              color: appointmentGrey,
                              fontSize: 10,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 7),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          isFacility
                              ? _bookingValue(booking, 'amount')
                              : '${_text('Counter', 'කවුන්ටරය')} ${booking['counter'] ?? ''}',
                          style: const TextStyle(
                            color: appointmentMaroon,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () => _showBookingDetails(booking),
                          style: TextButton.styleFrom(
                            minimumSize: Size.zero,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 3,
                              vertical: 5,
                            ),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            _text('Details', 'විස්තර'),
                            style: const TextStyle(
                              color: appointmentMaroon,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 14,
                  runSpacing: 8,
                  children: [
                    _bookingMetadata(
                      Icons.calendar_today_outlined,
                      _bookingValue(booking, 'date'),
                    ),
                    _bookingMetadata(
                      Icons.access_time,
                      _bookingValue(booking, 'time'),
                    ),
                    _bookingMetadata(
                      Icons.location_on_outlined,
                      _bookingValue(booking, 'location'),
                    ),
                    if (isFacility)
                      _bookingMetadata(
                        Icons.groups_outlined,
                        _bookingValue(booking, 'attendees'),
                      ),
                  ],
                ),
                const SizedBox(height: 9),
                Row(
                  children: [
                    const Icon(
                      Icons.attach_file,
                      size: 14,
                      color: appointmentGrey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _isSinhala
                          ? 'තහවුරු කිරීමේ ලේඛන ${booking['documents']}ක් අමුණා ඇත'
                          : '${booking['documents']} verification documents attached',
                      style: const TextStyle(
                        color: appointmentGrey,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (statusNote.isNotEmpty ||
              status == 'PENDING' ||
              status == 'COMPLETED' ||
              status == 'RESCHEDULED')
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(13, 10, 13, 9),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.045),
                border: const Border(top: BorderSide(color: Color(0xFFEEF0F2))),
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(12),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (statusNote.isNotEmpty)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          status == 'REJECTED'
                              ? Icons.error_outline
                              : status == 'COMPLETED'
                              ? Icons.check_circle_outline
                              : Icons.info_outline,
                          color: color,
                          size: 16,
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            statusNote,
                            style: TextStyle(
                              color: color,
                              fontSize: 10,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  if (status == 'PENDING' ||
                      status == 'COMPLETED' ||
                      status == 'RESCHEDULED') ...[
                    const SizedBox(height: 7),
                    Wrap(
                      spacing: 8,
                      children: [
                        if (status == 'PENDING') ...[
                          TextButton.icon(
                            onPressed: () => _showActionNotice(
                              'A draft slip is not available for download yet.',
                              'කෙටුම්පත් පත්‍රිකාව තවම බාගත කිරීමට ලබාගත නොහැක.',
                            ),
                            icon: const Icon(Icons.download_outlined, size: 14),
                            label: Text(
                              _text('Draft Slip', 'කෙටුම්පත් පත්‍රිකාව'),
                            ),
                          ),
                          TextButton(
                            onPressed: () => _showActionNotice(
                              'Cancellation is not connected yet. Please contact the council office.',
                              'අවලංගු කිරීමේ පහසුකම තවම සක්‍රීය කර නැත. කරුණාකර සභා කාර්යාලය අමතන්න.',
                            ),
                            child: Text(_text('Cancel', 'අවලංගු කරන්න')),
                          ),
                        ],
                        if (status == 'COMPLETED' || status == 'RESCHEDULED')
                          TextButton.icon(
                            onPressed: () => _showActionNotice(
                              'Slip downloads are not available yet.',
                              'පත්‍රිකා බාගත කිරීම තවම ලබාගත නොහැක.',
                            ),
                            icon: const Icon(Icons.download_outlined, size: 14),
                            label: Text(
                              status == 'RESCHEDULED'
                                  ? _text(
                                      'Download Updated Slip',
                                      'යාවත්කාලීන පත්‍රිකාව බාගත කරන්න',
                                    )
                                  : _text(
                                      'Download Slip',
                                      'පත්‍රිකාව බාගත කරන්න',
                                    ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBookingTypeTabs() {
    final tabs = [
      (
        key: 'consultations',
        label: _text('Officer Consultations', 'නිලධාරී හමුවීම්'),
        count: _consultations.length,
      ),
      (
        key: 'facilities',
        label: _text('Facility Reservations', 'පහසුකම් වෙන්කිරීම්'),
        count: _facilityReservations.length,
      ),
    ];

    return Container(
      margin: const EdgeInsets.only(top: 18, bottom: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Row(
        children: tabs.map((tab) {
          final selected = _selectedBookingType == tab.key;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() => _selectedBookingType = tab.key),
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 11, 8, 12),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: selected ? appointmentMaroon : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Text(
                  '${tab.label} (${tab.count})',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected ? appointmentMaroon : appointmentGrey,
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMyBookings() {
    final isFacility = _selectedBookingType == 'facilities';
    final bookings = isFacility ? _facilityReservations : _consultations;

    return Column(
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
                      'My Bookings & Tracking Passes',
                      'මගේ වෙන්කිරීම් සහ ලුහුබැඳීමේ අවසරපත්',
                    ),
                    style: const TextStyle(
                      color: appointmentText,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _text(
                      'Track your requests, review officer updates and access booking slips.',
                      'ඔබගේ ඉල්ලීම්වල තත්ත්වය සහ නිලධාරී යාවත්කාලීන කිරීම් පරීක්ෂා කරන්න.',
                    ),
                    style: const TextStyle(
                      color: appointmentGrey,
                      fontSize: 12,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            FilledButton.icon(
              onPressed: () =>
                  _selectTab(isFacility ? 'facility' : 'appointment'),
              style: FilledButton.styleFrom(
                backgroundColor: appointmentMaroon,
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 10,
                ),
              ),
              icon: const Icon(Icons.add, size: 16),
              label: Text(
                _text('New Booking', 'නව වෙන්කිරීමක්'),
                style: const TextStyle(fontSize: 11),
              ),
            ),
          ],
        ),
        _buildBookingTypeTabs(),
        if (bookings.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 28),
            child: Center(
              child: Text(
                _text('No bookings found.', 'වෙන්කිරීම් හමු නොවීය.'),
                style: const TextStyle(color: appointmentGrey),
              ),
            ),
          )
        else
          for (final booking in bookings)
            _buildBookingCard(booking, isFacility: isFacility),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appointmentBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: appointmentText,
        elevation: 0,
        title: Text(
          _text('Appointments & Reservations', 'හමුවීම් සහ වෙන්කිරීම්'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          _buildTabs(),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.all(18),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120),
                  child: _selectedTab == 'my'
                      ? _buildMyBookings()
                      : _selectedTab == 'appointment'
                      ? AppointmentRequestForm(
                          languageCode: widget.languageCode,
                        )
                      : _selectedTab == 'facility'
                      ? FacilityReservationsPage(
                          languageCode: widget.languageCode,
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildHero(),
                            const SizedBox(height: 22),
                            Text(
                              _text('Quick Services', 'ඉක්මන් සේවා'),
                              style: const TextStyle(
                                color: appointmentText,
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final cards = [
                                  _quickServiceCard(
                                    icon: Icons.calendar_month_outlined,
                                    title: _text(
                                      'Book Appointment',
                                      'හමුවීමක් වෙන්කරවා ගන්න',
                                    ),
                                    description: _text(
                                      'Schedule time with the Chairman or departmental officers.',
                                      'සභාපතිවරයා හෝ අංශ නිලධාරීන් සමඟ හමුවීමට වේලාවක් වෙන්කරවා ගන්න.',
                                    ),
                                    headerActionLabel: _text(
                                      'View Availability',
                                      'ලබාගත හැකි වේලාවන් බලන්න',
                                    ),
                                    onHeaderAction: () =>
                                        _selectTab('appointment'),
                                    actionLabel: _text(
                                      'Get Started →',
                                      'ආරම්භ කරන්න →',
                                    ),
                                    onAction: () => _selectTab('appointment'),
                                  ),
                                  _quickServiceCard(
                                    icon: Icons.apartment_outlined,
                                    title: _text(
                                      'Reserve Facility',
                                      'පහසුකමක් වෙන්කරවා ගන්න',
                                    ),
                                    description: _text(
                                      'Book community halls, grounds, or council equipment.',
                                      'ප්‍රජා ශාලා, ක්‍රීඩාංගණ හෝ සභා උපකරණ වෙන්කරවා ගන්න.',
                                    ),
                                    actionLabel: _text(
                                      'Reserve Now →',
                                      'දැන් වෙන්කරවා ගන්න →',
                                    ),
                                    onAction: () => _selectTab('facility'),
                                  ),
                                  _quickServiceCard(
                                    icon: Icons.assignment_outlined,
                                    title: _text(
                                      'My Bookings',
                                      'මගේ වෙන්කිරීම්',
                                    ),
                                    description: _text(
                                      'Check your booking appointments and reservations.',
                                      'ඔබගේ හමුවීම් සහ වෙන්කිරීම් පරීක්ෂා කරන්න.',
                                    ),
                                    actionLabel: _text(
                                      'View Bookings →',
                                      'වෙන්කිරීම් බලන්න →',
                                    ),
                                    onAction: () => _selectTab('my'),
                                  ),
                                ];

                                if (constraints.maxWidth >= 760) {
                                  return Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      for (
                                        var index = 0;
                                        index < cards.length;
                                        index++
                                      )
                                        Expanded(
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                              right: index == cards.length - 1
                                                  ? 0
                                                  : 12,
                                            ),
                                            child: cards[index],
                                          ),
                                        ),
                                    ],
                                  );
                                }

                                return Column(
                                  children: [
                                    for (final card in cards) ...[
                                      card,
                                      if (card != cards.last)
                                        const SizedBox(height: 12),
                                    ],
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 22),
                            _buildBookingsSection(),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
