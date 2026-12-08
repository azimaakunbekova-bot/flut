import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

void main() => runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF9B7EDE),
            surface: const Color(0xFFF9F6FE),
          ),
          scaffoldBackgroundColor: const Color(0xFFF9F6FE),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFEDE4FA),
            foregroundColor: Color(0xFF3E2A63),
            elevation: 0,
          ),
        ),
        home: const EventCalendarPage(),
      ),
    );

class EventCalendarPage extends StatefulWidget {
  const EventCalendarPage({super.key});

  @override
  State<EventCalendarPage> createState() => _EventCalendarPageState();
}

class _EventCalendarPageState extends State<EventCalendarPage> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  final Map<DateTime, List<String>> _events = {};

  static const Color _lilacPrimary = Color(0xFF8B68CD);
  static const Color _lilacSoft = Color(0xFFD8C7F6);
  static const Color _lilacCard = Color(0xFFF1EAFB);
  static const Color _lilacText = Color(0xFF3E2A63);

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  DateTime _normalizeDate(DateTime date) {
    return DateTime.utc(date.year, date.month, date.day);
  }

  List<String> _getEventsForDay(DateTime day) {
    return _events[_normalizeDate(day)] ?? [];
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day.$month.${date.year}';
  }

  void _showAddEventDialog() {
    if (_selectedDay == null) return;
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFF9F6FE),
        title: const Text(
          'Новое событие',
          style: TextStyle(color: _lilacText),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Введите название...',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _lilacSoft),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _lilacPrimary, width: 1.5),
            ),
          ),
          onSubmitted: (_) => _saveNewEvent(controller.text),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: _lilacPrimary),
            onPressed: () => _saveNewEvent(controller.text),
            child: const Text('Добавить'),
          ),
        ],
      ),
    );
  }

  void _saveNewEvent(String rawTitle) {
    final title = rawTitle.trim();
    if (title.isEmpty || _selectedDay == null) return;

    final key = _normalizeDate(_selectedDay!);
    setState(() {
      _events[key] = [...(_events[key] ?? []), title];
    });
    Navigator.pop(context);
  }

  void _showEditEventDialog(int index, String currentTitle) {
    if (_selectedDay == null) return;
    final controller = TextEditingController(text: currentTitle);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFF9F6FE),
        title: const Text(
          'Редактировать событие',
          style: TextStyle(color: _lilacText),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Новое название...',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _lilacSoft),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: _lilacPrimary, width: 1.5),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: _lilacPrimary),
            onPressed: () {
              final updatedTitle = controller.text.trim();
              if (updatedTitle.isEmpty) return;

              final key = _normalizeDate(_selectedDay!);
              final updatedList = List<String>.from(_events[key] ?? []);
              updatedList[index] = updatedTitle;

              setState(() {
                _events[key] = updatedList;
              });
              Navigator.pop(context);
            },
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
  }

  void _deleteEvent(int index) {
    if (_selectedDay == null) return;
    final key = _normalizeDate(_selectedDay!);
    final updatedList = List<String>.from(_events[key] ?? []);
    if (index < 0 || index >= updatedList.length) return;

    updatedList.removeAt(index);
    setState(() {
      if (updatedList.isEmpty) {
        _events.remove(key);
      } else {
        _events[key] = updatedList;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final activeDay = _selectedDay ?? _focusedDay;
    final selectedEvents = _getEventsForDay(activeDay);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Мой календарь',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _lilacPrimary,
        foregroundColor: Colors.white,
        onPressed: _showAddEventDialog,
        icon: const Icon(Icons.add),
        label: const Text('Добавить событие'),
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            padding: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _lilacSoft.withOpacity(0.7)),
            ),
            child: TableCalendar<String>(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              calendarFormat: _calendarFormat,
              startingDayOfWeek: StartingDayOfWeek.monday,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                if (!isSameDay(_selectedDay, selectedDay)) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                }
              },
              onFormatChanged: (format) {
                if (_calendarFormat != format) {
                  setState(() {
                    _calendarFormat = format;
                  });
                }
              },
              onPageChanged: (focusedDay) {
                setState(() {
                  _focusedDay = focusedDay;
                });
              },
              eventLoader: _getEventsForDay,
              daysOfWeekStyle: const DaysOfWeekStyle(
                weekdayStyle: TextStyle(
                  color: _lilacText,
                  fontWeight: FontWeight.w600,
                ),
                weekendStyle: TextStyle(
                  color: _lilacPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              calendarStyle: const CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: _lilacSoft,
                  shape: BoxShape.circle,
                ),
                todayTextStyle: TextStyle(
                  color: _lilacText,
                  fontWeight: FontWeight.bold,
                ),
                selectedDecoration: BoxDecoration(
                  color: _lilacPrimary,
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                weekendTextStyle: TextStyle(color: _lilacPrimary),
                markerDecoration: BoxDecoration(
                  color: Color(0xFF6A48B5),
                  shape: BoxShape.circle,
                ),
              ),
              headerStyle: HeaderStyle(
                formatButtonVisible: true,
                titleCentered: true,
                titleTextStyle: const TextStyle(
                  color: _lilacText,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
                formatButtonTextStyle: const TextStyle(
                  color: _lilacText,
                  fontSize: 13,
                ),
                formatButtonDecoration: BoxDecoration(
                  color: _lilacCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _lilacSoft),
                ),
                leftChevronIcon: const Icon(
                  Icons.chevron_left,
                  color: _lilacPrimary,
                ),
                rightChevronIcon: const Icon(
                  Icons.chevron_right,
                  color: _lilacPrimary,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Сегодняшняя дата: ${_formatDate(activeDay)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: _lilacText,
                ),
              ),
            ),
          ),
          Expanded(
            child: selectedEvents.isEmpty
                ? Center(
                    child: Text(
                      'На эту дату событий нет',
                      style: TextStyle(
                        color: _lilacText.withOpacity(0.65),
                        fontSize: 15,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 80),
                    itemCount: selectedEvents.length,
                    itemBuilder: (context, index) {
                      final eventTitle = selectedEvents[index];
                      return Card(
                        elevation: 0,
                        color: _lilacCard,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(color: _lilacSoft.withOpacity(0.8)),
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.event_note,
                            color: _lilacPrimary,
                          ),
                          title: Text(
                            eventTitle,
                            style: const TextStyle(
                              color: _lilacText,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.edit_outlined,
                                  color: _lilacPrimary,
                                ),
                                tooltip: 'Редактировать',
                                onPressed: () =>
                                    _showEditEventDialog(index, eventTitle),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Color(0xFFB85D8E),
                                ),
                                tooltip: 'Удалить',
                                onPressed: () => _deleteEvent(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}