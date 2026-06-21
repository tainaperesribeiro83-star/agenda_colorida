import 'package:flutter/material.dart';
import '../models/task.dart';

class CalendarPage extends StatefulWidget {
  final List<Task> tasks;

  const CalendarPage({super.key, required this.tasks});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);

  void nextMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month + 1);
    });
  }

  void previousMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(currentMonth.year, currentMonth.month, 1);
    final daysInMonth =
        DateUtils.getDaysInMonth(currentMonth.year, currentMonth.month);
    final startWeekday = firstDay.weekday;

    final monthName = [
      "Janeiro", "Fevereiro", "Março", "Abril",
      "Maio", "Junho", "Julho", "Agosto",
      "Setembro", "Outubro", "Novembro", "Dezembro"
    ][currentMonth.month - 1];

    return Scaffold(
      appBar: AppBar(
        title: Text("$monthName ${currentMonth.year}"),
        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: previousMonth,
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: nextMonth,
          ),
        ],
      ),

      body: Column(
        children: [
          // dias da semana
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text("D"),
                Text("S"),
                Text("T"),
                Text("Q"),
                Text("Q"),
                Text("S"),
                Text("S"),
              ],
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: daysInMonth + startWeekday - 1,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
              ),
              itemBuilder: (context, index) {
                if (index < startWeekday - 1) {
                  return const SizedBox();
                }

                final day = index - startWeekday + 2;

                final dayTasks = widget.tasks.where((t) {
                  return t.date.day == day &&
                      t.date.month == currentMonth.month &&
                      t.date.year == currentMonth.year;
                }).toList();

                return Card(
                  color: dayTasks.isNotEmpty
                      ? Colors.deepPurple.shade100
                      : null,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("$day"),

                        if (dayTasks.isNotEmpty)
                          Text(
                            "${dayTasks.length}",
                            style: const TextStyle(fontSize: 10),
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