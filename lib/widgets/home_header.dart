import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.fromLTRB(16, 7, 16, 10),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF006B43), Color(0xFF004C3F)],
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const _RoundAction(icon: Icons.qr_code_scanner_rounded),
          const SizedBox(width: 11),
          Expanded(
            child: Container(
              height: 52,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Color(0xFF343434), size: 25),
                  SizedBox(width: 9),
                  Expanded(child: Text('Search places', style: TextStyle(color: Color(0xFF9A9A9A), fontSize: 16))),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 43, height: 43,
            decoration: const BoxDecoration(color: Color(0xFFFFC928), shape: BoxShape.circle),
            alignment: Alignment.center,
            child: const Text('G', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: Colors.white)),
          ),
          const SizedBox(width: 10),
          Container(
            width: 43, height: 43,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white54, width: 2), color: const Color(0xFFD8C5A8)),
            child: const Icon(Icons.person, color: Colors.white, size: 27),
          ),
        ],
      ),
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52, height: 52,
      decoration: BoxDecoration(color: Colors.white.withOpacity(.18), shape: BoxShape.circle),
      child: Icon(icon, color: Colors.white, size: 27),
    );
  }
}
