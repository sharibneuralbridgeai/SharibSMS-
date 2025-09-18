import 'package:flutter/material.dart';

class ProgressOverview extends StatelessWidget {
  const ProgressOverview();

  Color _statusColor(String status) {
    switch (status) {
      case 'Completed':
        return const Color(0xFF16C784);
      case 'In Progress':
        return const Color(0xFF3FA4F6);
      default:
        return const Color(0xFF9CA3AF);
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget row({
      required String task,
      required String status,
      required int percent,
    }) {
      final barColor = status == 'Completed'
          ? const Color(0xFF16C784)
          : status == 'In Progress'
              ? const Color(0xFF3FA4F6)
              : const Color(0xFFCBD5E1);

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 14)),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: percent.clamp(0, 100) / 100,
                      minHeight: 8,
                      color: barColor,
                      backgroundColor: const Color(0xFFE5E7EB),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 3,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: _statusColor(status).withOpacity(.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      fontSize: 12,
                      color: _statusColor(status),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '$percent%',
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, color: Color(0xFF0A1D57)),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Progress Overview',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Row(
            children: const [
              Expanded(flex: 6, child: Text('Task Name')),
              Expanded(flex: 3, child: Text('Status')),
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text('Pr'),
                ),
              ),
            ],
          ),
          const Divider(height: 18),
          row(task: 'Course Completion', status: 'In Progress', percent: 70),
          const Divider(height: 12),
          row(task: 'Assignments Submission', status: 'Completed', percent: 100),
          const Divider(height: 12),
          row(task: 'Exam Preparation', status: 'Not Started', percent: 0),
        ],
      ),
    );
  }
}
