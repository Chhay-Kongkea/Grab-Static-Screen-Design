import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import '../widgets/home_header.dart';
import '../widgets/service_categories.dart';
import '../widgets/quick_action_cards.dart';
import '../widgets/promotion_section.dart';
import '../widgets/recommended_grid.dart';
import '../widgets/bottom_navigation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const double _headerHeight = 96;
  static const double _bottomBarHeight = 74;

  final ScrollController _scrollController = ScrollController();
  bool _chromeVisible = true;
  double _lastOffset = 0;
  double _directionTravel = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;

    final offset = _scrollController.offset;
    final delta = offset - _lastOffset;
    _lastOffset = offset;

    if (offset <= 8) {
      _directionTravel = 0;
      if (!_chromeVisible) setState(() => _chromeVisible = true);
      return;
    }

    // Accumulate movement to avoid flickering from tiny touch/scroll changes.
    _directionTravel += delta;
    if (_directionTravel.abs() < 9) return;

    final scrollingDown = _directionTravel > 0;
    _directionTravel = 0;

    if (scrollingDown && _chromeVisible) {
      setState(() => _chromeVisible = false);
    } else if (!scrollingDown && !_chromeVisible) {
      setState(() => _chromeVisible = true);
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: SizedBox(height: topInset + _headerHeight),
                ),
                const SliverToBoxAdapter(child: ServiceCategories()),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
                const SliverToBoxAdapter(child: QuickActionCards()),
                const SliverToBoxAdapter(child: SizedBox(height: 30)),
                const SliverToBoxAdapter(child: PromotionSection()),
                const SliverToBoxAdapter(child: SizedBox(height: 28)),
                const SliverToBoxAdapter(child: RecommendedGrid()),
                const SliverToBoxAdapter(child: SizedBox(height: 30)),
                SliverToBoxAdapter(
                  child: SizedBox(height: _bottomBarHeight + MediaQuery.paddingOf(context).bottom),
                ),
              ],
            ),
          ),

          // Keep the OS status bar visible; only the app's green header hides.
          // Static status-bar background: the OS time/network/battery area never hides.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: topInset,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF006B43), Color(0xFF00543F)],
                ),
              ),
            ),
          ),
          Positioned(
            top: topInset,
            left: 0,
            right: 0,
            child: IgnorePointer(
              ignoring: !_chromeVisible,
              child: AnimatedSlide(
                duration: const Duration(milliseconds: 230),
                curve: Curves.easeInOut,
                offset: _chromeVisible ? Offset.zero : const Offset(0, -1.15),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 180),
                  opacity: _chromeVisible ? 1 : 0,
                  child: HomeHeader(height: _headerHeight),
                ),
              ),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: IgnorePointer(
              ignoring: !_chromeVisible,
              child: AnimatedSlide(
                duration: const Duration(milliseconds: 230),
                curve: Curves.easeInOut,
                offset: _chromeVisible ? Offset.zero : const Offset(0, 1.2),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 180),
                  opacity: _chromeVisible ? 1 : 0,
                  child: const BottomNavigation(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
