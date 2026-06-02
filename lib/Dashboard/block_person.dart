import 'package:flutter/material.dart';

import '../core/widgets/app_app_bar.dart';

class BlockPerson extends StatelessWidget {
  const BlockPerson({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CommonAppBar(title: 'Person'),
      body: Center(child: Text('Person details placeholder')),
    );
  }
}
