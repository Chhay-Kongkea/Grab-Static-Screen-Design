import 'package:flutter/material.dart';
import 'horizontal_drag_scroll_behavior.dart';

class ServiceCategories extends StatelessWidget {
  const ServiceCategories({super.key});

  static const _items = [
    _Service('Food', '🍳'),
    _Service('Express', '📦'),
    _Service('Mart', '🛒'),
    _Service('Nham24', '🛵'),
    _Service('Car', '🚙'),
    _Service('Bike', '🏍️'),
    _Service('Transport', '🛺'),
    _Service('Mall', '🛍️'),
    _Service('GoNow', '📍'),
    _Service('Ride later', '🚘'),
    _Service('TukTuk', '🛺'),
    _Service('More', '➕'),
    _Service('Travel', '✈️'),
    _Service('Parcel', '📮'),
    _Service('Grocery', '🥬'),
    _Service('Coffee', '☕'),
    _Service('Hotel', '🏨'),
    _Service('Tickets', '🎟️'),
  ];

  @override
  Widget build(BuildContext context) {
    final firstRowCount = (_items.length / 2).ceil();

    return SizedBox(
      height: 250,
      child: Column(
        children: [
          SizedBox(
            height: 117,
            child: ScrollConfiguration(
              behavior: const HorizontalDragScrollBehavior(),
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(15, 18, 15, 0),
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: firstRowCount,
                separatorBuilder: (_, __) => const SizedBox(width: 17),
                itemBuilder: (context, index) =>
                    _CategoryItem(service: _items[index]),
              ),
            ),
          ),
          SizedBox(
            height: 105,
            child: ScrollConfiguration(
              behavior: const HorizontalDragScrollBehavior(),
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(15, 3, 15, 0),
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: _items.length - firstRowCount,
                separatorBuilder: (_, __) => const SizedBox(width: 17),
                itemBuilder: (context, index) =>
                    _CategoryItem(service: _items[index + firstRowCount]),
              ),
            ),
          ),
          const SizedBox(height: 9),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 27,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              const SizedBox(width: 5),
              Container(
                width: 5,
                height: 5,
                decoration: const BoxDecoration(
                  color: Color(0xFFBDBDBD),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Service {
  const _Service(this.name, this.emoji);

  final String name;
  final String emoji;
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({required this.service});

  final _Service service;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72,
      child: Column(
        children: [
          Container(
            width: 55,
            height: 55,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F7F5),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(service.emoji, style: const TextStyle(fontSize: 34)),
          ),
          const SizedBox(height: 7),
          Text(
            service.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14, color: Color(0xFF242424)),
          ),
        ],
      ),
    );
  }
}
