import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color _appointmentMaroon = Color(0xFF8C1538);
const Color _appointmentText = Color(0xFF111827);
const Color _appointmentGrey = Color(0xFF6B7280);

class AppointmentRequestForm extends StatefulWidget {
  final String languageCode;

  const AppointmentRequestForm({super.key, required this.languageCode});

  @override
  State<AppointmentRequestForm> createState() => _AppointmentRequestFormState();
}

class _AppointmentRequestFormState extends State<AppointmentRequestForm> {
  static const _departments = [
    {
      'id': 'planning',
      'en': 'Planning & Engineering',
      'si': 'සැලසුම් හා ඉංජිනේරු',
    },
    {'id': 'finance', 'en': 'Finance & Revenue', 'si': 'මුදල් හා ආදායම්'},
    {
      'id': 'health',
      'en': 'Public Health & Sanitation',
      'si': 'මහජන සෞඛ්‍ය හා සනීපාරක්ෂාව',
    },
    {
      'id': 'administration',
      'en': 'Administration & Licensing',
      'si': 'පරිපාලන හා බලපත්‍ර',
    },
  ];

  static const _officials = [
    {
      'id': 'priyantha',
      'department': 'planning',
      'nameEn': 'Eng. Priyantha Bandara',
      'nameSi': 'ඉංජි. ප්‍රියන්ත බණ්ඩාර',
      'roleEn': 'Chief Planning Engineer',
      'roleSi': 'ප්‍රධාන සැලසුම් ඉංජිනේරු',
    },
    {
      'id': 'jayani',
      'department': 'finance',
      'nameEn': 'Mrs. Jayani Fernando',
      'nameSi': 'ජයනි ප්‍රනාන්දු මහත්මිය',
      'roleEn': 'Chief Revenue Officer',
      'roleSi': 'ප්‍රධාන ආදායම් නිලධාරී',
    },
    {
      'id': 'rohan',
      'department': 'health',
      'nameEn': 'Dr. Rohan Wickramasinghe',
      'nameSi': 'වෛද්‍ය රොහාන් වික්‍රමසිංහ',
      'roleEn': 'Supervisory Public Health Inspector',
      'roleSi': 'මහජන සෞඛ්‍ය පරීක්ෂක අධීක්ෂක',
    },
    {
      'id': 'samarasinghe',
      'department': 'administration',
      'nameEn': 'Mr. K. Samarasinghe',
      'nameSi': 'කේ. සමරසිංහ මහතා',
      'roleEn': 'Senior Administrative Officer',
      'roleSi': 'ජ්‍යෙෂ්ඨ පරිපාලන නිලධාරී',
    },
  ];

  static const _slots = [
    (en: '09:00 AM - 09:30 AM', si: 'පෙ.ව. 09:00 - පෙ.ව. 09:30'),
    (en: '09:30 AM - 10:00 AM', si: 'පෙ.ව. 09:30 - පෙ.ව. 10:00'),
    (en: '10:00 AM - 10:30 AM', si: 'පෙ.ව. 10:00 - පෙ.ව. 10:30'),
    (en: '10:30 AM - 11:00 AM', si: 'පෙ.ව. 10:30 - පෙ.ව. 11:00'),
    (en: '11:00 AM - 11:30 AM', si: 'පෙ.ව. 11:00 - පෙ.ව. 11:30'),
    (en: '01:30 PM - 02:00 PM', si: 'ප.ව. 01:30 - ප.ව. 02:00'),
    (en: '02:00 PM - 02:30 PM', si: 'ප.ව. 02:00 - ප.ව. 02:30'),
    (en: '02:30 PM - 03:00 PM', si: 'ප.ව. 02:30 - ප.ව. 03:00'),
  ];
  static const _slotStartMinutes = [540, 570, 600, 630, 660, 810, 840, 870];

  final TextEditingController _purposeController = TextEditingController();
  late final DateTime _today;
  late DateTime _calendarMonth;
  DateTime? _selectedDate;
  String? _selectedDepartment;
  String? _selectedOfficial;
  int? _selectedSlot;
  PlatformFile? _attachment;

  bool get _isSinhala => widget.languageCode == 'si';

  String _text(String english, String sinhala) =>
      _isSinhala ? sinhala : english;

