import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:jobtrackr/models/jobs.dart';

class JobService {
  final _db = FirebaseFirestore.instance;

  Future<void> addJob(Job job) async {
    await _db.collection('jobs').add(job.toMap());
  }

  Stream<List<Job>> getJobs() {
    return _db.collection('jobs').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Job.fromMap(doc.id, doc.data()))
          .toList();
    });
  }

  Future<void> deleteJob(String id) async {
    await _db.collection('jobs').doc(id).delete();
  }
}