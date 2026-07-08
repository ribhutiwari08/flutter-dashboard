import 'package:flutter/material.dart';
import '../utils/responsive.dart';

class AllProjectsCard extends StatelessWidget {
  const AllProjectsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {'title': 'Technology behind the Blockchain', 'highlight': true},
      {'title': 'Technology behind the Blockchain', 'highlight': false},
      {'title': 'Technology behind the Blockchain', 'highlight': false},
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('All Projects',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 14),
          ...projects.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (p['highlight'] as bool)
                        ? const Color(0xFFE74C6C)
                        : const Color(0xFFF6F6FB),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.black26,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.image, color: Colors.white70, size: 18),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p['title'] as String,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                    color: (p['highlight'] as bool)
                                        ? Colors.white
                                        : Colors.black87)),
                            const SizedBox(height: 2),
                            Text('Project #1  •  See project details',
                                style: TextStyle(
                                    fontSize: 11,
                                    color: (p['highlight'] as bool)
                                        ? Colors.white70
                                        : AppColors.textGrey)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
