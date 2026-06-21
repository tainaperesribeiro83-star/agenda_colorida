class Task {
  String title;
  bool completed;
  DateTime date;

  Task({
    required this.title,
    this.completed = false,
    required this.date,
  });
}