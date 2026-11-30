import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:homagama_citizen_app/applications_page.dart';
import 'package:homagama_citizen_app/complaints_page.dart';
import 'package:homagama_citizen_app/language_selection_page.dart';
import 'package:homagama_citizen_app/main.dart' show HomePage;
import 'package:homagama_citizen_app/payments_page.dart';

void main() {
  testWidgets('English language card opens English dashboard and bookings', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LanguageSelectionPage()));

    await tester.tap(find.text('English').first);
    await tester.pumpAndSettle();
    expect(find.text('Quick Citizen Services'), findsOneWidget);
    expect(find.text('Appointments & Reservations'), findsOneWidget);

    final appointmentsCard = find.text('Appointments & Reservations');
    await tester.ensureVisible(appointmentsCard);
    await tester.tap(appointmentsCard);
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Bookings').first);
    await tester.pumpAndSettle();

    expect(find.text('My Bookings & Tracking Passes'), findsOneWidget);
    expect(find.text('Officer Consultations (6)'), findsOneWidget);
    expect(find.text('Facility Reservations (4)'), findsOneWidget);
  });

  testWidgets('English My Applications records use English permit names', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: ApplicationsPage(languageCode: 'en')),
    );

    await tester.tap(find.text('My Applications').first);
    await tester.pumpAndSettle();

    expect(find.text('Advertising and Signboard Permit'), findsOneWidget);
    expect(
      find.text('ප්‍රචාරක දැන්වීම් සහ ප්‍රදර්ශන පුවරු අවසර පත්‍රය'),
      findsNothing,
    );
    expect(
      find.text('Commercial and Emergency Waste Removal Permit'),
      findsOneWidget,
    );

    final details = find.text('View details').first;
    await tester.ensureVisible(details);
    await tester.tap(details);
    await tester.pumpAndSettle();
    expect(find.text('Application details'), findsOneWidget);
    expect(find.text('Application type'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('Advertising and Signboard Permit'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('English application catalog opens an English form', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: ApplicationsPage(languageCode: 'en')),
    );

    await tester.tap(find.text('Advertising and Signboard Permit').first);
    await tester.pumpAndSettle();
    expect(find.text('Applicant Information (01 - 04)'), findsOneWidget);
    expect(find.text('Advertising Location Details (05 - 06)'), findsOneWidget);
  });

  testWidgets('English payments page opens utility payment services', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: PaymentsPage(languageCode: 'en')),
    );

    await tester.tap(find.text('Utility Bills').first);
    await tester.pumpAndSettle();
    expect(find.text('Utility Bills Payments'), findsOneWidget);
    expect(find.text('Water Supply & Utility Bills'), findsOneWidget);
    expect(find.text('Property Assessment & Tax'), findsOneWidget);
  });

  testWidgets('English complaints page opens an English complaint form', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: ComplaintsPage(languageCode: 'en')),
    );

    expect(find.text('Citizen Complaints'), findsOneWidget);
    expect(
      find.text('Cracked municipal retaining wall near bus halt'),
      findsOneWidget,
    );
    final submitComplaint = find.text('Submit a Complaint').first;
    await tester.ensureVisible(submitComplaint);
    await tester.tap(submitComplaint);
    await tester.pumpAndSettle();
    expect(find.byType(ComplaintForm), findsOneWidget);
    expect(find.text('INCIDENT SPECIFICATION'), findsOneWidget);
    expect(find.byType(TextFormField), findsWidgets);
  });

  testWidgets('Dashboard menu opens the Sinhala applications page', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'si')),
    );

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('අයදුම්පත්'));
    await tester.pumpAndSettle();

    expect(find.text('නව අයදුම්පත් (Permit Catalog)'), findsOneWidget);
    expect(
      find.text('ඩිජිටල් පුරවැසි අයදුම්පත් හා බලපත්‍ර පැනලය'),
      findsOneWidget,
    );
  });

  testWidgets('Dashboard menu opens the Sinhala payments page', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'si')),
    );

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ගෙවීම්'));
    await tester.pumpAndSettle();

    expect(find.text('ගෙවීමක් කරන්න'), findsOneWidget);
    expect(find.text('පොදු සේවා බිල්පත්'), findsOneWidget);
  });

  testWidgets('Applications catalog opens a localized application form', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: ApplicationsPage(languageCode: 'si')),
    );

    await tester.tap(
      find.text('ප්‍රචාරක දැන්වීම් සහ ප්‍රදර්ශන පුවරු අවසර පත්‍රය').first,
    );
    await tester.pumpAndSettle();
    expect(find.text('අයදුම්කරුගේ තොරතුරු (01 - 04)'), findsOneWidget);
    expect(
      find.text(
        'ප්‍රචාරක දැන්වීම් ප්‍රදර්ශනය කරන ස්ථානය පිළිබඳ විස්තර (05 - 06)',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('ආදර්ශ දත්ත'));
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsWidgets);
  });

  testWidgets('My applications can be filtered and opened', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ApplicationsPage(languageCode: 'si')),
    );

    await tester.tap(find.text('මගේ අයදුම්පත්').first);
    await tester.pumpAndSettle();
    expect(find.text('APP-2026-042'), findsWidgets);
    expect(find.text('WM-2026-019'), findsOneWidget);

    final details = find.text('විස්තර පරීක්ෂා කරන්න').first;
    await tester.scrollUntilVisible(
      details,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(details);
    await tester.pumpAndSettle();
    expect(find.text('අයදුම්පත් විස්තරය'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('APP-2026-042'),
      ),
      findsOneWidget,
    );
    expect(find.text('Roshan K. Gunawardena'), findsOneWidget);
    expect(find.text('තාක්ෂණික ක්ෂේත්‍ර පරීක්ෂණය'), findsOneWidget);
    expect(find.text('EXHIBITION_BANNER_FINAL_2026.PNG'), findsOneWidget);
  });

  testWidgets('Payments flow offers services and payment history', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: PaymentsPage(languageCode: 'si')),
    );

    await tester.tap(find.text('පොදු සේවා බිල්පත්'));
    await tester.pumpAndSettle();
    expect(find.text('1. අදාළ සේවාව තෝරන්න'), findsOneWidget);
    expect(find.text('ජල සම්පාදන හා පොදු සේවා බිල්පත්'), findsOneWidget);

    await tester.tap(find.text('දේපළ තක්සේරු සහ බදු'));
    await tester.pumpAndSettle();
    expect(find.text('දේපළ අංකය ඇතුළත් කරන්න (උදා: ASM-4421)'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'ASM-4421');
    final payButton = find.text('ගෙවීම් කරන්න • LKR 4,800.00');
    await tester.ensureVisible(payButton);
    await tester.tap(payButton);
    await tester.pumpAndSettle();
    expect(find.text('ගෙවීම් ද්වාරය'), findsOneWidget);
    expect(find.textContaining('කිසිදු ගෙවීමක් සිදු කර නොමැත'), findsOneWidget);
  });

  testWidgets('Appointments card opens the Sinhala bookings page', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'si')),
    );

    final appointmentsCard = find.text('පහසුකම් වෙන්කරවා ගැනීම');
    await tester.ensureVisible(appointmentsCard);
    await tester.tap(appointmentsCard);
    await tester.pumpAndSettle();

    expect(find.text('ඉක්මන් සේවා'), findsOneWidget);
    expect(
      find.text('පුරවැසි හමුවීම් සහ පොදු පහසුකම් වෙන්කරවා ගැනීම'),
      findsOneWidget,
    );
    expect(find.text('මගේ වෙන්කිරීම්'), findsWidgets);
    expect(
      find.text(
        'ඉදිරි වෙන්කිරීම් නොමැත. හමුවීමක් හෝ පහසුකමක් වෙන්කරවා ගැනීමෙන් ආරම්භ කරන්න.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('මගේ වෙන්කිරීම්').first);
    await tester.pumpAndSettle();
    expect(find.text('මගේ වෙන්කිරීම් සහ ලුහුබැඳීමේ අවසරපත්'), findsOneWidget);
    expect(find.text('නිලධාරී හමුවීම් (6)'), findsOneWidget);
    expect(find.text('පහසුකම් වෙන්කිරීම් (4)'), findsOneWidget);
    expect(find.text('PS-2026-0842'), findsOneWidget);
    expect(find.text('PS-2026-0850'), findsOneWidget);
    expect(find.text('අනුමතයි'), findsOneWidget);
    expect(find.text('ප්‍රතික්ෂේපිතයි'), findsOneWidget);
    expect(find.text('සම්පූර්ණයි'), findsOneWidget);
    expect(find.text('අපේක්ෂාවෙන්'), findsOneWidget);

    await tester.tap(find.text('පහසුකම් වෙන්කිරීම් (4)'));
    await tester.pumpAndSettle();
    expect(find.text('PS-FB-2026-0014'), findsOneWidget);
    expect(find.text('PS-FB-2026-0018'), findsOneWidget);
    expect(find.text('PS-2026-0842'), findsNothing);

    await tester.tap(find.text('සාරාංශය'));
    await tester.pumpAndSettle();
    final viewBookings = find.text('වෙන්කිරීම් බලන්න →');
    await tester.ensureVisible(viewBookings);
    await tester.tap(viewBookings);
    await tester.pumpAndSettle();
    expect(find.text('මගේ වෙන්කිරීම් සහ ලුහුබැඳීමේ අවසරපත්'), findsOneWidget);

    await tester.tap(find.text('පහසුකමක් වෙන්කරවා ගන්න').first);
    await tester.pumpAndSettle();
    expect(find.text('ප්‍රජා පහසුකම් වෙන්කරවා ගන්න'), findsOneWidget);
    expect(find.text('මධ්‍යම නගර ශාලාව'), findsOneWidget);

    final reserveSportsGround = find.byKey(
      const ValueKey('reserve-facility-sports-ground'),
    );
    await tester.ensureVisible(reserveSportsGround);
    await tester.tap(reserveSportsGround);
    await tester.pumpAndSettle();
    expect(find.text('දිනය සහ වේලාව තෝරන්න'), findsOneWidget);
    expect(find.text('හෝමාගම පොදු ක්‍රීඩාංගණය'), findsOneWidget);

    var selectedFacilitySlot = false;
    for (var index = 0; index < 4; index++) {
      final slot = find.byKey(ValueKey('facility-time-slot-$index'));
      if (tester.widget<OutlinedButton>(slot).onPressed == null) continue;
      await tester.ensureVisible(slot);
      await tester.tap(slot);
      await tester.pumpAndSettle();
      selectedFacilitySlot = true;
      break;
    }
    expect(selectedFacilitySlot, isTrue);
    await tester.tap(find.byKey(const ValueKey('facility-next-step')));
    await tester.pumpAndSettle();
    expect(find.text('පහසුකම් වෙන්කිරීමේ ඉල්ලුම් පත්‍රය'), findsOneWidget);
    expect(find.text('ජාතික හැඳුනුම්පත් අංකය *'), findsOneWidget);
  });

  testWidgets('Book Appointment opens the localized request form', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'si')),
    );

    final appointmentsCard = find.text('පහසුකම් වෙන්කරවා ගැනීම');
    await tester.ensureVisible(appointmentsCard);
    await tester.tap(appointmentsCard);
    await tester.pumpAndSettle();
    await tester.tap(find.text('හමුවීමක් වෙන්කරවා ගන්න').first);
    await tester.pumpAndSettle();

    expect(find.text('වේලාවක් වෙන් කරවා ගැනීම'), findsOneWidget);
    expect(find.text('පියවර 1: අංශය තෝරන්න'), findsOneWidget);
    expect(find.text('පියවර 2: නිලධාරියා තෝරන්න'), findsOneWidget);

    await tester.tap(
      find.byKey(const ValueKey('appointment-department-planning')),
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('appointment-official-priyantha')),
    );
    await tester.pumpAndSettle();

    final submitButton = find.byKey(
      const ValueKey('appointment-submit-request'),
    );
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pumpAndSettle();
    expect(find.text('ලබාගත හැකි වේලාවක් තෝරන්න.'), findsOneWidget);

    var selectedAvailableSlot = false;
    for (var index = 0; index < 8; index++) {
      final slot = find.byKey(ValueKey('appointment-time-slot-$index'));
      if (tester.widget<OutlinedButton>(slot).onPressed == null) continue;
      await tester.ensureVisible(slot);
      await tester.tap(slot);
      await tester.pumpAndSettle();
      selectedAvailableSlot = true;
      break;
    }
    expect(selectedAvailableSlot, isTrue);

    final purposeField = find.byType(TextField);
    await tester.ensureVisible(purposeField);
    await tester.enterText(purposeField, 'Building plan consultation');
    await tester.pumpAndSettle();
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pumpAndSettle();
    expect(
      find.text(
        'මාර්ගගත හමුවීම් ඉල්ලීම් පහසුකම තවම සම්බන්ධ කර නැත. ඔබගේ තොරතුරු ඉදිරිපත් කර නොමැත.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Dashboard details link opens the Sinhala services page', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'si')),
    );

    final detailsLink = find.text('විස්තර බලන්න');
    await tester.ensureVisible(detailsLink);
    await tester.tap(detailsLink);
    await tester.pumpAndSettle();

    expect(find.text('ඩිජිටල් පුරවැසි සේවාවන්'), findsOneWidget);
  });

  testWidgets('Complaint card opens the Sinhala complaints flow', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'si')),
    );

    final complaintsCard = find.text('පුරවැසි පැමිණිලි');
    await tester.ensureVisible(complaintsCard);
    await tester.tap(complaintsCard);
    await tester.pumpAndSettle();

    expect(find.text('පුරවැසි පැමිණිලි'), findsOneWidget);
    expect(find.text('පැමිණිලි සාරාංශය'), findsNothing);
    expect(
      find.text('බස් නැවතුම අසල නගර සභා රැඳවුම් බැම්මේ ඉරිතැලීමක්'),
      findsOneWidget,
    );

    final firstComplaintTitle = find.text(
      'බස් නැවතුම අසල නගර සභා රැඳවුම් බැම්මේ ඉරිතැලීමක්',
    );
    await tester.ensureVisible(firstComplaintTitle);
    await tester.tap(firstComplaintTitle);
    await tester.pumpAndSettle();
    expect(find.text('සැකසීමේ සහ සහන ක්‍රියාවලිය'), findsOneWidget);
    expect(find.text('අයදුම්කරුගේ නම'), findsOneWidget);
    expect(find.text('නිල ලුහුබැඳීමේ පත්‍රය බාගන්න'), findsOneWidget);
    await tester.tap(find.text('විස්තර වසන්න'));
    await tester.pumpAndSettle();

    final secondComplaintTitle = find.text(
      'වාණිජ මාවතේ කසළ එකතු කිරීමේ වාහනය පැමිණ නැත',
    );
    await tester.ensureVisible(secondComplaintTitle);
    await tester.tap(secondComplaintTitle);
    await tester.pumpAndSettle();
    expect(find.text('ක්‍රියාත්මකයි සහ පිළියම් යෙදෙමින් පවතී'), findsOneWidget);
    expect(
      find.text('ස්ථාන පරීක්ෂාව සඳහා සෞඛ්‍ය පරීක්ෂක - කලාප 02 වෙත යොමු කර ඇත.'),
      findsOneWidget,
    );
    expect(find.text('සනීපාරක්ෂක අධීක්ෂක'), findsOneWidget);
    await tester.tap(find.text('විස්තර වසන්න'));
    await tester.pumpAndSettle();

    final viewComplaints = find.text('පැමිණිලි බලන්න →');
    await tester.ensureVisible(viewComplaints);
    await tester.tap(viewComplaints);
    await tester.pumpAndSettle();
    expect(find.text('මගේ පැමිණිලි (4)'), findsNWidgets(2));
    expect(find.text('CMP-2026-025'), findsOneWidget);

    final getStarted = find.text('ආරම්භ කරන්න →');
    await tester.ensureVisible(getStarted);
    await tester.tap(getStarted);
    await tester.pumpAndSettle();
    expect(
      find.text('පුරවැසි පැමිණිල්ලක් සහ සහන ඉල්ලීමක් ඉදිරිපත් කරන්න'),
      findsOneWidget,
    );
    await tester.pageBack();
    await tester.pumpAndSettle();

    final reportOnline = find.text('මාර්ගගතව වාර්තා කරන්න');
    await tester.ensureVisible(reportOnline);
    await tester.tap(reportOnline);
    await tester.pumpAndSettle();
    expect(
      find.text('පුරවැසි පැමිණිල්ලක් සහ සහන ඉල්ලීමක් ඉදිරිපත් කරන්න'),
      findsOneWidget,
    );
    await tester.pageBack();
    await tester.pumpAndSettle();

    final lodgeRequest = find.text('ඉල්ලීමක් ඉදිරිපත් කරන්න →');
    await tester.ensureVisible(lodgeRequest);
    await tester.tap(lodgeRequest);
    await tester.pumpAndSettle();
    expect(
      find.text('පුරවැසි පැමිණිල්ලක් සහ සහන ඉල්ලීමක් ඉදිරිපත් කරන්න'),
      findsOneWidget,
    );
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('මගේ පැමිණිලි (4)').first);
    await tester.pumpAndSettle();

    expect(find.text('සමාලෝචනය සඳහා'), findsOneWidget);
    expect(find.text('මගේ පැමිණිලි (4)'), findsNWidgets(2));
    expect(find.text('CMP-2026-025'), findsOneWidget);
    expect(find.text('CMP-2026-018'), findsOneWidget);
    expect(find.text('CMP-2026-008'), findsOneWidget);
    expect(find.text('CMP-2026-002'), findsOneWidget);

    final pendingFilter = find.byKey(
      const ValueKey('complaint-filter-pending'),
    );
    await tester.ensureVisible(pendingFilter);
    await tester.tap(pendingFilter);
    await tester.pumpAndSettle();
    expect(find.text('CMP-2026-025'), findsOneWidget);
    expect(find.text('CMP-2026-018'), findsNothing);
    expect(find.text('CMP-2026-008'), findsNothing);
    expect(find.text('CMP-2026-002'), findsNothing);

    final inProgressFilter = find.byKey(
      const ValueKey('complaint-filter-in-progress'),
    );
    await tester.ensureVisible(inProgressFilter);
    await tester.tap(inProgressFilter);
    await tester.pumpAndSettle();
    expect(find.text('CMP-2026-018'), findsOneWidget);
    expect(find.text('CMP-2026-025'), findsNothing);

    final resolvedFilter = find.byKey(
      const ValueKey('complaint-filter-resolved'),
    );
    await tester.ensureVisible(resolvedFilter);
    await tester.tap(resolvedFilter);
    await tester.pumpAndSettle();
    expect(find.text('CMP-2026-008'), findsOneWidget);
    expect(find.text('CMP-2026-002'), findsOneWidget);
    expect(find.text('CMP-2026-025'), findsNothing);

    final allFilter = find.byKey(const ValueKey('complaint-filter-all-status'));
    await tester.ensureVisible(allFilter);
    await tester.tap(allFilter);
    await tester.pumpAndSettle();
    expect(find.text('CMP-2026-025'), findsOneWidget);
    expect(find.text('CMP-2026-018'), findsOneWidget);
    expect(find.text('CMP-2026-008'), findsOneWidget);
    expect(find.text('CMP-2026-002'), findsOneWidget);

    final categoryFilter = find.byKey(
      const ValueKey('complaint-category-filter'),
    );
    await tester.ensureVisible(categoryFilter);
    await tester.tap(categoryFilter);
    await tester.pumpAndSettle();
    await tester.tap(find.text('කසළ එකතු කිරීම').last);
    await tester.pumpAndSettle();
    expect(find.text('CMP-2026-018'), findsOneWidget);
    expect(find.text('CMP-2026-025'), findsNothing);
    expect(find.text('CMP-2026-008'), findsNothing);
    expect(find.text('CMP-2026-002'), findsNothing);

    await tester.tap(categoryFilter);
    await tester.pumpAndSettle();
    await tester.tap(find.text('සියලු වර්ග').last);
    await tester.pumpAndSettle();
    expect(find.text('CMP-2026-025'), findsOneWidget);
    expect(find.text('CMP-2026-018'), findsOneWidget);
    expect(find.text('CMP-2026-008'), findsOneWidget);
    expect(find.text('CMP-2026-002'), findsOneWidget);

    final fileNewComplaint = find.text('නව පැමිණිල්ලක් ගොනු කරන්න');
    await tester.ensureVisible(fileNewComplaint);
    await tester.tap(fileNewComplaint);
    await tester.pumpAndSettle();
    expect(
      find.text('පුරවැසි පැමිණිල්ලක් සහ සහන ඉල්ලීමක් ඉදිරිපත් කරන්න'),
      findsOneWidget,
    );
    await tester.pageBack();
    await tester.pumpAndSettle();

    final submitButton = find.text('පැමිණිල්ලක් ඉදිරිපත් කරන්න').first;
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pumpAndSettle();

    expect(
      find.text('පුරවැසි පැමිණිල්ලක් සහ සහන ඉල්ලීමක් ඉදිරිපත් කරන්න'),
      findsOneWidget,
    );
    expect(find.byType(TextFormField), findsNWidgets(6));
    expect(find.text('පැමිණිලි වර්ගය *', findRichText: true), findsOneWidget);

    final officialSubmit = find.text('නිල පැමිණිල්ල ඉදිරිපත් කරන්න');
    await tester.ensureVisible(officialSubmit);
    await tester.tap(officialSubmit);
    await tester.pumpAndSettle();
    expect(find.text('කරුණාකර සම්පූර්ණ නම ඇතුළත් කරන්න.'), findsOneWidget);
  });
}