  @override
  void initState() {
    super.initState();
    _today = _dateOnly(DateTime.now());
    _calendarMonth = DateTime(_today.year, _today.month);
    _selectedDate = _firstAvailableDate();
  }

  @override
  void dispose() {
    _purposeController.dispose();
    super.dispose();
  }

  DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  bool _hasTimeRemainingToday() {
    final now = DateTime.now();
    final minutesSinceMidnight = now.hour * 60 + now.minute;
    return _slotStartMinutes.any((start) => start > minutesSinceMidnight);
  }

  DateTime? _firstAvailableDate() {
    for (var offset = 0; offset < 180; offset++) {
      final date = _today.add(Duration(days: offset));
      if (date.weekday >= DateTime.monday &&
          date.weekday <= DateTime.friday &&
          (offset != 0 || _hasTimeRemainingToday())) {
        return date;
      }
    }
    return null;
  }

  bool _isAvailableDate(DateTime date) {
    final normalizedDate = _dateOnly(date);
    final lastAvailableDate = _today.add(const Duration(days: 180));
    return !normalizedDate.isBefore(_today) &&
        !normalizedDate.isAfter(lastAvailableDate) &&
        date.weekday >= DateTime.monday &&
        date.weekday <= DateTime.friday &&
        (!_sameDate(_today, date) || _hasTimeRemainingToday());
  }

  bool _sameDate(DateTime? first, DateTime second) =>
      first != null &&
      first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;

  List<Map<String, String>> get _visibleOfficials {
    if (_selectedDepartment == null) return _officials;
    return _officials
        .where((official) => official['department'] == _selectedDepartment)
        .toList();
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
    return (_isSinhala ? sinhala : english)[month - 1];
  }

