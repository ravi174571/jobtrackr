class Job {
  String id;
  String company;
  String role;
  String status;
  DateTime date;

  Job({
    required this.id,
    required this.company,
    required this.role,
    required this.status,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'company': company,
      'role': role,
      'status': status,
      'date': date.toIso8601String(),
    };
  }

  factory Job.fromMap(String id, Map<String, dynamic> data) {
    return Job(
      id: id,
      company: data['company'],
      role: data['role'],
      status: data['status'],
      date: DateTime.parse(data['date']),
    );
  }
}