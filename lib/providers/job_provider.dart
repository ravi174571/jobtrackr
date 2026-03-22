import 'package:flutter/material.dart';
import 'package:jobtrackr/models/jobs.dart';
import 'package:jobtrackr/services/job_service.dart';

class JobProvider with ChangeNotifier {
  final JobService _service = JobService();

  List<Job> _jobs = [];
  List<Job> get jobs => _jobs;

  void listenToJobs() {
    _service.getJobs().listen((data) {
      _jobs = data;
      notifyListeners();
    });
  }

  Future<void> addJob(Job job) async {
    await _service.addJob(job);
  }

  Future<void> deleteJob(String id) async {
    await _service.deleteJob(id);
  }
}