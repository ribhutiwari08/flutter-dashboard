import 'package:flutter/material.dart';
import '../utils/responsive.dart';

class CalendarCard extends StatelessWidget {
  const CalendarCard({super.key});

  @override
  Widget build(BuildContext context) {
    final daysInMonth = 31;
    final startWeekday = 0; // Monday offset for Oct 2023 (adjust as desired)

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('GENERAL 10:00 AM TO 7:00 PM',
              style: TextStyle(fontSize: 10, color: AppColors.textGrey)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              _MonthChip(label: 'OCT'),
              _MonthChip(label: '2023'),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: const ['Mo','Tu','We','Th','Fr','Sa','Su']
                .map((d) => Expanded(
                    child: Center(
                        child: Text(d,
                            style: const TextStyle(
                                fontSize: 10, color: AppColors.textGrey)))))
                .toList(),
          ),
          const SizedBox(height: 6),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: daysInMonth + startWeekday,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7, mainAxisSpacing: 4, crossAxisSpacing: 4),
            itemBuilder: (context, index) {
              final day = index - startWeekday + 1;
              if (day < 1) return const SizedBox();
              final isSelected = day == 27 || day == 30;
              return Center(
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text('$day',
                        style: TextStyle(
                            fontSize: 11,
                            color: isSelected ? Colors.white : Colors.black87)),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MonthChip extends StatelessWidget {
  final String label;
  const _MonthChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6FB),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontSize: 11)),
          const Icon(Icons.keyboard_arrow_down, size: 14),
        ],
      ),
    );
  }
}
