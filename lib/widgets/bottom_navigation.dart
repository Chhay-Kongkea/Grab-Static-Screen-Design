import 'package:flutter/material.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _selectedIndex = 0;

  static const _tabs = [
    _TabItem('Home', Icons.home_rounded),
    _TabItem('Moments', Icons.explore_outlined),
    _TabItem('Payment', Icons.account_balance_wallet_outlined),
    _TabItem('Activity', Icons.receipt_long_outlined),
    _TabItem('Messages', Icons.chat_bubble_outline_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Container(
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200, width: 1)),
      ),
      child: SizedBox(
        height: 66,
        child: Row(
          children: List.generate(_tabs.length, (index) {
            final selected = _selectedIndex == index;
            final tab = _tabs[index];
            return Expanded(
              child: InkWell(
                onTap: () => setState(() => _selectedIndex = index),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(tab.icon, size: 27, color: selected ? const Color(0xFF00A84F) : const Color(0xFF686868)),
                        if (index == 1 || index == 4)
                          Positioned(
                            right: -5,
                            top: -3,
                            child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFFE64B48), shape: BoxShape.circle)),
                          ),
                        if (index == 4)
                          Positioned(
                            right: -12,
                            top: -8,
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: const BoxDecoration(color: Color(0xFFE64B48), shape: BoxShape.circle),
                              child: const Text('2', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(tab.label, style: TextStyle(
                      fontSize: 12,
                      color: selected ? const Color(0xFF009B49) : const Color(0xFF777777),
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    )),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _TabItem {
  const _TabItem(this.label, this.icon);
  final String label;
  final IconData icon;
}
