import 'package:flutter/material.dart';
import 'horizontal_drag_scroll_behavior.dart';

class QuickActionCards extends StatelessWidget {
  const QuickActionCards({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 82,
      child: ScrollConfiguration(
        behavior: const HorizontalDragScrollBehavior(),
        child: ListView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: const [
            _QuickCard(
              title: 'View',
              subtitle: 'ABA PAY',
              icon: Icons.account_balance_wallet_rounded,
            ),
            SizedBox(width: 13),
            _QuickCard(
              title: 'Schedule',
              subtitle: 'Ride to airport',
              icon: Icons.calendar_month_rounded,
            ),
            SizedBox(width: 13),
            _QuickCard(
              title: 'Explore',
              subtitle: 'Nearby places',
              icon: Icons.explore_rounded,
            ),
            SizedBox(width: 13),
            _QuickCard(
              title: 'Order',
              subtitle: 'Your favorite food',
              icon: Icons.restaurant_rounded,
            ),
            SizedBox(width: 13),
            _QuickCard(
              title: 'Travel',
              subtitle: 'Plan your trip',
              icon: Icons.flight_rounded,
            ),
            SizedBox(width: 13),
            _QuickCard(
              title: 'Rewards',
              subtitle: 'Earn more points',
              icon: Icons.card_giftcard_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 266,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E2E2), width: 1.3),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF858585),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 9),
          Icon(icon, color: const Color(0xFF007F69), size: 31),
        ],
      ),
    );
  }
}
