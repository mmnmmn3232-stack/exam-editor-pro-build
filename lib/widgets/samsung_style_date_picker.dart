// The current Flutter SDK deprecates this import; retain it until the replacement
// package is available in the project's supported SDK range.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

const _monthsAr = <String>[
  'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
  'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
];
const _weekdaysAr = <String>[
  'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت',
];

String formatArabicExamDate(DateTime date) =>
    '${date.year}/${date.month}/${date.day} م';

/// Reads both the canonical year-first format and legacy day-first documents.
DateTime? parseStoredExamDate(String raw) {
  const western = '0123456789';
  const eastern = '٠١٢٣٤٥٦٧٨٩';
  final normalized = raw.split('').map((character) {
    final index = eastern.indexOf(character);
    return index < 0 ? character : western[index];
  }).join();
  final match = RegExp(r'(\d{1,4})\s*/\s*(\d{1,2})\s*/\s*(\d{1,4})')
      .firstMatch(normalized);
  if (match == null) return null;

  final first = match.group(1)!;
  final middle = match.group(2)!;
  final last = match.group(3)!;
  final year = first.length == 4 ? int.tryParse(first) : int.tryParse(last);
  final month = int.tryParse(middle);
  final day = first.length == 4 ? int.tryParse(last) : int.tryParse(first);
  if (year == null || month == null || day == null) return null;
  final parsed = DateTime(year, month, day);
  if (parsed.year != year || parsed.month != month || parsed.day != day) {
    return null;
  }
  return parsed;
}

Future<DateTime?> showSamsungStyleDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
}) {
  final selected = initialDate.isBefore(firstDate)
      ? firstDate
      : initialDate.isAfter(lastDate)
          ? lastDate
          : initialDate;
  return showModalBottomSheet<DateTime>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (_) => _SamsungDatePickerSheet(
      initialDate: selected,
      firstDate: firstDate,
      lastDate: lastDate,
    ),
  );
}

class _SamsungDatePickerSheet extends StatefulWidget {
  const _SamsungDatePickerSheet({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
  });
  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;

  @override
  State<_SamsungDatePickerSheet> createState() => _SamsungDatePickerSheetState();
}

class _SamsungDatePickerSheetState extends State<_SamsungDatePickerSheet> {
  late DateTime _date;
  late DateTime _month;
  bool _wheelMode = false;
  late final FixedExtentScrollController _dayWheel;
  late final FixedExtentScrollController _monthWheel;
  late final FixedExtentScrollController _yearWheel;

  bool get _dark => Theme.of(context).brightness == Brightness.dark;
  Color get _surface => _dark ? const Color(0xFF242424) : const Color(0xFFF1F1F1);
  Color get _ink => _dark ? Colors.white : const Color(0xFF171717);
  Color get _muted => _dark ? Colors.white38 : Colors.black38;
  static const _blue = Color(0xFF3478F6);
  int get _firstYear => widget.firstDate.year;
  int get _lastYear => widget.lastDate.year;

  @override
  void initState() {
    super.initState();
    _date = widget.initialDate;
    _month = DateTime(_date.year, _date.month);
    _dayWheel = FixedExtentScrollController(initialItem: _date.day - 1);
    _monthWheel = FixedExtentScrollController(initialItem: _date.month - 1);
    _yearWheel = FixedExtentScrollController(initialItem: _date.year - _firstYear);
  }

  @override
  void dispose() {
    _dayWheel.dispose();
    _monthWheel.dispose();
    _yearWheel.dispose();
    super.dispose();
  }

  int _days(int year, int month) => DateTime(year, month + 1, 0).day;

  bool _allowed(DateTime value) =>
      !value.isBefore(widget.firstDate) && !value.isAfter(widget.lastDate);

