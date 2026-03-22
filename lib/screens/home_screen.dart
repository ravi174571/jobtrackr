import 'package:flutter/material.dart';
import 'package:jobtrackr/models/jobs.dart';
import 'package:provider/provider.dart';
import '../providers/job_provider.dart'; 

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JobProvider>(context);
    final jobs = provider.jobs;

    int applied = jobs.where((j) => j.status == "Applied").length;
    int interview = jobs.where((j) => j.status == "Interview").length;
    int offer = jobs.where((j) => j.status == "Offer").length;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 👋 Header
              const SizedBox(height: 10),
              const Text(
                "Hello 👋",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const Text(
                "Your Job Dashboard",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              /// 📊 Stats Cards
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatCard("Applied", applied, Colors.blue),
                  _buildStatCard("Interview", interview, Colors.orange),
                  _buildStatCard("Offer", offer, Colors.green),
                ],
              ),

              const SizedBox(height: 20),

              /// 🔍 Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildChip("All", true),
                    _buildChip("Applied", false),
                    _buildChip("Interview", false),
                    _buildChip("Offer", false),
                    _buildChip("Rejected", false),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// 📋 Job List
              Expanded(
                child: jobs.isEmpty
                    ? const Center(child: Text("No jobs added yet"))
                    : ListView.builder(
                        itemCount: jobs.length,
                        itemBuilder: (context, index) {
                          final job = jobs[index];
                          return _buildJobCard(job, context);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),

      /// ➕ Floating Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add');
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  /// 📊 Stat Card
  Widget _buildStatCard(String title, int count, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text("$count",
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 6),
            Text(title,
                style: TextStyle(color: color, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  /// 🏷️ Filter Chip
  Widget _buildChip(String label, bool selected) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label),
        backgroundColor:
            selected ? Colors.black : Colors.grey.shade200,
        labelStyle: TextStyle(
            color: selected ? Colors.white : Colors.black),
      ),
    );
  }

  /// 💼 Job Card
  Widget _buildJobCard(Job job, BuildContext context) {
    Color statusColor;

    switch (job.status) {
      case "Interview":
        statusColor = Colors.orange;
        break;
      case "Offer":
        statusColor = Colors.green;
        break;
      case "Rejected":
        statusColor = Colors.red;
        break;
      default:
        statusColor = Colors.blue;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black.withOpacity(0.05),
          )
        ],
      ),
      child: Row(
        children: [

          /// 📌 Status Indicator
          Container(
            width: 6,
            height: 50,
            decoration: BoxDecoration(
              color: statusColor,
              borderRadius: BorderRadius.circular(8),
            ),
          ),

          const SizedBox(width: 12),

          /// 📄 Job Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(job.company,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(job.role,
                    style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 6),
                Text(job.status,
                    style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),

          /// 🗑️ Delete Button
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              Provider.of<JobProvider>(context, listen: false)
                  .deleteJob(job.id);
            },
          )
        ],
      ),
    );
  }
}