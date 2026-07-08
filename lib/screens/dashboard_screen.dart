import 'package:flutter/material.dart';
import '../utils/responsive.dart';
import '../widgets/sidebar.dart';
import '../widgets/top_bar.dart';
import '../widgets/banner_card.dart';
import '../widgets/all_projects.dart';
import '../widgets/top_creators.dart';
import '../widgets/performance_chart.dart';
import '../widgets/calendar_widget.dart';
import '../widgets/birthday_anniversary.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      drawer: Responsive.isMobile(context)
          ? const Drawer(child: Sidebar())
          : null,
      appBar: Responsive.isMobile(context)
          ? AppBar(
              backgroundColor: AppColors.bg,
              elevation: 0,
              iconTheme: const IconThemeData(color: Colors.black),
              title: const Text('Home',
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
            )
          : null,
      body: Responsive(
        mobile: _MobileLayout(),
        tablet: _TabletLayout(),
        desktop: _DesktopLayout(),
      ),
    );
  }
}

// ---------------- DESKTOP (>=1100) ----------------
class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Sidebar(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DashboardTopBar(),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          const BannerCard(),
                          const SizedBox(height: 20),
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: const [
                                Expanded(child: AllProjectsCard()),
                                SizedBox(width: 20),
                                Expanded(child: TopCreatorsCard()),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          const PerformanceChartCard(),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: const [
                          CalendarCard(),
                          SizedBox(height: 20),
                          OccasionCard(
                              title: 'Today Birthday',
                              total: 2,
                              buttonLabel: 'Birthday Wishing'),
                          SizedBox(height: 20),
                          OccasionCard(
                              title: 'Anniversary',
                              total: 3,
                              avatarCount: 3,
                              buttonLabel: 'Anniversary Wishing'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------- TABLET (700-1100) ----------------
class _TabletLayout extends StatelessWidget {
  const _TabletLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Sidebar(isRail: true),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DashboardTopBar(),
                const SizedBox(height: 18),
                const BannerCard(),
                const SizedBox(height: 18),
                const AllProjectsCard(),
                const SizedBox(height: 18),
                const TopCreatorsCard(),
                const SizedBox(height: 18),
                const PerformanceChartCard(),
                const SizedBox(height: 18),
                const CalendarCard(),
                const SizedBox(height: 18),
                Row(
                  children: const [
                    Expanded(
                        child: OccasionCard(
                            title: 'Today Birthday',
                            total: 2,
                            buttonLabel: 'Birthday Wishing')),
                    SizedBox(width: 18),
                    Expanded(
                        child: OccasionCard(
                            title: 'Anniversary',
                            total: 3,
                            avatarCount: 3,
                            buttonLabel: 'Anniversary Wishing')),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------- MOBILE (<700) ----------------
class _MobileLayout extends StatelessWidget {
  const _MobileLayout();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          DashboardTopBar(showTitle: false),
          SizedBox(height: 16),
          BannerCard(),
          SizedBox(height: 16),
          AllProjectsCard(),
          SizedBox(height: 16),
          TopCreatorsCard(),
          SizedBox(height: 16),
          PerformanceChartCard(),
          SizedBox(height: 16),
          CalendarCard(),
          SizedBox(height: 16),
          OccasionCard(
              title: 'Today Birthday', total: 2, buttonLabel: 'Birthday Wishing'),
          SizedBox(height: 16),
          OccasionCard(
              title: 'Anniversary',
              total: 3,
              avatarCount: 3,
              buttonLabel: 'Anniversary Wishing'),
        ],
      ),
    );
  }
}
