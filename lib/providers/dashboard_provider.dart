import 'package:flutter/foundation.dart';

class DashboardProvider extends ChangeNotifier {
  int _selectedTabIndex = 0;

  int get selectedTabIndex => _selectedTabIndex;

  List<DashboardStat> get residentStats => const [
    DashboardStat('Total Due Amount', '\u20B92,500'),
    DashboardStat('Paid Amount', '\u20B92,500'),
    DashboardStat('Pending Complaints', '03'),
    DashboardStat('Upcoming Events', '02'),
    DashboardStat('Notices', '05'),
  ];

  void updateSelectedTab(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }
}

class DashboardStat {
  const DashboardStat(this.label, this.value);

  final String label;
  final String value;
}
