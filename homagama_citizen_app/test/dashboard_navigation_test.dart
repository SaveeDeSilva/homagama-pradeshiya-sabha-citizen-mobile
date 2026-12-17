import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:homagama_citizen_app/applications_page.dart';
import 'package:homagama_citizen_app/appointments_page.dart';
import 'package:homagama_citizen_app/complaints_page.dart';
import 'package:homagama_citizen_app/language_selection_page.dart';
import 'package:homagama_citizen_app/login_page.dart';
import 'package:homagama_citizen_app/main.dart' show HomePage, PortalHeader;
import 'package:homagama_citizen_app/otp_verification_page.dart';
import 'package:homagama_citizen_app/payments_page.dart';
import 'package:homagama_citizen_app/registration_documents_page.dart';
import 'package:homagama_citizen_app/services_page.dart';

void main() {
  testWidgets('English language card opens English dashboard and bookings', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LanguageSelectionPage()));

    await tester.tap(find.text('English').first);
    await tester.pumpAndSettle();
    expect(find.text('Quick Citizen Services'), findsOneWidget);
    expect(find.text('Facility Booking'), findsOneWidget);

    final appointmentsCard = find.text('Facility Booking');
    await tester.ensureVisible(appointmentsCard);
    await tester.tap(appointmentsCard);
    await tester.pumpAndSettle();
    expect(find.text('Citizen Appointments & Reservations'), findsOneWidget);
    expect(find.text('Upcoming Bookings & Reservations'), findsOneWidget);
    await tester.tap(find.text('MY BOOKINGS').first);
    await tester.pumpAndSettle();

    expect(find.text('My Bookings & Tracking Passes'), findsOneWidget);
    expect(find.text('Officer Consultations'), findsOneWidget);
    expect(find.text('Facility Reservations'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('booking-count-consultations')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('booking-count-facilities')),
      findsOneWidget,
    );
  });

  testWidgets('New Booking opens Schedule Appointment', (tester) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    await tester.tap(find.text('New Booking'));
    await tester.pumpAndSettle();

    expect(find.text('Schedule an Appointment'), findsOneWidget);
    expect(find.text('STEP 1: SELECT DEPARTMENT'), findsOneWidget);
    expect(find.text('Reserve Community Facilities'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('English dashboard matches the portal page structure', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'en')),
    );

    expect(find.text('Homagama Pradeshiya Sabha'), findsOneWidget);
    expect(find.text('Welcome, Verified Citizen'), findsOneWidget);
    expect(find.text('Quick Citizen Services'), findsOneWidget);
    expect(find.text('View Details'), findsOneWidget);
    expect(find.text('Citizen Complaints'), findsOneWidget);
    expect(find.text('Facility Booking'), findsOneWidget);
    expect(find.text('Letter Requests'), findsOneWidget);
    expect(find.text('My Recent Activities'), findsOneWidget);
    expect(find.text('Latest Announcements'), findsOneWidget);
    expect(find.text('Contact Information'), findsOneWidget);
    expect(find.text('Quick Links'), findsOneWidget);
    expect(find.text('Important Links'), findsOneWidget);
    expect(find.byIcon(Icons.camera_alt_outlined), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Building Plan consultation opens its booking dossier', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    expect(tester.takeException(), isNull, reason: 'Bookings page layout');
    final detailsButton = find.byKey(
      const ValueKey('booking-details-PS-2026-0842'),
    );
    await tester.ensureVisible(detailsButton);
    expect(
      tester.takeException(),
      isNull,
      reason: 'Ensure visible details button',
    );
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsOneWidget);
    expect(find.text('OFFICER CONSULTATION'), findsOneWidget);
    expect(find.text('Sunil Jayaratne'), findsOneWidget);
    expect(find.text('National ID (NIC):'), findsOneWidget);
    expect(find.text('198421456789'), findsOneWidget);
    expect(find.text('PROCESSING & REVIEW LIFECYCLE'), findsOneWidget);
    expect(find.text('OFFICER REMARKS & AUDIT LOG'), findsOneWidget);
    expect(find.text('ATTACHED VERIFICATION DOCUMENTS (3)'), findsOneWidget);
    expect(find.text('Survey_Plan_Hom...'), findsOneWidget);
    expect(find.text('NIC_Front_Back.jpg'), findsOneWidget);
    expect(find.text('Download Official Pass Slip'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('close-consultation-dossier')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Assessment Tax consultation opens its rescheduled dossier', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    final detailsButton = find.byKey(
      const ValueKey('booking-details-PS-2026-0850'),
    );
    await tester.ensureVisible(detailsButton);
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();

    expect(find.text('Mrs. Jayani Fernando'), findsWidgets);
    expect(find.text('Dhammika Silva'), findsOneWidget);
    expect(find.text('197512345678'), findsOneWidget);
    expect(find.text('0769876543'), findsOneWidget);
    expect(find.text('3. Rescheduled by Reviewing Officer'), findsOneWidget);
    expect(find.text('Pending session fulfilment.'), findsOneWidget);
    expect(find.text('ATTACHED VERIFICATION DOCUMENTS (2)'), findsOneWidget);
    expect(find.text('Title_Deed_Copy.pdf'), findsOneWidget);
    expect(find.text('Previous_Tax_Rec...'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('close-consultation-dossier')));
    await tester.pumpAndSettle();
  });

  testWidgets('Trade license consultation opens its rejection dossier', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    final detailsButton = find.byKey(
      const ValueKey('booking-details-PS-2026-0855'),
    );
    await tester.ensureVisible(detailsButton);
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();

    expect(find.text('Rejection Notice'), findsOneWidget);
    expect(find.text('Kasun Abeyratne'), findsOneWidget);
    expect(find.text('198856789012'), findsOneWidget);
    expect(find.text('3. Application Rejected'), findsOneWidget);
    expect(find.text('ATTACHED VERIFICATION DOCUMENTS (1)'), findsOneWidget);
    expect(find.text('Business_Registra...'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('close-consultation-dossier')));
    await tester.pumpAndSettle();
  });

  testWidgets('COC consultation opens its completed dossier', (tester) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    final detailsButton = find.byKey(
      const ValueKey('booking-details-PS-2026-0830'),
    );
    await tester.ensureVisible(detailsButton);
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();

    expect(find.text('Consultation / Reservation Concluded'), findsOneWidget);
    expect(find.text('Chaminda Rathnayake'), findsOneWidget);
    expect(find.text('198124567890'), findsOneWidget);
    expect(find.text('4. Consultation / Event Concluded'), findsOneWidget);
    expect(find.text('ATTACHED VERIFICATION DOCUMENTS (2)'), findsOneWidget);
    expect(find.text('Approved_Plan_Dr...'), findsOneWidget);
    expect(find.text('Site_Engineer_Cle...'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('close-consultation-dossier')));
    await tester.pumpAndSettle();
  });

  testWidgets('Pending Building Plan opens its review dossier', (tester) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    final detailsButton = find.byKey(
      const ValueKey('booking-details-PS-2026-0862'),
    );
    await tester.ensureVisible(detailsButton);
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();

    expect(find.text('Manoja Wickramaratne'), findsOneWidget);
    expect(find.text('199267890123'), findsOneWidget);
    expect(find.text('3. Awaiting Review Decision'), findsOneWidget);
    expect(find.text('Citizen Gateway Portal'), findsOneWidget);
    expect(find.text('ATTACHED VERIFICATION DOCUMENTS (1)'), findsOneWidget);
    expect(find.text('Land_Subdivision_...'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('close-consultation-dossier')));
    await tester.pumpAndSettle();
  });

  testWidgets('Assessment Tax no-show opens its booking dossier', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    final detailsButton = find.byKey(
      const ValueKey('booking-details-PS-2026-0815'),
    );
    await tester.ensureVisible(detailsButton);
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();

    expect(find.text('Lalith Samarasinghe'), findsOneWidget);
    expect(find.text('197023456789'), findsOneWidget);
    expect(find.text('0779988776'), findsOneWidget);
    expect(find.text('3. Awaiting Review Decision'), findsOneWidget);
    expect(
      find.text('Token called 3 times at Counter 02. No citizen response.'),
      findsOneWidget,
    );
    expect(find.text('ATTACHED VERIFICATION DOCUMENTS (1)'), findsOneWidget);
    expect(find.text('Tax_Notice_2025_...'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('close-consultation-dossier')));
    await tester.pumpAndSettle();
  });

  testWidgets('Community event opens its facility reservation dossier', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    await tester.tap(find.text('Facility Reservations'));
    await tester.pumpAndSettle();

    final detailsButton = find.byKey(
      const ValueKey('booking-details-PS-FB-2026-0014'),
    );
    await tester.ensureVisible(detailsButton);
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();

    expect(find.text('FACILITY RESERVATION'), findsOneWidget);
    expect(find.text('Nadeeka Perera'), findsOneWidget);
    expect(find.text('199071234567'), findsOneWidget);
    expect(find.text('FINANCIAL TARIFF & PAYMENT BREAKDOWN'), findsOneWidget);
    expect(find.text('Rs. 35,000'), findsOneWidget);
    expect(find.text('Rs. 15,000'), findsOneWidget);
    expect(find.text('✓ PAID (Reconciled)'), findsOneWidget);
    expect(find.text('ATTACHED VERIFICATION DOCUMENTS (2)'), findsOneWidget);
    expect(find.text('Event_Proposal.pdf'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('close-consultation-dossier')));
    await tester.pumpAndSettle();
  });

  testWidgets('Cremation reservation opens its pending dossier', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    await tester.tap(find.text('Facility Reservations'));
    await tester.pumpAndSettle();

    final detailsButton = find.byKey(
      const ValueKey('booking-details-PS-FB-2026-0018'),
    );
    await tester.ensureVisible(detailsButton);
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();

    expect(find.text('FACILITY RESERVATION'), findsOneWidget);
    expect(find.text('FINANCIAL TARIFF & PAYMENT BREAKDOWN'), findsOneWidget);
    expect(find.text('Rs. 8,500'), findsOneWidget);
    expect(find.text('Rs. 0'), findsOneWidget);
    expect(find.text('3. Awaiting Review Decision'), findsOneWidget);
    expect(find.text('Public Health Department'), findsOneWidget);
    expect(find.text('ATTACHED VERIFICATION DOCUMENTS (2)'), findsOneWidget);
    expect(find.text('Death_Certificate_...'), findsOneWidget);
    expect(find.text('Disposal_Permit_Si...'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('close-consultation-dossier')));
    await tester.pumpAndSettle();
  });

  testWidgets('Sports tournament opens its facility reservation dossier', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    await tester.tap(find.text('Facility Reservations'));
    await tester.pumpAndSettle();

    final detailsButton = find.byKey(
      const ValueKey('booking-details-PS-FB-2026-0022'),
    );
    await tester.ensureVisible(detailsButton);
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();

    expect(find.text('FACILITY RESERVATION'), findsOneWidget);
    expect(find.text('FINANCIAL TARIFF & PAYMENT BREAKDOWN'), findsOneWidget);
    expect(find.text('Rs. 15,000'), findsOneWidget);
    expect(find.text('Rs. 5,000'), findsOneWidget);
    expect(find.text('Sports & Recreation Officer'), findsOneWidget);
    expect(
      find.text('Fixture approved. Pavilion key handover on Nov 01 afternoon.'),
      findsOneWidget,
    );
    expect(find.text('Schools_Cricket_A...'), findsOneWidget);
    expect(find.text('Match_Schedule_...'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('close-consultation-dossier')));
    await tester.pumpAndSettle();
  });

  testWidgets('Community Welfare opens its water bowser dossier', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: AppointmentsPage(languageCode: 'en', openMyBookings: true),
      ),
    );
    await tester.tap(find.text('Facility Reservations'));
    await tester.pumpAndSettle();

    final detailsButton = find.byKey(
      const ValueKey('booking-details-PS-FB-2026-0025'),
    );
    await tester.ensureVisible(detailsButton);
    await tester.tap(detailsButton);
    await tester.pumpAndSettle();

    expect(find.text('FACILITY RESERVATION'), findsOneWidget);
    expect(find.text('Ven. Dhammananda Thero'), findsOneWidget);
    expect(find.text('196812345678'), findsOneWidget);
    expect(find.text('FINANCIAL TARIFF & PAYMENT BREAKDOWN'), findsOneWidget);
    expect(find.text('Rs. 4,500'), findsOneWidget);
    expect(find.text('Water Supply Superintendent'), findsOneWidget);
    expect(
      find.text('Vehicle #WP-NB-4512 assigned with driver K. Silva.'),
      findsOneWidget,
    );
    expect(find.text('Temple_Committe...'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('close-consultation-dossier')));
    await tester.pumpAndSettle();
  });

  testWidgets('Letter Requests dashboard card opens the letters overview', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'en')),
    );
    await tester.tap(find.text('Letter Requests'));
    await tester.pumpAndSettle();

    expect(
      find.text('Citizen Letters & Correspondence Portal'),
      findsOneWidget,
    );
    expect(find.text('PORTAL OVERVIEW'), findsOneWidget);
    expect(find.text('MY LETTERS (5)'), findsOneWidget);
    expect(find.text('SUBMIT LETTER'), findsOneWidget);
    expect(find.text('Pending Review & Routing'), findsOneWidget);
    expect(find.text('Building Permit approval Letter'), findsOneWidget);
    final submitCard = tester.getSize(
      find.byKey(const ValueKey('letters-quick-submit')),
    );
    final inquiryCard = tester.getSize(
      find.byKey(const ValueKey('letters-quick-inquiries')),
    );
    final myLettersCard = tester.getSize(
      find.byKey(const ValueKey('letters-quick-my-letters')),
    );
    expect(submitCard.width, closeTo(262.7, 1));
    expect(inquiryCard.width, closeTo(submitCard.width, 1));
    expect(myLettersCard.width, closeTo(submitCard.width, 1));
    expect(tester.takeException(), isNull);

    await tester.tap(find.byKey(const ValueKey('pending-letter-LTR-2267')));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    expect(
      find.text(
        'Request for official approval on the building plan submitted for residential construction at Homagama.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Close Dossier'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('pending-letter-LTR-2249')));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    expect(
      find.text(
        'Request for land ownership confirmation certificate for validation of inheritance registry.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Close Dossier'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('pending-letter-LTR-2229')));
    await tester.pumpAndSettle();
    final dossier = find.byType(Dialog);
    expect(dossier, findsOneWidget);
    expect(
      find.descendant(
        of: dossier,
        matching: find.text('Property valuation notice'),
      ),
      findsNWidgets(2),
    );
    expect(find.text('Under Departmental Review'), findsOneWidget);
    expect(
      find.text(
        'Departmental reviewer is assessing the request against municipal bylaws.',
      ),
      findsOneWidget,
    );
    expect(find.text('SECRETARIAT ROUTING & REVIEW LIFECYCLE'), findsOneWidget);
    expect(find.text('Download Official Pass Slip'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('close-letter-dossier')));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Draft Letter'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('submit-letter-panel')), findsOneWidget);
    expect(
      find.text('Submit Official Correspondence & Letter Request'),
      findsOneWidget,
    );
    await tester.tap(find.text('← Back to Letter Requests'));
    await tester.pumpAndSettle();
    expect(find.text('Quick Services'), findsOneWidget);

    await tester.tap(find.text('MY LETTERS (5)'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('my-letters-panel')), findsOneWidget);
    expect(find.text('My Submitted Correspondence & Requests'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('letter-record-LTR-2267')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('letter-record-LTR-2260')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('letter-record-LTR-2249')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('letter-record-LTR-2230')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('letter-record-LTR-2229')),
      findsOneWidget,
    );

    final buildingPermitRecord = find.byKey(
      const ValueKey('letter-record-LTR-2267'),
    );
    await tester.tap(
      find.descendant(of: buildingPermitRecord, matching: find.text('Letter')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Official Letter Format'), findsOneWidget);
    expect(find.text('My No:'), findsOneWidget);
    expect(find.text('LTR-2267'), findsWidgets);
    expect(find.text('Building Permit approval Letter'), findsWidgets);
    expect(find.text('DESCRIPTION / REQUEST DETAILS:'), findsOneWidget);
    expect(find.text('CURRENT STATUS:'), findsOneWidget);
    expect(find.text('ADDITIONAL NOTES:'), findsOneWidget);
    expect(find.text('Citizen: Chaminda Perera'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey('close-official-letter')));
    await tester.pumpAndSettle();

    final waterLetterRecord = find.byKey(
      const ValueKey('letter-record-LTR-2260'),
    );
    await tester.tap(
      find.descendant(of: waterLetterRecord, matching: find.text('Letter')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Official Letter Format'), findsOneWidget);
    expect(find.text('LTR-2260'), findsWidgets);
    expect(find.text('Water connection inquiry response'), findsWidgets);
    expect(find.text('Water and utilities'), findsWidgets);
    expect(find.text('Resolved'), findsWidgets);
    expect(
      find.text(
        'Approved. The certificate has been issued and is available for download.',
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey('close-official-letter')));
    await tester.pumpAndSettle();

    final landOwnershipRecord = find.byKey(
      const ValueKey('letter-record-LTR-2249'),
    );
    await tester.tap(
      find.descendant(of: landOwnershipRecord, matching: find.text('Letter')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Official Letter Format'), findsOneWidget);
    expect(find.text('LTR-2249'), findsWidgets);
    expect(find.text('Land ownership confirmation'), findsWidgets);
    expect(find.text('Land and property'), findsWidgets);
    expect(find.text('In Transit'), findsWidgets);
    expect(
      find.text(
        'Documents verified. Hard copy has been dispatched to applicant.',
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey('close-official-letter')));
    await tester.pumpAndSettle();

    final taxExemptionRecord = find.byKey(
      const ValueKey('letter-record-LTR-2230'),
    );
    await tester.ensureVisible(taxExemptionRecord);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(of: taxExemptionRecord, matching: find.text('Letter')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Official Letter Format'), findsOneWidget);
    expect(find.text('LTR-2230'), findsWidgets);
    expect(find.text('Tax exemption request'), findsWidgets);
    expect(find.text('Tax and finance'), findsWidgets);
    expect(find.text('Returned'), findsWidgets);
    expect(
      find.text(
        'Please attach a valid income declaration statement certified by your Grama Niladhari.',
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey('close-official-letter')));
    await tester.pumpAndSettle();

    final valuationNoticeRecord = find.byKey(
      const ValueKey('letter-record-LTR-2229'),
    );
    await tester.ensureVisible(valuationNoticeRecord);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(of: valuationNoticeRecord, matching: find.text('Letter')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Official Letter Format'), findsOneWidget);
    expect(find.text('LTR-2229'), findsWidgets);
    expect(find.text('Property valuation notice'), findsWidgets);
    expect(find.text('Land and property'), findsWidgets);
    expect(find.text('In review'), findsWidgets);
    expect(
      find.text('Awaiting valuation officer visit to local property area.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey('close-official-letter')));
    await tester.pumpAndSettle();

    final resolvedFilter = find.text('Resolved').first;
    await tester.ensureVisible(resolvedFilter);
    await tester.tap(resolvedFilter);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('letter-record-LTR-2260')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('letter-record-LTR-2267')), findsNothing);
    await tester.tap(find.text('All').first);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('letters-search-field')),
      'tax exemption',
    );
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('letter-record-LTR-2230')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('letter-record-LTR-2260')), findsNothing);

    await tester.tap(find.text('SUBMIT LETTER'));
    await tester.pumpAndSettle();
    final submitPanel = find.byKey(const ValueKey('submit-letter-panel'));
    expect(submitPanel, findsOneWidget);
    expect(tester.getSize(submitPanel).width, closeTo(638, 1));
    expect(
      find.text('Submit Official Correspondence & Letter Request'),
      findsOneWidget,
    );
    expect(find.text('SENDER / CITIZEN IDENTIFICATION'), findsOneWidget);
    expect(find.text('DEPARTMENTAL ROUTING & RECIPIENT'), findsOneWidget);
    expect(find.text('LETTER CONTENT & DOCUMENTATION'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('letter-sender-name-field')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('letter-mobile-field')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('letter-department-dropdown')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('letter-urgency-dropdown')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('letter-body-field')), findsOneWidget);
    expect(find.text('Click to upload or drag & drop files'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('submit-official-letter')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);

    final submitButton = find.byKey(const ValueKey('submit-official-letter'));
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pumpAndSettle();
    expect(
      find.text('Complete all required fields before submitting.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Pending appointment dashboard card opens My Bookings', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'en')),
    );
    await tester.tap(find.text('PENDING APPOINTMENT'));
    await tester.pumpAndSettle();

    expect(find.text('My Bookings & Tracking Passes'), findsOneWidget);
    expect(
      tester.getSize(find.byKey(const ValueKey('my-bookings-panel'))).width,
      closeTo(638, 1),
    );
    expect(find.text('Officer Consultations'), findsOneWidget);
    expect(find.text('Facility Reservations'), findsOneWidget);
    expect(find.text('PORTAL OVERVIEW'), findsOneWidget);
    expect(find.text('Contact Information'), findsOneWidget);

    await tester.tap(find.text('PORTAL OVERVIEW'));
    await tester.pumpAndSettle();
    expect(find.text('Citizen Appointments & Reservations'), findsOneWidget);
    expect(find.text('Quick Services'), findsOneWidget);
    expect(find.text('Upcoming Bookings & Reservations'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Schedule appointment matches the desktop form layout', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: AppointmentsPage(languageCode: 'en')),
    );
    await tester.tap(find.text('SCHEDULE APPOINTMENT'));
    await tester.pumpAndSettle();

    expect(find.text('Schedule an Appointment'), findsOneWidget);
    expect(find.text('STEP 1: SELECT DEPARTMENT'), findsOneWidget);
    expect(find.text('STEP 2: SELECT OFFICIAL'), findsOneWidget);
    expect(find.text('STEP 3: SELECT DATE & TIME'), findsOneWidget);
    expect(find.text('STEP 4: PURPOSE OF MEETING'), findsOneWidget);
    final departmentStep = tester.getSize(
      find.byKey(const ValueKey('appointment-step-department')),
    );
    final officialStep = tester.getSize(
      find.byKey(const ValueKey('appointment-step-official')),
    );
    final dateTimeStep = tester.getSize(
      find.byKey(const ValueKey('appointment-step-datetime')),
    );
    final purposeStep = tester.getSize(
      find.byKey(const ValueKey('appointment-step-purpose')),
    );
    expect(departmentStep.width, greaterThan(800));
    expect(officialStep.width, closeTo(dateTimeStep.width, 1));
    expect(officialStep.width / purposeStep.width, closeTo(59 / 41, 0.02));
    expect(
      tester
          .getSize(
            find.byKey(const ValueKey('appointment-department-planning')),
          )
          .width,
      greaterThan(160),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Reserve facility matches the desktop catalog grid', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: AppointmentsPage(languageCode: 'en')),
    );
    final reserveFacility = find.text('RESERVE FACILITY');
    final horizontalScrollable = find.byWidgetPredicate(
      (widget) =>
          widget is Scrollable &&
          (widget.axisDirection == AxisDirection.right ||
              widget.axisDirection == AxisDirection.left),
    );
    await tester.dragUntilVisible(
      reserveFacility,
      horizontalScrollable,
      const Offset(-300, 0),
    );
    await tester.tap(reserveFacility);
    await tester.pumpAndSettle();

    expect(find.text('FILTER ASSETS'), findsOneWidget);
    expect(find.text('Search facilities...'), findsOneWidget);
    expect(find.text('Reserve Community Facilities'), findsOneWidget);
    expect(find.text('Capacity (High to Low)'), findsOneWidget);
    for (final image in [
      'central_town_hall',
      'sports_ground',
      'crematorium',
      'water_bowser',
      'funeral_hall',
      'gully_bowser',
    ]) {
      expect(
        find.image(AssetImage('assets/facilities/$image.png')),
        findsOneWidget,
      );
    }

    final hallCard = find.byKey(
      const ValueKey('facility-card-central-town-hall'),
    );
    final groundCard = find.byKey(
      const ValueKey('facility-card-sports-ground'),
    );
    final crematoriumCard = find.byKey(
      const ValueKey('facility-card-crematorium'),
    );
    final hallPosition = tester.getTopLeft(hallCard);
    final groundPosition = tester.getTopLeft(groundCard);
    final crematoriumPosition = tester.getTopLeft(crematoriumCard);

    expect(tester.getSize(hallCard).width, greaterThan(180));
    expect(hallPosition.dx, lessThan(groundPosition.dx));
    expect(groundPosition.dx, lessThan(crematoriumPosition.dx));
    expect(hallPosition.dy, closeTo(groundPosition.dy, 1));
    expect(hallPosition.dy, closeTo(crematoriumPosition.dy, 1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Mobile reserve facility filter includes clear all filters', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: AppointmentsPage(languageCode: 'en')),
    );
    final reserveFacility = find.text('RESERVE FACILITY');
    final horizontalScrollable = find.byWidgetPredicate(
      (widget) =>
          widget is Scrollable &&
          (widget.axisDirection == AxisDirection.right ||
              widget.axisDirection == AxisDirection.left),
    );
    await tester.dragUntilVisible(
      reserveFacility,
      horizontalScrollable,
      const Offset(-300, 0),
    );
    await tester.tap(reserveFacility);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Filter assets'));
    await tester.pumpAndSettle();

    final clearButton = find.byKey(const ValueKey('clear-facility-filters'));
    expect(clearButton, findsOneWidget);
    expect(find.text('Clear All Filters'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(find.byType(Checkbox).first).value, isTrue);

    await tester.tap(clearButton);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(find.byType(Checkbox).first).value, isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('English services page matches the portal and filters services', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: ServicesPage(languageCode: 'en')),
    );

    expect(find.text('Digital Citizen Services'), findsOneWidget);
    expect(find.text('FILTER ASSETS'), findsOneWidget);
    expect(find.text('Search facilities...'), findsOneWidget);
    expect(find.text('Citizen Complaints'), findsOneWidget);
    expect(find.text('Facility Booking'), findsOneWidget);
    expect(find.text('Letter Requests'), findsOneWidget);
    expect(find.text('Contact Information'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.enterText(find.byType(TextField), 'residency proofs');
    await tester.pumpAndSettle();
    expect(find.text('Letter Requests'), findsOneWidget);
    expect(find.text('Citizen Complaints'), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Letter Requests'));
    await tester.pumpAndSettle();
    expect(
      find.text('Citizen Letters & Correspondence Portal'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Compact portal header shows the selected section name', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: ServicesPage(languageCode: 'en')),
    );
    expect(
      find.descendant(
        of: find.byType(PortalHeader),
        matching: find.text('Services'),
      ),
      findsOneWidget,
    );

    await tester.pumpWidget(
      const MaterialApp(home: ApplicationsPage(languageCode: 'en')),
    );
    expect(
      find.descendant(
        of: find.byType(PortalHeader),
        matching: find.text('Applications'),
      ),
      findsOneWidget,
    );

    await tester.pumpWidget(
      const MaterialApp(home: PaymentsPage(languageCode: 'en')),
    );
    expect(
      find.descendant(
        of: find.byType(PortalHeader),
        matching: find.text('Payments'),
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Social header icons use brand glyphs and hover animation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: PortalHeader())),
    );
    final header = find.byType(PortalHeader);
    final instagram = find.descendant(
      of: header,
      matching: find.byKey(const ValueKey('social-instagram')),
    );

    expect(instagram, findsOneWidget);
    expect(
      find.descendant(
        of: header,
        matching: find.byKey(const ValueKey('social-facebook')),
      ),
      findsOneWidget,
    );
    final faIcons = tester.widgetList<FaIcon>(find.byType(FaIcon));
    expect(
      faIcons.any(
        (icon) => icon.icon?.codePoint == FontAwesomeIcons.whatsapp.codePoint,
      ),
      isTrue,
    );
    expect(
      find.descendant(
        of: header,
        matching: find.byKey(const ValueKey('social-youtube')),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: header,
        matching: find.byIcon(Icons.camera_alt_outlined),
      ),
      findsNothing,
    );

    final scaleFinder = find.descendant(
      of: instagram,
      matching: find.byType(AnimatedScale),
    );
    expect(tester.widget<AnimatedScale>(scaleFinder).scale, 1);

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    await gesture.moveTo(tester.getCenter(instagram));
    await tester.pumpAndSettle();
    expect(tester.widget<AnimatedScale>(scaleFinder).scale, 1.12);
    await gesture.removePointer();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Login page uses header without dashboard navigation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    expect(find.byType(PortalHeader), findsOneWidget);
    expect(find.byType(PopupMenuButton<String>), findsNothing);
    expect(find.text('Dashboard'), findsNothing);
    expect(find.text('Civilian Login'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Standalone account pages use the shared portal header', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(500, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: RegistrationDocumentsPage()),
    );
    expect(find.byType(PortalHeader), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(home: OtpVerificationPage(contact: '+94 71 234 5678')),
    );
    expect(find.byType(PortalHeader), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: LanguageSelectionPage()));
    expect(find.byType(PortalHeader), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('English My Applications records use English permit names', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: ApplicationsPage(languageCode: 'en')),
    );

    await tester.tap(find.text('My Applications').first);
    await tester.pumpAndSettle();

    expect(
      find.text('Promotional Advertisement Display Permit'),
      findsOneWidget,
    );
    expect(
      find.text('ප්‍රචාරක දැන්වීම් සහ ප්‍රදර්ශන පුවරු අවසර පත්‍රය'),
      findsNothing,
    );
    expect(
      find.text('Commercial & Emergency Waste Removal Permit'),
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
        matching: find.text('Promotional Advertisement Display Permit'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('English My Applications shows desktop tracking table', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: ApplicationsPage(languageCode: 'en')),
    );
    await tester.tap(find.text('My Applications').first);
    await tester.pumpAndSettle();

    expect(find.text('Citizen Application Portal'), findsOneWidget);
    expect(find.text('TOTAL APPLICATIONS'), findsOneWidget);
    expect(find.text('APPLICATION ID'), findsOneWidget);
    expect(find.text('DATE SUBMITTED'), findsOneWidget);
    expect(find.text('CATEGORY'), findsOneWidget);
    expect(find.text('STATUS'), findsOneWidget);
    expect(find.text('ACTION'), findsOneWidget);
    expect(
      find.text('Promotional Advertisement Display Permit'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('English application catalog opens an English form', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: ApplicationsPage(languageCode: 'en')),
    );

    expect(find.text('Digital Citizen Applications & Permits'), findsOneWidget);
    expect(find.text('Apply for Permits'), findsOneWidget);
    expect(find.text('FILTER APPLICATIONS'), findsOneWidget);
    expect(find.text('Search applications...'), findsOneWidget);
    expect(
      find.text('Promotional Advertisement Display Permit'),
      findsOneWidget,
    );
    expect(find.text('Apply Online').first, findsOneWidget);
    expect(find.text('Contact Information'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(
      find.text('Promotional Advertisement Display Permit').first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Applicant Information (01 - 04)'), findsOneWidget);
    expect(find.text('Advertising Location Details (05 - 06)'), findsOneWidget);
  });

  testWidgets('English payments page opens utility payment services', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: PaymentsPage(languageCode: 'en')),
    );

    expect(find.text('Make a payment'), findsOneWidget);
    expect(find.text('Utility'), findsOneWidget);
    expect(find.text('Miscellaneous'), findsOneWidget);
    expect(find.text('Need a history of your transactions?'), findsOneWidget);
    expect(find.text('Help & Support'), findsOneWidget);
    expect(find.text('Contact Information'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Utility').first);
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

    expect(find.text('Citizen Complaints & Civic Redressal'), findsOneWidget);
    expect(find.text('Active Complaints & Inquiries'), findsOneWidget);
    expect(
      find.text('Cracked municipal retaining wall near bus halt'),
      findsOneWidget,
    );
    await tester.tap(find.text('MY COMPLAINTS (4)'));
    await tester.pumpAndSettle();
    expect(find.text('Registered Citizen Complaints'), findsOneWidget);
    expect(find.text('TOTAL COMPLAINTS'), findsOneWidget);
    expect(find.text('PENDING REVIEW'), findsOneWidget);
    expect(find.text('UNDER REMEDIATION'), findsOneWidget);
    expect(find.text('RESOLVED & CLOSED'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('registered-complaint-CMP-2026-025')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('registered-complaint-CMP-2026-018')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('registered-complaint-CMP-2026-008')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('registered-complaint-CMP-2026-002')),
      findsOneWidget,
    );

    final submitComplaint = find.byKey(const ValueKey('file-new-complaint'));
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
    tester.view.physicalSize = const Size(500, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'si')),
    );

    await tester.tap(find.byIcon(Icons.menu_rounded));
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
    tester.view.physicalSize = const Size(500, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'si')),
    );

    await tester.tap(find.byIcon(Icons.menu_rounded));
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
    expect(find.text('පුරවැසි හමුවීම් සහ වෙන්කිරීම්'), findsOneWidget);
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
    expect(find.text('නිලධාරී හමුවීම්'), findsOneWidget);
    expect(find.text('පහසුකම් වෙන්කිරීම්'), findsOneWidget);
    expect(find.textContaining('PS-2026-0842'), findsOneWidget);
    expect(find.textContaining('PS-2026-0850'), findsOneWidget);
    expect(find.text('අනුමතයි'), findsOneWidget);
    expect(find.text('ප්‍රතික්ෂේපිතයි'), findsOneWidget);
    expect(find.text('සම්පූර්ණයි'), findsOneWidget);
    expect(find.text('අපේක්ෂාවෙන්'), findsOneWidget);

    await tester.tap(find.text('පහසුකම් වෙන්කිරීම්'));
    await tester.pumpAndSettle();
    expect(find.textContaining('PS-FB-2026-0014'), findsOneWidget);
    expect(find.textContaining('PS-FB-2026-0018'), findsOneWidget);
    expect(find.textContaining('PS-2026-0842'), findsNothing);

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
    final officialCard = find.byKey(
      const ValueKey('appointment-official-priyantha'),
    );
    await tester.ensureVisible(officialCard);
    await tester.tap(officialCard);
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

    expect(find.text('පුරවැසි පැමිණිලි සහ මහජන සහන'), findsOneWidget);
    expect(find.text('ක්‍රියාත්මක පැමිණිලි සහ විමසීම්'), findsOneWidget);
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
    expect(find.text('ලියාපදිංචි පුරවැසි පැමිණිලි'), findsOneWidget);
    expect(find.text('මුළු පැමිණිලි'), findsOneWidget);
    expect(find.text('CMP-2026-025'), findsOneWidget);

    final getStarted = find.byKey(const ValueKey('file-new-complaint'));
    await tester.ensureVisible(getStarted);
    await tester.tap(getStarted);
    await tester.pumpAndSettle();
    expect(
      find.text('පුරවැසි පැමිණිල්ලක් සහ සහන ඉල්ලීමක් ඉදිරිපත් කරන්න'),
      findsOneWidget,
    );
    final cancelFromMyTab = find.text('අවලංගු කරන්න').last;
    await tester.ensureVisible(cancelFromMyTab);
    await tester.tap(cancelFromMyTab);
    await tester.pumpAndSettle();
    await tester.tap(find.text('ද්වාර සාරාංශය'));
    await tester.pumpAndSettle();

    final reportOnline = find.text('මාර්ගගතව වාර්තා කරන්න');
    await tester.ensureVisible(reportOnline);
    await tester.tap(reportOnline);
    await tester.pumpAndSettle();
    expect(
      find.text('පුරවැසි පැමිණිල්ලක් සහ සහන ඉල්ලීමක් ඉදිරිපත් කරන්න'),
      findsOneWidget,
    );
    final cancelOnlineComplaint = find.text('අවලංගු කරන්න').last;
    await tester.ensureVisible(cancelOnlineComplaint);
    await tester.tap(cancelOnlineComplaint);
    await tester.pumpAndSettle();

    final lodgeRequest = find.text('ඉල්ලීමක් ඉදිරිපත් කරන්න →');
    await tester.ensureVisible(lodgeRequest);
    await tester.tap(lodgeRequest);
    await tester.pumpAndSettle();
    expect(
      find.text('පුරවැසි පැමිණිල්ලක් සහ සහන ඉල්ලීමක් ඉදිරිපත් කරන්න'),
      findsOneWidget,
    );
    final cancelLodgedComplaint = find.text('අවලංගු කරන්න').last;
    await tester.ensureVisible(cancelLodgedComplaint);
    await tester.tap(cancelLodgedComplaint);
    await tester.pumpAndSettle();

    await tester.tap(find.text('මගේ පැමිණිලි (4)').first);
    await tester.pumpAndSettle();

    expect(find.text('සමාලෝචනය සඳහා'), findsNWidgets(2));
    expect(find.text('මගේ පැමිණිලි (4)'), findsOneWidget);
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

    final fileNewComplaint = find.byKey(const ValueKey('file-new-complaint'));
    await tester.ensureVisible(fileNewComplaint);
    await tester.tap(fileNewComplaint);
    await tester.pumpAndSettle();
    expect(
      find.text('පුරවැසි පැමිණිල්ලක් සහ සහන ඉල්ලීමක් ඉදිරිපත් කරන්න'),
      findsOneWidget,
    );
    final cancelComplaint = find.text('අවලංගු කරන්න').last;
    await tester.ensureVisible(cancelComplaint);
    await tester.tap(cancelComplaint);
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

  testWidgets('Tamil dashboard and primary service pages are localized', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: HomePage(languageCode: 'ta')),
    );
    expect(find.text('முகப்பு'), findsWidgets);
    expect(find.text('சேவைகள்'), findsWidgets);
    expect(find.text('விண்ணப்பங்கள்'), findsWidgets);
    expect(find.text('கொடுப்பனவுகள்'), findsWidgets);

    await tester.tap(find.text('சேவைகள்').first);
    await tester.pumpAndSettle();
    expect(find.text('டிஜிட்டல் குடிமக்கள் சேவைகள்'), findsOneWidget);
    expect(find.text('குடிமக்கள் முறைப்பாடுகள்'), findsOneWidget);
  });

  testWidgets('Tamil applications and payments pages are localized', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1366, 768);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: ApplicationsPage(languageCode: 'ta')),
    );
    expect(find.text('டிஜிட்டல் குடிமக்கள் விண்ணப்பங்கள்'), findsOneWidget);
    expect(find.text('விண்ணப்பங்களைத் தேடுங்கள்...'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(home: PaymentsPage(languageCode: 'ta')),
    );
    await tester.pumpAndSettle();
    expect(find.text('கட்டணம் செலுத்தவும்'), findsOneWidget);
  });
}
