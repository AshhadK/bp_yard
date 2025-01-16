import 'package:flutter/material.dart';

class BoxShadowWidget extends StatelessWidget {
  final Widget boxShadowChild;
  const BoxShadowWidget({
    super.key,
    required this.boxShadowChild,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4.0,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: boxShadowChild,
    );
  }
}
