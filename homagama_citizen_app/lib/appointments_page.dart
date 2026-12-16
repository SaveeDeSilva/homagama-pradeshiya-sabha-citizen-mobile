import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import 'appointment_request_form.dart';
import 'facility_reservations_page.dart';
import 'main.dart' as portal;

const Color appointmentMaroon = Color(0xFF8C1538);
const Color appointmentBackground = Color(0xFFF8F7FA);
const Color appointmentText = Color(0xFF111827);
const Color appointmentGrey = Color(0xFF6B7280);

class AppointmentsPage extends StatefulWidget {
  final String languageCode;
  final bool openMyBookings;

  const AppointmentsPage({
    super.key,
    this.languageCode = 'en',
    this.openMyBookings = false,
  });

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  final ScrollController _scrollController = ScrollController();
  final ScrollController _dossierScrollController = ScrollController();
  final GlobalKey _bookingsKey = GlobalKey();

  String _selectedTab = 'overview';
  String _selectedBookingType = 'consultations';

  @override
  void initState() {
    super.initState();
    if (widget.openMyBookings) _selectedTab = 'my';
  }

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
      'citizenNameEn': 'Sunil Jayaratne',
      'citizenNameSi': 'සුනිල් ජයරත්න',
      'citizenNic': '198421456789',
      'citizenMobile': '0771234567',
      'divisionEn': 'Homagama North',
      'divisionSi': 'හෝමාගම උතුර',
      'dossierOfficeEn': 'Counter 04 - Planning & Building Approvals',
      'dossierOfficeSi': 'කවුන්ටරය 04 - සැලසුම් හා ගොඩනැගිලි අනුමත කිරීම්',
      'auditDate': '2026-10-01 at 11:15 AM',
      'auditNoteEn': 'Initial digital application verified. Preliminary building boundary check passed.',
      'auditNoteSi': 'මූලික ඩිජිටල් අයදුම්පත තහවුරු කර ඇත. ගොඩනැගිලි මායිම් පිළිබඳ මූලික පරීක්ෂාව සමත් විය.',
      'verificationDocument1': 'Survey_Plan_Hom...',
      'verificationSize1': '2.4 MB',
      'verificationDocument2': 'Architectural_Dra...',
      'verificationSize2': '4.8 MB',
      'verificationDocument3': 'NIC_Front_Back.jpg',
      'verificationSize3': '320 KB',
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
      'citizenNameEn': 'Dhammika Silva',
      'citizenNameSi': 'ධම්මික සිල්වා',
      'citizenNic': '197512345678',
      'citizenMobile': '0769876543',
      'divisionEn': 'Pitipana North',
      'divisionSi': 'පිටිපන උතුර',
      'dossierOfficeEn': 'Counter 02 - Revenue & Assessment Taxes',
      'dossierOfficeSi': 'කවුන්ටරය 02 - ආදායම් හා තක්සේරු බදු',
      'auditDate': '2026-10-03 at 09:00 AM',
      'auditNoteEn': 'Slot shifted to Wednesday Oct 07. Citizen notified via portal token.',
      'auditNoteSi': 'ඔක්තෝබර් 07 බදාදා දිනයට වේලාව වෙනස් කරන ලදී. ද්වාර ටෝකනය හරහා පුරවැසියාට දැනුම් දෙන ලදී.',
      'verificationDocument1': 'Title_Deed_Copy.pdf',
      'verificationSize1': '3.1 MB',
      'verificationDocument2': 'Previous_Tax_Rec...',
      'verificationSize2': '450 KB',
      'timelineStep3En': '3. Rescheduled by Reviewing Officer',
      'timelineStep3Si':
          '3. සමාලෝචන නිලධාරියා විසින් නැවත වේලාවක් නියම කරන ලදී',
      'timelineStep3DescriptionEn': 'Officer assigned to an urgent court valuation session on morning of Oct 05. Rescheduled to Oct 07 afternoon at Counter 02.',
      'timelineStep3DescriptionSi': 'ඔක්තෝබර් 05 උදෑසන හදිසි අධිකරණ තක්සේරු කටයුත්තකට නිලධාරියා යොමු කරන ලදී. ඔක්තෝබර් 07 පස්වරුවේ කවුන්ටරය 02 වෙත නැවත වේලාවක් නියම කරන ලදී.',
      'timelineStep4DescriptionEn': 'Pending session fulfilment.',
      'timelineStep4DescriptionSi': 'හමුව පැවැත්වීම අපේක්ෂාවෙන්.',
      'status': 'RESCHEDULED',
      'statusNoteEn': 'Rescheduled by Officer: Officer assigned to an urgent court valuation session on Oct 05. Rescheduled to Oct 07 afternoon at Counter 02. Report to Counter 02 - Revenue & Assessment Taxes.',
      'statusNoteSi': 'නිලධාරියා විසින් නැවත වේලාවක් නියම කර ඇත: ඔක්තෝබර් 05 දින හදිසි අධිකරණ තක්සේරු කටයුත්තක් සඳහා නිලධාරියා යොමු කර ඇත. හමුව ඔක්තෝබර් 07 පස්වරුවේ කවුන්ටරය 02 වෙත නැවත වෙන් කර ඇත.',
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
      'citizenNameEn': 'Kasun Abeyratne',
      'citizenNameSi': 'කසුන් අබේරත්න',
      'citizenNic': '198856789012',
      'citizenMobile': '0723456789',
      'divisionEn': 'Meegoda',
      'divisionSi': 'මීගොඩ',
      'dossierOfficeEn': 'Counter 05 - Public Health & Sanitation',
      'dossierOfficeSi': 'කවුන්ටරය 05 - මහජන සෞඛ්‍ය හා සනීපාරක්ෂාව',
      'auditDate': '2026-10-02 at 04:10 PM',
      'auditNoteEn': 'Health compliance criteria not fulfilled. Rejection logged in staff portal.',
      'auditNoteSi': 'සෞඛ්‍ය අනුකූලතා නිර්ණායක සපුරා නොමැත. ප්‍රතික්ෂේප කිරීම කාර්ය මණ්ඩල ද්වාරයේ සටහන් කරන ලදී.',
      'verificationDocument1': 'Business_Registra...',
      'verificationSize1': '780 KB',
      'rejectionNoticeEn': 'Mandatory Food Handler Medical Examination reports and Water Quality Laboratory test reports were not attached. Please attach valid certificates and re-submit.',
      'rejectionNoticeSi': 'ආහාර පරිහරණය කරන්නන්ගේ අනිවාර්ය වෛද්‍ය පරීක්ෂණ වාර්තා සහ ජල තත්ත්ව පරීක්ෂණාගාර වාර්තා අමුණා නොමැත. වලංගු සහතික අමුණා නැවත ඉදිරිපත් කරන්න.',
      'timelineStep3En': '3. Application Rejected',
      'timelineStep3Si': '3. අයදුම්පත ප්‍රතික්ෂේප කරන ලදී',
      'timelineStep3DescriptionEn': 'Mandatory Food Handler Medical Examination reports and Water Quality Laboratory test reports were not attached. Please attach valid certificates and re-submit.',
      'timelineStep3DescriptionSi': 'ආහාර පරිහරණය කරන්නන්ගේ අනිවාර්ය වෛද්‍ය පරීක්ෂණ වාර්තා සහ ජල තත්ත්ව පරීක්ෂණාගාර වාර්තා අමුණා නොමැත. වලංගු සහතික අමුණා නැවත ඉදිරිපත් කරන්න.',
      'timelineStep4DescriptionEn': 'Pending session fulfilment.',
      'timelineStep4DescriptionSi': 'හමුව පැවැත්වීම අපේක්ෂාවෙන්.',
      'status': 'REJECTED',
      'statusNoteEn': 'Rejection Reason: Mandatory Food Handler Medical Examination reports and Water Quality Laboratory test reports were not attached. Please attach valid certificates and re-submit.',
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
      'citizenNameEn': 'Chaminda Rathnayake',
      'citizenNameSi': 'චමින්ද රත්නායක',
      'citizenNic': '198124567890',
      'citizenMobile': '0718899001',
      'divisionEn': 'Katuwana',
      'divisionSi': 'කටුවන',
      'dossierOfficeEn': 'Counter 03 - Business & Trade Licenses',
      'dossierOfficeSi': 'කවුන්ටරය 03 - ව්‍යාපාර හා වෙළඳ බලපත්‍ර',
      'auditDate': '2026-09-28 at 10:45 AM',
      'auditNoteEn': 'All prerequisites satisfied. Citizen collected approved file at Counter 03.',
      'auditNoteSi': 'සියලු පූර්ව අවශ්‍යතා සපුරා ඇත. පුරවැසියා අනුමත ගොනුව කවුන්ටරය 03 වෙතින් ලබා ගත්තේය.',
      'verificationDocument1': 'Approved_Plan_Dr...',
      'verificationSize1': '3.8 MB',
      'verificationDocument2': 'Site_Engineer_Cle...',
      'verificationSize2': '920 KB',
      'completionNoticeEn': 'Site inspection report verified against approved architectural plan. COC certificate recommendation endorsed to Council Secretary.',
      'completionNoticeSi': 'අනුමත ගෘහ නිර්මාණ සැලැස්මට අනුව ස්ථාන පරීක්ෂණ වාර්තාව තහවුරු කරන ලදී. COC සහතික නිර්දේශය සභා ලේකම් වෙත අනුමැතිය සඳහා යොමු කරන ලදී.',
      'timelineStep4En': '4. Consultation / Event Concluded',
      'timelineStep4Si': '4. හමුව / කාර්යය අවසන් කරන ලදී',
      'timelineStep4DescriptionEn': 'Site inspection report verified against approved architectural plan. COC certificate recommendation endorsed to Council Secretary.',
      'timelineStep4DescriptionSi': 'අනුමත ගෘහ නිර්මාණ සැලැස්මට අනුව ස්ථාන පරීක්ෂණ වාර්තාව තහවුරු කරන ලදී. COC සහතික නිර්දේශය සභා ලේකම් වෙත අනුමැතිය සඳහා යොමු කරන ලදී.',
      'status': 'COMPLETED',
      'statusNoteEn': 'Concluded: Site inspection report verified against approved architectural plan. COC certificate recommendation endorsed to the Council Secretary.',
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
      'citizenNameEn': 'Manoja Wickramaratne',
      'citizenNameSi': 'මනෝජා වික්‍රමරත්න',
      'citizenNic': '199267890123',
      'citizenMobile': '0761234987',
      'divisionEn': 'Godagama North',
      'divisionSi': 'ගොඩගම උතුර',
      'dossierOfficeEn': 'Counter 04 - Planning & Building Approvals',
      'dossierOfficeSi': 'කවුන්ටරය 04 - සැලසුම් හා ගොඩනැගිලි අනුමත කිරීම්',
      'auditActorEn': 'Citizen Gateway Portal',
      'auditActorSi': 'පුරවැසි ද්වාරය',
      'auditDate': '2026-10-04 at 04:50 PM',
      'auditNoteEn': 'Consultation request logged into planning queue.',
      'auditNoteSi': 'හමුව සඳහා වූ ඉල්ලීම සැලසුම් පෝලිමට ඇතුළත් කරන ලදී.',
      'verificationDocument1': 'Land_Subdivision_...',
      'verificationSize1': '1.9 MB',
      'timelineStep3En': '3. Awaiting Review Decision',
      'timelineStep3Si': '3. සමාලෝචන තීරණය අපේක්ෂාවෙන්',
      'timelineStep3DescriptionEn':
          'Officer is currently reviewing agenda and schedule.',
      'timelineStep3DescriptionSi':
          'නිලධාරියා මේ වන විට න්‍යාය පත්‍රය සහ කාලසටහන සමාලෝචනය කරමින් සිටී.',
      'timelineStep4DescriptionEn': 'Pending session fulfilment.',
      'timelineStep4DescriptionSi': 'හමුව පැවැත්වීම අපේක්ෂාවෙන්.',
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
      'citizenNameEn': 'Lalith Samarasinghe',
      'citizenNameSi': 'ලලිත් සමරසිංහ',
      'citizenNic': '197023456789',
      'citizenMobile': '0779988776',
      'divisionEn': 'Homagama South',
      'divisionSi': 'හෝමාගම දකුණ',
      'dossierOfficeEn': 'Counter 02 - Revenue & Assessment Taxes',
      'dossierOfficeSi': 'කවුන්ටරය 02 - ආදායම් හා තක්සේරු බදු',
      'auditDate': '2026-09-20 at 10:15 AM',
      'auditNoteEn': 'Token called 3 times at Counter 02. No citizen response.',
      'auditNoteSi': 'කවුන්ටරය 02 හිදී ටෝකනය 3 වරක් කැඳවූ නමුත් පුරවැසියා ප්‍රතිචාර දැක්වූයේ නැත.',
      'verificationDocument1': 'Tax_Notice_2025_...',
      'verificationSize1': '510 KB',
      'timelineStep3En': '3. Awaiting Review Decision',
      'timelineStep3Si': '3. සමාලෝචන තීරණය අපේක්ෂාවෙන්',
      'timelineStep3DescriptionEn':
          'Officer is currently reviewing agenda and schedule.',
      'timelineStep3DescriptionSi':
          'නිලධාරියා මේ වන විට න්‍යාය පත්‍රය සහ කාලසටහන සමාලෝචනය කරමින් සිටී.',
      'timelineStep4DescriptionEn': 'Pending session fulfilment.',
      'timelineStep4DescriptionSi': 'හමුව පැවැත්වීම අපේක්ෂාවෙන්.',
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
      'dossierType': 'facility',
      'citizenNameEn': 'Nadeeka Perera',
      'citizenNameSi': 'නදීකා පෙරේරා',
      'citizenNic': '199071234567',
      'citizenMobile': '0714567890',
      'divisionEn': 'Homagama Jurisdiction',
      'divisionSi': 'හෝමාගම බල ප්‍රදේශය',
      'facilityLocationEn': 'South Wing, Level 1, Homagama',
      'facilityLocationSi': 'දකුණු අංශය, 1 වන මහල, හෝමාගම',
      'rentalTariffEn': 'Rs. 35,000',
      'rentalTariffSi': 'රු. 35,000',
      'refundableDepositEn': 'Rs. 15,000',
      'refundableDepositSi': 'රු. 15,000',
      'settlementStatusEn': '✓ PAID (Reconciled)',
      'settlementStatusSi': '✓ ගෙවා ඇත (සැසඳූ)',
      'auditActorEn': 'Facility Reservations Office',
      'auditActorSi': 'පහසුකම් වෙන්කිරීමේ කාර්යාලය',
      'auditDate': '2026-10-25 at 02:15 PM',
      'auditNoteEn': 'Venue allocation confirmed and payment reconciled for the scheduled event.',
      'auditNoteSi': 'නියමිත උත්සවය සඳහා ස්ථාන වෙන්කිරීම තහවුරු කර ගෙවීම සැසඳූ බව තහවුරු කරන ලදී.',
      'verificationDocument1': 'Event_Proposal.pdf',
      'verificationSize1': '2.1 MB',
      'verificationDocument2': 'Venue_Layout_Plan.pdf',
      'verificationSize2': '1.4 MB',
      'timelineStep2DescriptionEn':
          'Facility availability verified at South Wing, Level 1, Homagama.',
      'timelineStep2DescriptionSi':
          'දකුණු අංශයේ, 1 වන මහලේ, හෝමාගම පහසුකම ලබාගත හැකි බව තහවුරු කරන ලදී.',
      'timelineStep4DescriptionEn':
          'Pass active. Please visit assigned counter at scheduled time.',
      'timelineStep4DescriptionSi': 'අවසර පත්‍රය සක්‍රියයි. නියමිත වේලාවට වෙන් කළ කවුන්ටරය වෙත පැමිණෙන්න.',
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
      'dossierType': 'facility',
      'citizenNameEn': 'Nadeeka Perera',
      'citizenNameSi': 'නදීකා පෙරේරා',
      'citizenNic': '199071234567',
      'citizenMobile': '0714567890',
      'divisionEn': 'Homagama',
      'divisionSi': 'හෝමාගම',
      'facilityLocationEn': 'Homagama Municipal Cemetery Grounds',
      'facilityLocationSi': 'හෝමාගම නගර සභා සුසාන භූමිය',
      'rentalTariffEn': 'Rs. 8,500',
      'rentalTariffSi': 'රු. 8,500',
      'refundableDepositEn': 'Rs. 0',
      'refundableDepositSi': 'රු. 0',
      'settlementStatusEn': '✓ PAID (Reconciled)',
      'settlementStatusSi': '✓ ගෙවා ඇත (සැසඳූ)',
      'auditActorEn': 'Public Health Department',
      'auditActorSi': 'මහජන සෞඛ්‍ය දෙපාර්තමේන්තුව',
      'auditDate': '2026-10-04 at 10:20 AM',
      'auditNoteEn': 'Coroner report received. Waiting for final verification of Registrar seal.',
      'auditNoteSi': 'හදිසි මරණ පරීක්ෂක වාර්තාව ලැබී ඇත. රෙජිස්ට්‍රාර් මුද්‍රාවේ අවසන් තහවුරු කිරීම අපේක්ෂාවෙන් ඇත.',
      'verificationDocument1': 'Death_Certificate_...',
      'verificationSize1': '640 KB',
      'verificationDocument2': 'Disposal_Permit_Si...',
      'verificationSize2': '510 KB',
      'timelineStep2DescriptionEn': 'Facility availability verified at Homagama Municipal Cemetery Grounds.',
      'timelineStep2DescriptionSi':
          'හෝමාගම නගර සභා සුසාන භූමියේ පහසුකම ලබාගත හැකි බව තහවුරු කරන ලදී.',
      'timelineStep3En': '3. Awaiting Review Decision',
      'timelineStep3Si': '3. සමාලෝචන තීරණය අපේක්ෂාවෙන්',
      'timelineStep3DescriptionEn':
          'Officer is currently reviewing agenda and schedule.',
      'timelineStep3DescriptionSi':
          'නිලධාරියා මේ වන විට න්‍යාය පත්‍රය සහ කාලසටහන සමාලෝචනය කරමින් සිටී.',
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
      'dossierType': 'facility',
      'citizenNameEn': 'Nadeeka Perera',
      'citizenNameSi': 'නදීකා පෙරේරා',
      'citizenNic': '199071234567',
      'citizenMobile': '0714567890',
      'divisionEn': 'Homagama Jurisdiction',
      'divisionSi': 'හෝමාගම බල ප්‍රදේශය',
      'facilityLocationEn': 'Hospital Road, Homagama',
      'facilityLocationSi': 'රෝහල් පාර, හෝමාගම',
      'rentalTariffEn': 'Rs. 15,000',
      'rentalTariffSi': 'රු. 15,000',
      'refundableDepositEn': 'Rs. 5,000',
      'refundableDepositSi': 'රු. 5,000',
      'settlementStatusEn': '✓ PAID (Reconciled)',
      'settlementStatusSi': '✓ ගෙවා ඇත (සැසඳූ)',
      'auditActorEn': 'Sports & Recreation Officer',
      'auditActorSi': 'ක්‍රීඩා හා විනෝදාස්වාද නිලධාරී',
      'auditDate': '2026-10-03 at 03:15 PM',
      'auditNoteEn':
          'Fixture approved. Pavilion key handover on Nov 01 afternoon.',
      'auditNoteSi': 'තරග කාලසටහන අනුමත කරන ලදී. නොවැම්බර් 01 දින පස්වරුවේ මණ්ඩපයේ යතුර භාර දෙනු ලැබේ.',
      'verificationDocument1': 'Schools_Cricket_A...',
      'verificationSize1': '620 KB',
      'verificationDocument2': 'Match_Schedule_...',
      'verificationSize2': '340 KB',
      'timelineStep2DescriptionEn':
          'Facility availability verified at Hospital Road, Homagama.',
      'timelineStep2DescriptionSi':
          'රෝහල් පාර, හෝමාගම ස්ථානයේ පහසුකම ලබාගත හැකි බව තහවුරු කරන ලදී.',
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
      'dossierType': 'facility',
      'citizenNameEn': 'Ven. Dhammananda Thero',
      'citizenNameSi': 'පූජ්‍ය ධම්මානන්ද හිමි',
      'citizenNic': '196812345678',
      'citizenMobile': '0712345678',
      'divisionEn': 'Homagama Jurisdiction',
      'divisionSi': 'හෝමාගම බල ප්‍රදේශය',
      'facilityLocationEn': 'Water Supply & Engineering Yard',
      'facilityLocationSi': 'ජල සැපයුම් හා ඉංජිනේරු අංගනය',
      'rentalTariffEn': 'Rs. 4,500',
      'rentalTariffSi': 'රු. 4,500',
      'refundableDepositEn': 'Rs. 0',
      'refundableDepositSi': 'රු. 0',
      'settlementStatusEn': '✓ PAID (Reconciled)',
      'settlementStatusSi': '✓ ගෙවා ඇත (සැසඳූ)',
      'auditActorEn': 'Water Supply Superintendent',
      'auditActorSi': 'ජල සැපයුම් අධිකාරී',
      'auditDate': '2026-10-03 at 11:00 AM',
      'auditNoteEn': 'Vehicle #WP-NB-4512 assigned with driver K. Silva.',
      'auditNoteSi': 'රියදුරු කේ. සිල්වා සමඟ #WP-NB-4512 වාහනය වෙන් කරන ලදී.',
      'verificationDocument1': 'Temple_Committe...',
      'verificationSize1': '410 KB',
      'timelineStep2DescriptionEn':
          'Facility availability verified at Water Supply & Engineering Yard.',
      'timelineStep2DescriptionSi':
          'ජල සැපයුම් හා ඉංජිනේරු අංගනයේ පහසුකම ලබාගත හැකි බව තහවුරු කරන ලදී.',
      'timelineStep4DescriptionEn':
          'Pass active. Please visit assigned counter at scheduled time.',
      'timelineStep4DescriptionSi': 'අවසර පත්‍රය සක්‍රියයි. නියමිත වේලාවට වෙන් කළ කවුන්ටරය වෙත පැමිණෙන්න.',
      'status': 'APPROVED',
      'paymentStatus': 'PAID',
      'detailEn': 'Water bowser reserved for the community Poson Poya dansala.',
      'detailSi': 'ප්‍රජා පොසොන් පොහොය දන්සල සඳහා ජල බවුසරය වෙන් කර ඇත.',
    },
  ];

  bool get _isSinhala => widget.languageCode == 'si';
  bool get _isTamil => widget.languageCode == 'ta';

  String _text(String english, String sinhala, [String? tamil]) {
    if (_isTamil) {
      if (tamil != null) return tamil;
      const translations = <String, String>{
        'Portal Overview': 'நுழைவாயில் சுருக்கம்',
        'My Bookings': 'எனது முன்பதிவுகள்',
        'Schedule Appointment': 'நியமனம் முன்பதிவு செய்யவும்',
        'Reserve Facility': 'வசதியை முன்பதிவு செய்யவும்',
        'Citizen Appointments & Reservations':
            'குடிமக்கள் நியமனங்கள் மற்றும் முன்பதிவுகள்',
        'Quick Services': 'விரைவுச் சேவைகள்',
        'Officer Consultations': 'அதிகாரி ஆலோசனைகள்',
        'Facility Reservations': 'வசதி முன்பதிவுகள்',
        'View All': 'அனைத்தையும் காண்க',
        'Details': 'விவரங்கள்',
        'Close': 'மூடு',
        'Close Dossier': 'ஆவணத்தை மூடு',
        'Cancel': 'ரத்து செய்',
        'Approved': 'அங்கீகரிக்கப்பட்டது',
        'Rescheduled': 'மறு நேரம் ஒதுக்கப்பட்டது',
        'Rejected': 'நிராகரிக்கப்பட்டது',
        'Completed': 'முடிந்தது',
        'Pending': 'நிலுவையில்',
        'No-show': 'வரவில்லை',
        'Reference': 'குறிப்பு',
        'Status': 'நிலை',
        'Payment': 'கட்டணம்',
        'Paid': 'செலுத்தப்பட்டது',
        'Total': 'மொத்தம்',
        'Attendance': 'பங்கேற்போர்',
        'Date': 'தேதி',
        'Time': 'நேரம்',
        'Location': 'இடம்',
        'Counter': 'கவுண்டர்',
        'Citizen Name:': 'குடிமக்களின் பெயர்:',
        'Contact Mobile:': 'தொடர்பு மொபைல்:',
        'Allocated Date:': 'ஒதுக்கப்பட்ட தேதி:',
        'Allocated Time:': 'ஒதுக்கப்பட்ட நேரம்:',
        'Division:': 'அலகு:',
        'New Booking': 'புதிய முன்பதிவு',
        'No bookings found.': 'முன்பதிவுகள் எதுவும் கிடைக்கவில்லை.',
        'My Bookings & Tracking Passes':
            'எனது முன்பதிவுகள் மற்றும் கண்காணிப்பு அனுமதிகள்',
      };
      return translations[english] ?? english;
    }
    return _isSinhala ? sinhala : english;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _dossierScrollController.dispose();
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
      (key: 'overview', label: _text('Portal Overview', 'සාරාංශය')),
      (key: 'my', label: _text('My Bookings', 'මගේ වෙන්කිරීම්')),
      (
        key: 'appointment',
        label: _text('Schedule Appointment', 'හමුවීමක් වෙන්කරවා ගන්න'),
      ),
      (
        key: 'facility',
        label: _text('Reserve Facility', 'පහසුකමක් වෙන්කරවා ගන්න'),
      ),
    ];

    return Container(
      height: 54,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
      ),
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
                  _isSinhala ? tab.label : tab.label.toUpperCase(),
                  style: TextStyle(
                    color: selected ? appointmentMaroon : appointmentGrey,
                    fontSize: 9,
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
      borderRadius: BorderRadius.circular(9),
      child: SizedBox(
        width: double.infinity,
        height: 182,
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
                  'Citizen Appointments & Reservations',
                  'පුරවැසි හමුවීම් සහ වෙන්කිරීම්',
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
    Color? iconColor,
    Color? iconBackgroundColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF64748B)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color:
                      iconBackgroundColor ??
                      appointmentMaroon.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? appointmentMaroon,
                  size: 18,
                ),
              ),
              if (headerActionLabel != null)
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: onHeaderAction,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        headerActionLabel,
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontSize: 9),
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
              fontSize: 12,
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
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              actionLabel,
              style: const TextStyle(
                color: appointmentMaroon,
                fontSize: 9,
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
                    fontSize: 14,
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

  String _bookingValue(Map<String, String> booking, String field) {
    final explicit =
        booking['$field${_isTamil ? 'Ta' : (_isSinhala ? 'Si' : 'En')}'];
    if (explicit != null) return explicit;
    final value =
        booking['$field${_isSinhala ? 'Si' : 'En'}'] ??
        booking['${field}En'] ??
        '';
    if (!_isTamil) return value;
    return switch (value) {
      'Building Plan Approvals & Site Inspections' =>
        'கட்டிட திட்ட அனுமதி மற்றும் தள ஆய்வுகள்',
      'Assessment Tax & Ownership Registration' =>
        'மதிப்பீட்டு வரி மற்றும் உரிமைப் பதிவேடு',
      'Trade, Liquor & Business Licensing' =>
        'வர்த்தக, மதுபான மற்றும் வணிக உரிமங்கள்',
      'Certificate of Conformance (COC)' => 'இணக்கச் சான்றிதழ் (COC)',
      'Community & Cultural Events' => 'சமூக மற்றும் கலாசார நிகழ்வுகள்',
      'Cremation & Funeral Services' => 'தகனம் மற்றும் இறப்பு சேவைகள்',
      'Sports Tournament & Ground Booking' =>
        'விளையாட்டுப் போட்டி மற்றும் மைதான முன்பதிவு',
      'Community Welfare Services' => 'சமூக நல சேவைகள்',
      'Chief Planning Engineer • Planning Dept, 1st Floor' =>
        'தலைமை திட்டமிடல் பொறியாளர் • திட்டமிடல் துறை, முதல் தளம்',
      'Chief Revenue Officer • Finance & Revenue Division' =>
        'தலைமை வருமான அதிகாரி • நிதி மற்றும் வருமான பிரிவு',
      'Deputy Licensing Officer • Trade Services Desk' =>
        'உதவி உரிமம் அதிகாரி • வர்த்தக சேவை மேசை',
      'Municipal Environmental Officer • Health Division' =>
        'நகரசபை சுற்றுச்சூழல் அதிகாரி • சுகாதார பிரிவு',
      'Homagama North' => 'ஹோமகம வடக்கு',
      'Pitipana North' => 'பிட்டிபன வடக்கு',
      'Approved' => 'அங்கீகரிக்கப்பட்டது',
      'Rescheduled' => 'மறு நேரம் ஒதுக்கப்பட்டது',
      'Rejected' => 'நிராகரிக்கப்பட்டது',
      'Completed' => 'முடிந்தது',
      'Pending' => 'நிலுவையில்',
      'No-show' => 'வரவில்லை',
      _ => value,
    };
  }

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
    if (booking['dossierOfficeEn'] != null ||
        booking['dossierType'] == 'facility') {
      _showBookingDossier(booking);
      return;
    }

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

  void _showBookingDossier(Map<String, String> booking) {
    final isFacilityBooking = booking['dossierType'] == 'facility';
    final size = MediaQuery.sizeOf(context);
    final dossierHeight = size.height - 40 < 642 ? size.height - 40 : 642.0;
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
                horizontal: 12,
                vertical: 12,
              ),
              backgroundColor: Colors.white,
              elevation: 18,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9),
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 345),
                child: SizedBox(
                  width: double.infinity,
                  height: dossierHeight,
                  child: Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                        padding: const EdgeInsets.fromLTRB(16, 12, 10, 12),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF8C1538), Color(0xFF5C0D27)],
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
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.18),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                  child: Text(
                                    '#${booking['id']}',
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
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 8,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    _text(
                                      isFacilityBooking
                                          ? 'FACILITY RESERVATION'
                                          : 'OFFICER CONSULTATION',
                                      isFacilityBooking
                                          ? 'පහසුකම් වෙන්කිරීම'
                                          : 'නිලධාරී හමුව',
                                    ),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  key: const ValueKey(
                                    'close-consultation-dossier',
                                  ),
                                  onPressed: () => Navigator.of(context).pop(),
                                  icon: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 15,
                                  ),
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
                              _bookingValue(booking, 'name'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  color: Color(0xFFF79009),
                                  size: 9,
                                ),
                                const SizedBox(width: 3),
                                Expanded(
                                  child: Text(
                                    _text(
                                      isFacilityBooking
                                          ? booking['facilityLocationEn'] ?? ''
                                          : booking['dossierOfficeEn'] ?? '',
                                      isFacilityBooking
                                          ? booking['facilityLocationSi'] ?? ''
                                          : booking['dossierOfficeSi'] ?? '',
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 7,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Scrollbar(
                          controller: _dossierScrollController,
                          thumbVisibility: true,
                          child: SingleChildScrollView(
                            controller: _dossierScrollController,
                            padding: const EdgeInsets.fromLTRB(32, 16, 32, 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (booking['status'] == 'REJECTED') ...[
                                  _consultationRejectionNotice(booking),
                                  const SizedBox(height: 12),
                                ],
                                if (booking['status'] == 'COMPLETED') ...[
                                  _consultationCompletionNotice(booking),
                                  const SizedBox(height: 12),
                                ],
                                _dossierIdentity(booking),
                                if (isFacilityBooking) ...[
                                  const SizedBox(height: 12),
                                  _facilityFinancialBreakdown(booking),
                                ],
                                const SizedBox(height: 17),
                                Text(
                                  _text(
                                    'PROCESSING & REVIEW LIFECYCLE',
                                    'සැකසීම සහ සමාලෝචන අදියර',
                                  ),
                                  style: const TextStyle(
                                    color: Color(0xFF475467),
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                _dossierTimeline(booking),
                                const SizedBox(height: 10),
                                Text(
                                  _text(
                                    'OFFICER REMARKS & AUDIT LOG',
                                    'නිලධාරී සටහන් සහ විගණන සටහන',
                                  ),
                                  style: const TextStyle(
                                    color: Color(0xFF475467),
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                _dossierAuditLog(booking),
                                const SizedBox(height: 14),
                                Text(
                                  _text(
                                    'ATTACHED VERIFICATION DOCUMENTS (${booking['documents'] ?? '0'})',
                                    'අමුණා ඇති තහවුරු කිරීමේ ලේඛන (${booking['documents'] ?? '0'})',
                                  ),
                                  style: const TextStyle(
                                    color: Color(0xFF475467),
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Wrap(
                                  spacing: 5,
                                  runSpacing: 5,
                                  children: [
                                    for (
                                      var index = 1;
                                      index <=
                                          int.parse(
                                            booking['documents'] ?? '0',
                                          );
                                      index++
                                    )
                                      _verificationDocumentChip(
                                        booking['verificationDocument$index'] ??
                                            '',
                                        booking['verificationSize$index'] ?? '',
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: const BoxDecoration(
                          color: Color(0xFFFCFCFD),
                          border: Border(
                            top: BorderSide(color: Color(0xFFE4E7EC)),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Navigator.of(context).pop(),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: appointmentText,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  minimumSize: const Size(0, 25),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  side: const BorderSide(
                                    color: Color(0xFFD0D5DD),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                                child: Text(
                                  _text('Close Dossier', 'ගොනුව වසන්න'),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 8),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  _showActionNotice(
                                    'The official pass slip is not available yet.',
                                    'නිල අවසර පත්‍රය තවම ලබා ගත නොහැක.',
                                  );
                                },
                                icon: const Icon(
                                  Icons.download_outlined,
                                  size: 11,
                                ),
                                label: Text(
                                  _text(
                                    'Download Official Pass Slip',
                                    'නිල අවසර පත්‍රය බාගන්න',
                                  ),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 8),
                                ),
                                style: FilledButton.styleFrom(
                                  backgroundColor: appointmentMaroon,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  minimumSize: const Size(0, 25),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                            ),
                          ],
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

  Widget _consultationRejectionNotice(Map<String, String> booking) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5F5),
        border: Border.all(color: const Color(0xFFFECACA)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: Color(0xFFB54708),
                size: 9,
              ),
              const SizedBox(width: 4),
              Text(
                _text('Rejection Notice', 'ප්‍රතික්ෂේප කිරීමේ දැනුම්දීම'),
                style: const TextStyle(
                  color: Color(0xFF912018),
                  fontSize: 7,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            _text(
              booking['rejectionNoticeEn'] ?? '',
              booking['rejectionNoticeSi'] ?? '',
            ),
            style: const TextStyle(
              color: Color(0xFFB42318),
              fontSize: 7,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _consultationCompletionNotice(Map<String, String> booking) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5FF),
        border: Border.all(color: const Color(0xFFE9D5FF)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check, color: Color(0xFF7E22CE), size: 9),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  _text(
                    'Consultation / Reservation Concluded',
                    'හමුව / වෙන්කිරීම අවසන් කරන ලදී',
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF6B21A8),
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            _text(
              booking['completionNoticeEn'] ?? '',
              booking['completionNoticeSi'] ?? '',
            ),
            style: const TextStyle(
              color: Color(0xFF7E22CE),
              fontSize: 7,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _dossierIdentity(Map<String, String> booking) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFCFD),
        border: Border.all(color: const Color(0xFFE4E7EC)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _consultationDossierField(
                  _text('Citizen Name:', 'පුරවැසි නම:'),
                  _text(
                    booking['citizenNameEn'] ?? '',
                    booking['citizenNameSi'] ?? '',
                  ),
                ),
              ),
              Expanded(
                child: _consultationDossierField(
                  'National ID (NIC):',
                  booking['citizenNic'] ?? '',
                ),
              ),
              Expanded(
                child: _consultationDossierField(
                  _text('Contact Mobile:', 'ජංගම දුරකථන අංකය:'),
                  booking['citizenMobile'] ?? '',
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              Expanded(
                child: _consultationDossierField(
                  _text('Allocated Date:', 'වෙන් කළ දිනය:'),
                  _bookingValue(booking, 'date'),
                ),
              ),
              Expanded(
                child: _consultationDossierField(
                  _text('Allocated Time:', 'වෙන් කළ වේලාව:'),
                  _bookingValue(booking, 'time'),
                  valueColor: const Color(0xFFB42318),
                ),
              ),
              Expanded(
                child: _consultationDossierField(
                  _text('Division:', 'අංශය:'),
                  _text(
                    booking['divisionEn'] ?? '',
                    booking['divisionSi'] ?? '',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _consultationDossierField(
    String label,
    String value, {
    Color valueColor = appointmentText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: appointmentGrey, fontSize: 7),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: valueColor,
            fontSize: 7,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _facilityFinancialBreakdown(Map<String, String> booking) {
    Widget detail(
      String label,
      String value, {
      Color valueColor = appointmentText,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: appointmentGrey, fontSize: 7),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: valueColor,
              fontSize: 7,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE4E7EC)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _text(
              'FINANCIAL TARIFF & PAYMENT BREAKDOWN',
              'ගාස්තු සහ ගෙවීම් විස්තර',
            ),
            style: const TextStyle(
              color: Color(0xFF475467),
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: detail(
                    _text('Rental Tariff', 'කුලී ගාස්තුව'),
                    _text(
                      booking['rentalTariffEn'] ?? '',
                      booking['rentalTariffSi'] ?? '',
                    ),
                  ),
                ),
                Expanded(
                  child: detail(
                    _text('Refundable Deposit', 'ආපසු ගෙවන තැන්පතුව'),
                    _text(
                      booking['refundableDepositEn'] ?? '',
                      booking['refundableDepositSi'] ?? '',
                    ),
                    valueColor: const Color(0xFFB54708),
                  ),
                ),
                Expanded(
                  child: detail(
                    _text('Settlement Status', 'ගෙවීම් තත්ත්වය'),
                    _text(
                      booking['settlementStatusEn'] ?? '',
                      booking['settlementStatusSi'] ?? '',
                    ),
                    valueColor: const Color(0xFF16834A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dossierTimeline(Map<String, String> booking) {
    final office = _text(
      booking['dossierOfficeEn'] ?? '',
      booking['dossierOfficeSi'] ?? '',
    );
    final status = booking['status'];
    final isRejected = status == 'REJECTED';
    final isRescheduled = status == 'RESCHEDULED';
    final steps = [
      (
        title: _text('1. Request Intake & Submission', '1. ඉල්ලීම භාරගැනීම'),
        description: _text(
          'Application logged into municipal portal on ${_bookingValue(booking, 'date')}.',
          'අයදුම්පත ${_bookingValue(booking, 'date')} දින නගර සභා ද්වාරයට ඇතුළත් කරන ලදී.',
        ),
      ),
      (
        title: _text(
          '2. Administrative Review & Desk Routing',
          '2. පරිපාලන සමාලෝචනය සහ යොමු කිරීම',
        ),
        description: _text(
          booking['timelineStep2DescriptionEn'] ??
              'Routed to ${_bookingValue(booking, 'name')} at $office.',
          booking['timelineStep2DescriptionSi'] ??
              '${_bookingValue(booking, 'name')} වෙත $office යොමු කරන ලදී.',
        ),
      ),
      (
        title: _text(
          booking['timelineStep3En'] ?? '3. Verification & Approval Confirmed',
          booking['timelineStep3Si'] ?? '3. තහවුරු කිරීම සහ අනුමැතිය',
        ),
        description: _text(
          booking['timelineStep3DescriptionEn'] ??
              'All credentials verified and official token confirmed.',
          booking['timelineStep3DescriptionSi'] ??
              'සියලු අක්තපත්‍ර තහවුරු කර නිල ටෝකනය අනුමත කර ඇත.',
        ),
      ),
      (
        title: _text(
          booking['timelineStep4En'] ?? '4. Final Session Fulfilment',
          booking['timelineStep4Si'] ?? '4. අවසන් හමුව',
        ),
        description: _text(
          booking['timelineStep4DescriptionEn'] ??
              'Pass active. Please visit $office at scheduled time.',
          booking['timelineStep4DescriptionSi'] ??
              'අවසර පත්‍රය සක්‍රියයි. නියමිත වේලාවට $office වෙත පැමිණෙන්න.',
        ),
      ),
    ];

    return Column(
      children: [
        for (var index = 0; index < steps.length; index++)
          _dossierStep(
            step: steps[index],
            isLast: index == steps.length - 1,
            isActive:
                (status == 'PENDING' ||
                    status == 'NO-SHOW' ||
                    isRescheduled ||
                    isRejected)
                ? index == 2
                : status == 'APPROVED' && index == 3,
            isPending:
                (status == 'PENDING' ||
                    status == 'NO-SHOW' ||
                    isRescheduled ||
                    isRejected) &&
                index == 3,
            isRejected: isRejected && index == 2,
          ),
      ],
    );
  }

  Widget _dossierStep({
    required ({String title, String description}) step,
    required bool isLast,
    required bool isActive,
    required bool isPending,
    required bool isRejected,
  }) {
    final color = isPending
        ? const Color(0xFFD0D5DD)
        : isRejected
        ? const Color(0xFFF04438)
        : isActive
        ? const Color(0xFFF79009)
        : const Color(0xFF12B76A);
    return SizedBox(
      height: isLast ? 52 : 56,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 19,
                  height: 19,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: color, width: 1.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isPending
                        ? Icons.circle
                        : isRejected
                        ? Icons.close
                        : isActive
                        ? Icons.schedule
                        : Icons.check,
                    color: color,
                    size: isPending ? 6 : 10,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(width: 1, color: const Color(0xFFD1FADF)),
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
                      color: isPending
                          ? appointmentGrey
                          : isRejected
                          ? const Color(0xFFF04438)
                          : isActive
                          ? const Color(0xFFB54708)
                          : appointmentText,
                      fontSize: 7,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    step.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: appointmentGrey,
                      fontSize: 7,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dossierAuditLog(Map<String, String> booking) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFCFD),
        border: Border.all(color: const Color(0xFFE4E7EC)),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.person, size: 9, color: appointmentText),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  booking['auditActorEn'] != null
                      ? _text(
                          booking['auditActorEn'] ?? '',
                          booking['auditActorSi'] ?? '',
                        )
                      : _bookingValue(booking, 'name'),
                  style: const TextStyle(
                    color: appointmentText,
                    fontSize: 7,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                booking['auditDate'] ?? '',
                style: const TextStyle(color: appointmentGrey, fontSize: 6),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            _text(booking['auditNoteEn'] ?? '', booking['auditNoteSi'] ?? ''),
            style: const TextStyle(
              color: appointmentText,
              fontSize: 7,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _verificationDocumentChip(String name, String size) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 142),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFCFD),
        border: Border.all(color: const Color(0xFFE4E7EC)),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.insert_drive_file_outlined,
            color: appointmentGrey,
            size: 9,
          ),
          const SizedBox(width: 3),
          Flexible(
            child: Text(
              name,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: appointmentText,
                fontSize: 6,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Text(
            size,
            style: const TextStyle(color: appointmentGrey, fontSize: 6),
          ),
        ],
      ),
    );
  }

  Widget _bookingMetadata(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 10, color: appointmentGrey),
        const SizedBox(width: 3),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: 8, color: appointmentGrey),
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
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 5),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F4F6),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    '#${booking['id'] ?? ''}',
                    style: const TextStyle(
                      color: appointmentText,
                      fontSize: 8,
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
                      fontSize: 8,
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
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    _statusLabel(status).toUpperCase(),
                    style: TextStyle(
                      color: color,
                      fontSize: 7,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFFEEF0F2)),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.06),
                        border: Border.all(
                          color: color.withValues(alpha: 0.25),
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Icon(
                        isFacility
                            ? Icons.apartment_outlined
                            : Icons.person_outline,
                        color: appointmentText,
                        size: 18,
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
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _bookingValue(booking, 'role'),
                            style: const TextStyle(
                              color: appointmentGrey,
                              fontSize: 9,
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
                        if (!isFacility)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEFF6FF),
                              border: Border.all(
                                color: const Color(0xFFBFDBFE),
                              ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${_text('Counter', 'කවුන්ටරය')} ${booking['counter'] ?? ''}',
                              style: const TextStyle(
                                color: Color(0xFF1D4ED8),
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        else
                          Text(
                            _bookingValue(booking, 'amount'),
                            style: const TextStyle(
                              color: appointmentMaroon,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        OutlinedButton.icon(
                          key: ValueKey('booking-details-${booking['id']}'),
                          onPressed: () => _showBookingDetails(booking),
                          icon: const Icon(
                            Icons.remove_red_eye_outlined,
                            size: 10,
                          ),
                          label: Text(_text('Details', 'විස්තර')),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: appointmentText,
                            side: const BorderSide(color: Color(0xFFD0D5DD)),
                            minimumSize: Size.zero,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 4,
                            ),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            textStyle: const TextStyle(fontSize: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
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
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.attach_file,
                      size: 10,
                      color: appointmentGrey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _isSinhala
                          ? 'තහවුරු කිරීමේ ලේඛන ${booking['documents']}ක් අමුණා ඇත'
                          : '${booking['documents']} verification documents attached',
                      style: const TextStyle(
                        color: appointmentGrey,
                        fontSize: 8,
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
                  bottom: Radius.circular(8),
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
                          size: 11,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            statusNote,
                            style: TextStyle(
                              color: color,
                              fontSize: 8,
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
                            style: TextButton.styleFrom(
                              minimumSize: Size.zero,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              textStyle: const TextStyle(fontSize: 8),
                            ),
                          ),
                          TextButton(
                            onPressed: () => _showActionNotice(
                              'Cancellation is not connected yet. Please contact the council office.',
                              'අවලංගු කිරීමේ පහසුකම තවම සක්‍රීය කර නැත. කරුණාකර සභා කාර්යාලය අමතන්න.',
                            ),
                            style: TextButton.styleFrom(
                              minimumSize: Size.zero,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              textStyle: const TextStyle(fontSize: 8),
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
                            style: TextButton.styleFrom(
                              minimumSize: Size.zero,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              textStyle: const TextStyle(fontSize: 8),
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
      margin: const EdgeInsets.only(top: 14, bottom: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Row(
        children: tabs.map((tab) {
          final selected = _selectedBookingType == tab.key;
          return InkWell(
            onTap: () => setState(() => _selectedBookingType = tab.key),
            child: Container(
              padding: EdgeInsets.fromLTRB(
                tab.key == 'consultations' ? 0 : 16,
                8,
                9,
                9,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: selected ? appointmentMaroon : Colors.transparent,
                    width: 3,
                  ),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    tab.label,
                    style: TextStyle(
                      color: selected ? appointmentMaroon : appointmentGrey,
                      fontSize: 9,
                      fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF1F2),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Text(
                      key: ValueKey('booking-count-${tab.key}'),
                      tab.count.toString(),
                      style: const TextStyle(
                        color: appointmentMaroon,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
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
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _text(
                      'Monitor real-time approval status, officer review notes, counter assignments, and download official token slips.',
                      'තත්ත්වය, නිලධාරී සටහන් සහ කවුන්ටර පැවරුම් නිරීක්ෂණය කර නිල ටෝකන් පත් බාගන්න.',
                    ),
                    style: const TextStyle(
                      color: appointmentGrey,
                      fontSize: 9,
                      height: 1.4,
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
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              icon: const Icon(Icons.add, size: 11),
              label: Text(
                _text('New Booking', 'නව වෙන්කිරීමක්'),
                style: const TextStyle(fontSize: 9),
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
                  children: [
                    Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: _selectedTab == 'my'
                              ? 638
                              : _selectedTab == 'overview'
                              ? 1320
                              : _selectedTab == 'appointment'
                              ? 820
                              : _selectedTab == 'facility'
                              ? 820
                              : 1120,
                        ),
                        child: _selectedTab == 'my'
                            ? Container(
                                key: const ValueKey('my-bookings-panel'),
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                    color: const Color(0xFF475569),
                                    width: 0.8,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: _buildMyBookings(),
                              )
                            : _selectedTab == 'appointment'
                            ? AppointmentRequestForm(
                                languageCode: widget.languageCode,
                              )
                            : _selectedTab == 'facility'
                            ? SizedBox(
                                width: double.infinity,
                                child: FacilityReservationsPage(
                                  languageCode: widget.languageCode,
                                ),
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
                                      fontSize: 14,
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
                                          iconColor: Colors.white,
                                          iconBackgroundColor: const Color(
                                            0xFFB00020,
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
                                          onAction: () =>
                                              _selectTab('appointment'),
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
                                          iconColor: const Color(0xFF475569),
                                          iconBackgroundColor: const Color(
                                            0xFFF1F2F4,
                                          ),
                                          actionLabel: _text(
                                            'Reserve Now →',
                                            'දැන් වෙන්කරවා ගන්න →',
                                          ),
                                          onAction: () =>
                                              _selectTab('facility'),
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
                                          iconColor: const Color(0xFFF59E0B),
                                          iconBackgroundColor: const Color(
                                            0xFFFFFBEB,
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
                                                    right:
                                                        index ==
                                                            cards.length - 1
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
                    const SizedBox(height: 50),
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