  void _syncWheels(DateTime value) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_wheelMode) {
        return;
      }
      _animate(_dayWheel, value.day - 1);
      _animate(_monthWheel, value.month - 1);
      _animate(_yearWheel, value.year - _firstYear);
    });
  }

  void _animate(FixedExtentScrollController controller, int index) {
    if (controller.hasClients) {
      controller.animateToItem(index,
          duration: const Duration(milliseconds: 160), curve: Curves.easeOut);
    }
  }

  void _setDate(DateTime value, {bool syncWheels = true}) {
    final next = value.isBefore(widget.firstDate)
        ? widget.firstDate
        : value.isAfter(widget.lastDate)
            ? widget.lastDate
            : value;
    setState(() {
      _date = DateTime(next.year, next.month, next.day);
      _month = DateTime(next.year, next.month);
    });
    if (syncWheels) _syncWheels(_date);
  }

  void _openWheels() {
    setState(() => _wheelMode = true);
    _syncWheels(_date);
  }

  void _moveMonth(int delta) {
    final target = DateTime(_month.year, _month.month + delta);
    if (target.isBefore(DateTime(widget.firstDate.year, widget.firstDate.month)) ||
        target.isAfter(DateTime(widget.lastDate.year, widget.lastDate.month))) {
      return;
    }
    final day = _date.day.clamp(1, _days(target.year, target.month)).toInt();
    _setDate(DateTime(target.year, target.month, day));
  }

  void _selectWheelDay(int index) {
    final candidate = DateTime(_date.year, _date.month, index + 1);
    if (_allowed(candidate)) {
      _setDate(candidate, syncWheels: false);
    } else {
      _animate(_dayWheel, _date.day - 1);
    }
  }

  void _selectWheelMonth(int index) {
    final month = index + 1;
    final day = _date.day.clamp(1, _days(_date.year, month)).toInt();
    final candidate = DateTime(_date.year, month, day);
    if (_allowed(candidate)) {
      final previousDay = _date.day;
      _setDate(candidate, syncWheels: false);
      if (day != previousDay) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _animate(_dayWheel, day - 1);
        });
      }
    } else {
      _animate(_monthWheel, _date.month - 1);
    }
  }

  void _selectWheelYear(int index) {
    final year = _firstYear + index;
    final day = _date.day.clamp(1, _days(year, _date.month)).toInt();
    final candidate = DateTime(year, _date.month, day);
    if (_allowed(candidate)) {
      final previousDay = _date.day;
      _setDate(candidate, syncWheels: false);
      if (day != previousDay) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _animate(_dayWheel, day - 1);
        });
      }
    } else {
      _animate(_yearWheel, _date.year - _firstYear);
    }
  }

  Widget _dayCell(int day, {required bool currentMonth}) {
    final value = DateTime(_month.year, _month.month, day);
    final enabled = currentMonth && _allowed(value);
    final selected = enabled && value.year == _date.year &&
        value.month == _date.month && value.day == _date.day;
    return Center(
      child: Material(
        color: selected ? _blue : Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: enabled ? () => _setDate(value) : null,
          child: SizedBox(
            width: 42,
            height: 42,
            child: Center(
              child: Text(
                day.toString(),
                style: TextStyle(
                  color: selected ? Colors.white : enabled ? _ink : _muted,
                  fontSize: 16,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _calendar() {
    final offset = DateTime(_month.year, _month.month, 1).weekday % 7;
    final count = _days(_month.year, _month.month);
    final previousDays = _days(_month.year, _month.month - 1);
    final cells = ((offset + count + 6) ~/ 7) * 7;
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              tooltip: 'الشهر السابق',
              onPressed: () => _moveMonth(-1),
              icon: Icon(Icons.chevron_right, color: _ink, size: 28),
            ),
            const Spacer(),
            TextButton(
              onPressed: _openWheels,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${_monthsAr[_month.month - 1]} ${_month.year.toString()}',
                      style: TextStyle(color: _ink, fontSize: 17, fontWeight: FontWeight.w600)),
                  Icon(Icons.arrow_drop_down, color: _ink, size: 24),
                ],
              ),
            ),
            const Spacer(),
            IconButton(
              tooltip: 'الشهر التالي',
              onPressed: () => _moveMonth(1),
              icon: Icon(Icons.chevron_left, color: _ink, size: 28),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (final day in _weekdaysAr)
              Expanded(child: Center(
                child: Text(day, style: TextStyle(color: _muted, fontSize: 11)),
              )),
          ],
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: cells,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisExtent: 42,
          ),
          itemBuilder: (_, index) {
            final day = index - offset + 1;
            if (day < 1) {
              return _dayCell(previousDays + day, currentMonth: false);
            }
            if (day > count) {
              return _dayCell(day - count, currentMonth: false);
            }
            return _dayCell(day, currentMonth: true);
          },
        ),
      ],
    );
  }

  Widget _wheel({
    required FixedExtentScrollController controller,
    required int count,
    required int selected,
    required String Function(int) label,
    required ValueChanged<int> onChanged,
  }) => Expanded(
    child: Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: 54,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: _dark ? const Color(0xFF303030) : const Color(0xFFE4E4E4),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        ListWheelScrollView.useDelegate(
          controller: controller,
          itemExtent: 54,
          perspective: 0.002,
          diameterRatio: 2,
          physics: const FixedExtentScrollPhysics(),
          onSelectedItemChanged: onChanged,
          childDelegate: ListWheelChildBuilderDelegate(
            childCount: count,
            builder: (_, index) => Center(
              child: Text(label(index), style: TextStyle(
                color: index == selected ? _ink : _muted,
                fontSize: index == selected ? 23 : 20,
                fontWeight: index == selected ? FontWeight.w800 : FontWeight.w500,
              )),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _wheels() => Column(
    children: [
      Row(
        children: [
          const Spacer(),
          Text('${_monthsAr[_date.month - 1]} ${_date.year.toString()}',
              style: TextStyle(color: _ink, fontSize: 17, fontWeight: FontWeight.w600)),
          IconButton(
            tooltip: 'العودة إلى التقويم',
            onPressed: () => setState(() => _wheelMode = false),
            icon: Icon(Icons.arrow_drop_up, color: _ink, size: 28),
          ),
          const Spacer(),
        ],
      ),
      const Spacer(),
      SizedBox(
        height: 220,
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            _wheel(controller: _dayWheel, count: _days(_date.year, _date.month),
                selected: _date.day - 1, label: (i) => '${i + 1}',
                onChanged: _selectWheelDay),
            _wheel(controller: _monthWheel, count: 12, selected: _date.month - 1,
                label: (i) => _monthsAr[i], onChanged: _selectWheelMonth),
            _wheel(controller: _yearWheel, count: _lastYear - _firstYear + 1,
                selected: _date.year - _firstYear,
                label: (i) => '${_firstYear + i}',
                onChanged: _selectWheelYear),
          ],
        ),
      ),
      const Spacer(),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final safeBottom = MediaQuery.viewPaddingOf(context).bottom;
    final sheetHeight = (height * 0.70).clamp(380.0, 430.0).toDouble();
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        height: sheetHeight,
        margin: EdgeInsets.only(bottom: safeBottom),
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(32), bottom: Radius.circular(32),
          ),
        ),
        child: Column(
          children: [
            Expanded(child: _wheelMode ? _wheels() : _calendar()),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('إلغاء', style: TextStyle(
                    color: _ink, fontSize: 17, fontWeight: FontWeight.w700,
                  )),
                )),
                Container(width: 1, height: 26,
                    color: _dark ? Colors.white24 : Colors.black12),
                Expanded(child: TextButton(
                  onPressed: () => Navigator.pop(context, _date),
                  child: Text('تم', style: TextStyle(
                    color: _ink, fontSize: 17, fontWeight: FontWeight.w700,
                  )),
                )),
              ],
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}
