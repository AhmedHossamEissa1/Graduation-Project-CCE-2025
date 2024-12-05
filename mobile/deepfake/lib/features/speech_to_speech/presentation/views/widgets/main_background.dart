import 'package:flutter/material.dart';

class MainBackground extends StatelessWidget {
  const MainBackground({super.key, required this.child});

  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
        // height: MediaQuery.sizeOf(context).height ,
        width: MediaQuery.sizeOf(context).width * 0.93,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          color: const Color(0x00000000).withOpacity(0.2),
        ),
        child: child);
  }
}
