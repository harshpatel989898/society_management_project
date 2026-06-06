import 'package:flutter/material.dart';

import '../../core/widgets/app_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CommonAppBar(title: 'Profile'),
      body: Center(child: Text('Profile module')),
    );
  }
}