  void _showMessage(String english, String sinhala) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(_text(english, sinhala))));
  }

  Future<void> _pickAttachment() async {
    final PlatformFile? file;
    try {
      file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['pdf', 'doc', 'docx', 'png', 'jpg', 'jpeg'],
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
    setState(() => _attachment = file);
  }

  void _requestAppointment() {
    if (_selectedDepartment == null) {
      _showMessage('Select a department first.', 'පළමුව අංශයක් තෝරන්න.');
      return;
    }
    if (_selectedOfficial == null) {
      _showMessage('Select an official.', 'නිලධාරියෙකු තෝරන්න.');
      return;
    }
    if (_selectedDate == null) {
      _showMessage('Select an appointment date.', 'හමුවීමේ දිනයක් තෝරන්න.');
      return;
    }
    if (_selectedSlot == null) {
      _showMessage(
        'Select an available time slot.',
        'ලබාගත හැකි වේලාවක් තෝරන්න.',
      );
      return;
    }
    if (_purposeController.text.trim().isEmpty) {
      _showMessage(
        'Describe the purpose of your meeting.',
        'හමුවීමේ අරමුණ සඳහන් කරන්න.',
      );
      return;
    }

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          _text('Appointment request', 'හමුවීම් ඉල්ලීම'),
          style: const TextStyle(
            color: _appointmentMaroon,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          _text(
            'Online appointment requests are not connected yet. Your details have not been submitted.',
            'මාර්ගගත හමුවීම් ඉල්ලීම් පහසුකම තවම සම්බන්ධ කර නැත. ඔබගේ තොරතුරු ඉදිරිපත් කර නොමැත.',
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

  Widget _stepCard({Key? key, required String title, required Widget child}) {
    return Container(
      key: key,
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF667085), width: 0.8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: _appointmentMaroon,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.25,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _departmentStep() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 760
            ? 4
            : constraints.maxWidth >= 520
            ? 2
            : 1;
        final gap = 10.0;
        final itemWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;

        return _stepCard(
          key: const ValueKey('appointment-step-department'),
          title: _text('STEP 1: SELECT DEPARTMENT', 'පියවර 1: අංශය තෝරන්න'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _text(
                  'Please choose the administrative department for your appointment.',
                  'ඔබගේ හමුව සඳහා අදාළ පරිපාලන අංශය තෝරන්න.',
                ),
                style: const TextStyle(color: _appointmentGrey, fontSize: 11),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final department in _departments)
                    SizedBox(
                      width: itemWidth,
                      child: _departmentOption(department),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _departmentOption(Map<String, String> department) {
    final id = department['id']!;
    final selected = _selectedDepartment == id;
    final label = department[_isSinhala ? 'si' : 'en']!;

    return InkWell(
      key: ValueKey('appointment-department-$id'),
      onTap: () {
        setState(() {
          _selectedDepartment = id;
          if (_officials.firstWhere(
                (official) => official['id'] == _selectedOfficial,
                orElse: () => const <String, String>{},
              )['department'] !=
              id) {
            _selectedOfficial = null;
          }
        });
      },
      borderRadius: BorderRadius.circular(7),
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? _appointmentMaroon.withValues(alpha: 0.05) : null,
          border: Border.all(
            color: selected ? _appointmentMaroon : const Color(0xFFE1E4E8),
          ),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  color: _appointmentText,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 18,
              color: selected ? _appointmentMaroon : const Color(0xFF98A2B3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _officialStep() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 400 ? 2 : 1;
        const gap = 10.0;
        final itemWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;

        return _stepCard(
          key: const ValueKey('appointment-step-official'),
          title: _text('STEP 2: SELECT OFFICIAL', 'පියවර 2: නිලධාරියා තෝරන්න'),
          child: Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final official in _visibleOfficials)
                SizedBox(width: itemWidth, child: _officialOption(official)),
            ],
          ),
        );
      },
    );
  }

  Widget _officialOption(Map<String, String> official) {
    final id = official['id']!;
    final selected = _selectedOfficial == id;
    final name = official[_isSinhala ? 'nameSi' : 'nameEn']!;
    final role = official[_isSinhala ? 'roleSi' : 'roleEn']!;
    final avatarColors = {
      'priyantha': const Color(0xFF568AA7),
      'jayani': const Color(0xFFB6753D),
      'rohan': const Color(0xFF6873C5),
      'samarasinghe': const Color(0xFF568A74),
    };

    return InkWell(
      key: ValueKey('appointment-official-$id'),
      onTap: () {
        setState(() {
          _selectedOfficial = id;
          _selectedDepartment ??= official['department'];
        });
      },
      borderRadius: BorderRadius.circular(7),
      child: Container(
        constraints: const BoxConstraints(minHeight: 60),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? _appointmentMaroon.withValues(alpha: 0.05) : null,
          border: Border.all(
            color: selected ? _appointmentMaroon : const Color(0xFFE1E4E8),
          ),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 17,
              backgroundColor: avatarColors[id],
              child: const Icon(Icons.person, size: 20, color: Colors.white),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _appointmentText,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    role,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _appointmentGrey,
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 5),
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 17,
              color: selected ? _appointmentMaroon : const Color(0xFF98A2B3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _calendar() {
    final firstOfMonth = DateTime(_calendarMonth.year, _calendarMonth.month, 1);
    final firstVisibleDate = firstOfMonth.subtract(
      Duration(days: firstOfMonth.weekday % 7),
    );
    final dayLabels = _isSinhala
        ? const ['ඉ', 'ස', 'අ', 'බ', 'බ්‍ර', 'සි', 'සෙ']
        : const ['SU', 'MO', 'TU', 'WE', 'TH', 'FR', 'SA'];
    final maxMonth = DateTime(_today.year, _today.month + 6);
    final canGoForward = _calendarMonth.isBefore(maxMonth);
    final canGoBack = _calendarMonth.isAfter(
      DateTime(_today.year, _today.month),
    );

    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD0D5DD)),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${_monthName(_calendarMonth.month)} ${_calendarMonth.year}',
                  style: const TextStyle(
                    color: _appointmentText,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: canGoBack
                    ? () => setState(() {
                        _calendarMonth = DateTime(
                          _calendarMonth.year,
                          _calendarMonth.month - 1,
                        );
                      })
                    : null,
                icon: const Icon(Icons.chevron_left, size: 17),
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 25,
                  height: 25,
                ),
              ),
              IconButton(
                onPressed: canGoForward
                    ? () => setState(() {
                        _calendarMonth = DateTime(
                          _calendarMonth.year,
                          _calendarMonth.month + 1,
                        );
                      })
                    : null,
                icon: const Icon(Icons.chevron_right, size: 17),
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 25,
                  height: 25,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              for (final label in dayLabels)
                Expanded(
                  child: Center(
                    child: Text(
                      label,
                      style: const TextStyle(
                        color: _appointmentGrey,
                        fontSize: 9,
                      ),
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
                    child: _calendarDate(
                      firstVisibleDate.add(Duration(days: week * 7 + weekday)),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _calendarDate(DateTime date) {
    final inMonth = date.month == _calendarMonth.month;
    final available = inMonth && _isAvailableDate(date);
    final selected = _sameDate(_selectedDate, date);
    final isToday = _sameDate(_today, date);

    return SizedBox(
      height: 31,
      child: Center(
        child: InkWell(
          onTap: available
              ? () => setState(() {
                  _selectedDate = date;
                  _selectedSlot = null;
                })
              : null,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 28,
            height: 28,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    color: selected ? _appointmentMaroon : Colors.transparent,
                    shape: BoxShape.circle,
                    border: isToday && !selected
                        ? Border.all(color: _appointmentMaroon, width: 1)
                        : null,
                  ),
                ),
                Text(
                  '${date.day}',
                  style: TextStyle(
                    color: selected
                        ? Colors.white
                        : available
                        ? _appointmentText
                        : inMonth
                        ? const Color(0xFFD0D5DD)
                        : const Color(0xFFE4E7EC),
                    fontSize: 10,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                if (available && !selected)
                  const Positioned(
                    bottom: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Color(0xFF18A058),
                        shape: BoxShape.circle,
                      ),
                      child: SizedBox(width: 3, height: 3),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool _isSlotBooked(int index) {
    final date = _selectedDate;
    if (date == null) return false;
    if (_sameDate(_today, date)) {
      final now = DateTime.now();
      final minutesSinceMidnight = now.hour * 60 + now.minute;
      if (_slotStartMinutes[index] <= minutesSinceMidnight) return true;
    }
    return (date.day + index) % 7 == 0;
  }

  Widget _timeSlot(int index) {
    final booked = _isSlotBooked(index);
    final selected = _selectedSlot == index;
    final label = _isSinhala ? _slots[index].si : _slots[index].en;

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: OutlinedButton(
        key: ValueKey('appointment-time-slot-$index'),
        onPressed: booked ? null : () => setState(() => _selectedSlot = index),
        style: OutlinedButton.styleFrom(
          alignment: Alignment.centerLeft,
          minimumSize: const Size.fromHeight(37),
          padding: const EdgeInsets.symmetric(horizontal: 9),
          foregroundColor: selected ? Colors.white : _appointmentText,
          backgroundColor: selected ? _appointmentMaroon : Colors.white,
          side: BorderSide(
            color: booked
                ? const Color(0xFFD0D5DD)
                : selected
                ? _appointmentMaroon
                : const Color(0xFF667085),
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        child: Text(
          booked ? '$label  •  ${_text('Booked', 'වෙන් කර ඇත')}' : label,
          style: TextStyle(
            fontSize: 10,
            color: booked
                ? _appointmentGrey
                : selected
                ? Colors.white
                : _appointmentText,
          ),
        ),
      ),
    );
  }

  Widget _dateTimeStep() {
    final date = _selectedDate;
    final selectedDateLabel = date == null
        ? _text('a date', 'දිනයක්')
        : _isSinhala
        ? '${date.day} ${_monthName(date.month)}'
        : '${_monthName(date.month)} ${date.day}${_daySuffix(date.day)}';

    return _stepCard(
      key: const ValueKey('appointment-step-datetime'),
      title: _text(
        'STEP 3: SELECT DATE & TIME',
        'පියවර 3: දිනය සහ වේලාව තෝරන්න',
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final calendar = _calendar();
          final slots = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _text(
                  'Available Slots for $selectedDateLabel',
                  '$selectedDateLabel සඳහා ලබාගත හැකි වේලාවන්',
                ),
                style: const TextStyle(
                  color: _appointmentText,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              for (var index = 0; index < _slots.length; index++)
                _timeSlot(index),
            ],
          );
          final legend = Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Wrap(
              spacing: 12,
              children: [
                _legendItem(
                  const Color(0xFF18A058),
                  _text('AVAILABLE', 'ලබාගත හැක'),
                ),
                _legendItem(
                  const Color(0xFFD0D5DD),
                  _text('BOOKED', 'වෙන් කර ඇත'),
                ),
              ],
            ),
          );

          if (constraints.maxWidth >= 400) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 7, child: Column(children: [calendar, legend])),
                const SizedBox(width: 14),
                Expanded(flex: 5, child: slots),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [calendar, legend, const SizedBox(height: 14), slots],
          );
        },
      ),
    );
  }

  String _daySuffix(int day) {
    if (day >= 11 && day <= 13) return 'th';
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            color: _appointmentGrey,
            fontSize: 8,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  Widget _purposeAndAttachment({bool fillHeight = false}) {
    return _stepCard(
      key: const ValueKey('appointment-step-purpose'),
      title: _text('STEP 4: PURPOSE OF MEETING', 'පියවර 4: හමුවීමේ අරමුණ'),
      child: Column(
        mainAxisAlignment: fillHeight
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _purposeController,
            minLines: 4,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              hintText: _text(
                'Briefly describe the reason for your appointment...',
                'ඔබගේ හමුවීමේ හේතුව කෙටියෙන් සඳහන් කරන්න...',
              ),
              hintStyle: const TextStyle(
                color: Color(0xFF98A2B3),
                fontSize: 11,
              ),
              contentPadding: const EdgeInsets.all(11),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Color(0xFFD0D5DD)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _text(
              'ATTACH DOCUMENTS / IMAGE (OPTIONAL)',
              'ලේඛන / ඡායාරූප අමුණන්න (විකල්ප)',
            ),
            style: const TextStyle(
              color: _appointmentGrey,
              fontSize: 9,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 7),
          InkWell(
            onTap: _pickAttachment,
            borderRadius: BorderRadius.circular(7),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 82),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFCFCFD),
                border: Border.all(
                  color: const Color(0xFFD0D5DD),
                  style: BorderStyle.solid,
                ),
                borderRadius: BorderRadius.circular(7),
              ),
              child: _attachment == null
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.cloud_upload_outlined,
                          color: _appointmentMaroon,
                          size: 20,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _text(
                            'Click to upload or select a file',
                            'ගොනුවක් තේරීමට මෙතැන ඔබන්න',
                          ),
                          style: const TextStyle(
                            color: _appointmentMaroon,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _text(
                            'PDF, DOC, DOCX, PNG, JPG up to 10 MB',
                            'PDF, DOC, DOCX, PNG, JPG — උපරිම 10 MB',
                          ),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: _appointmentGrey,
                            fontSize: 8,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        const Icon(
                          Icons.insert_drive_file_outlined,
                          color: _appointmentMaroon,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _attachment!.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: _appointmentText,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: _text('Remove file', 'ගොනුව ඉවත් කරන්න'),
                          onPressed: () => setState(() => _attachment = null),
                          icon: const Icon(Icons.close, size: 17),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: FilledButton(
              key: const ValueKey('appointment-submit-request'),
              onPressed: _requestAppointment,
              style: FilledButton.styleFrom(
                backgroundColor: _appointmentMaroon,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: Text(
                _text('REQUEST APPOINTMENT', 'හමුවීම ඉල්ලන්න'),
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWideForm(double maxWidth) {
    if (maxWidth < 740) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _officialStep(),
          const SizedBox(height: 16),
          _dateTimeStep(),
          const SizedBox(height: 16),
          _purposeAndAttachment(),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 59,
          child: Column(
            children: [
              _officialStep(),
              const SizedBox(height: 16),
              _dateTimeStep(),
            ],
          ),
        ),
        const SizedBox(width: 22),
        Expanded(
          flex: 41,
          child: SizedBox(
            height: maxWidth < 800 ? 660 : 622,
            child: _purposeAndAttachment(fillHeight: true),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _text('Schedule an Appointment', 'වේලාවක් වෙන් කරවා ගැනීම'),
            style: const TextStyle(
              color: _appointmentText,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, color: Color(0xFF667085)),
          const SizedBox(height: 18),
          _departmentStep(),
          const SizedBox(height: 18),
          _buildWideForm(constraints.maxWidth),
        ],
      ),
    );
  }
}
