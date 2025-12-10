import 'package:flutter/material.dart';

import '../Constants/colors.dart';

class BlockPerson extends StatefulWidget {
  const BlockPerson({super.key});

  @override
  State<BlockPerson> createState() => _BlockPersonState();
}

class _BlockPersonState extends State<BlockPerson> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: AppColors.white),
        title: const Text(
          "Person",
          style: TextStyle(color: AppColors.white),
        ),
      ),
      body: Column(
        children: [


        ],
      ),
    );
  }
}
