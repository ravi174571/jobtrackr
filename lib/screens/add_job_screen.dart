import 'package:flutter/material.dart';
import 'package:jobtrackr/models/jobs.dart';
import 'package:jobtrackr/providers/job_provider.dart';
import 'package:provider/provider.dart';

class AddJobScreen extends StatefulWidget {
  @override
  _AddJobScreenState createState() => _AddJobScreenState();
}

class _AddJobScreenState extends State<AddJobScreen> {
  final _company = TextEditingController();
  final _role = TextEditingController();

  String status = "Applied";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JobProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text("Add Job")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _company, decoration: InputDecoration(labelText: "Company")),
            TextField(controller: _role, decoration: InputDecoration(labelText: "Role")),
            DropdownButton<String>(
              value: status,
              items: ["Applied", "Interview", "Offer", "Rejected"]
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) => setState(() => status = val!),
            ),
            ElevatedButton(
              onPressed: () {
                final job = Job(
                  id: '',
                  company: _company.text,
                  role: _role.text,
                  status: status,
                  date: DateTime.now(),
                );
                provider.addJob(job);
                Navigator.pop(context);
              },
              child: Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}