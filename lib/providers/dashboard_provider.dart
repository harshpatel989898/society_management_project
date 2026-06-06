import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final dashboardTabProvider = StateProvider<int>((ref) => 0);

final residentStatsProvider = Provider<List<DashboardStat>>(
  (ref) => const [
    DashboardStat('Total Due Amount', '\u20B92,500'),
    DashboardStat('Paid Amount', '\u20B92,500'),
    DashboardStat('Pending Complaints', '03'),
    DashboardStat('Upcoming Events', '02'),
    DashboardStat('Notices', '05'),
  ],
);

class DashboardStat {
  const DashboardStat(this.label, this.value);

  final String label;
  final String value;
}
