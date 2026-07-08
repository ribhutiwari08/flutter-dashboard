import 'package:flutter/material.dart';
import '../utils/responsive.dart';

class TopCreatorsCard extends StatelessWidget {
  const TopCreatorsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final creators = [
      {'name': '@maddison_c21', 'artworks': '9821'},
      {'name': '@karl.w8102', 'artworks': '7032'},
      {'name': '@maddison_c21', 'artworks': '9821'},
      {'name': '@maddison_c21', 'artworks': '9821'},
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
          const Text('Top Creators',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),
          Row(
            children: const [
              Expanded(
                  flex: 2,
                  child: Text('Name',
                      style: TextStyle(fontSize: 11, color: AppColors.textGrey))),
              Expanded(
                  child: Text('Artworks',
                      style: TextStyle(fontSize: 11, color: AppColors.textGrey))),
              Expanded(
                  child: Text('Rating',
                      style: TextStyle(fontSize: 11, color: AppColors.textGrey))),
            ],
          ),
          const SizedBox(height: 8),
          ...creators.map((c) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Row(
                        children: [
                          const CircleAvatar(
                              radius: 12,
                              backgroundColor: Color(0xFFEDEBFF),
                              child: Icon(Icons.person,
                                  size: 14, color: AppColors.primary)),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(c['name']!,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12)),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                        child: Text(c['artworks']!,
                            style: const TextStyle(fontSize: 12))),
                    Expanded(
                      child: Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
