import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kemetvision/features/Home/presentation/widgets/bottomNavigationBar.dart';
import 'package:kemetvision/core/routes/app_router.dart';

class MainLayout extends StatefulWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  bool _fabVisible = true;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.position.userScrollDirection ==
          ScrollDirection.reverse) {
        if (_fabVisible) setState(() => _fabVisible = false);
      } else if (_scrollController.position.userScrollDirection ==
          ScrollDirection.forward) {
        if (!_fabVisible) setState(() => _fabVisible = true);
      }
    });
  }


  int _locationToTabIndex(String location) {
    if (location.startsWith('/discover')) return 1;
    if (location.startsWith('/maps')) return 2;
    if (location.startsWith('/settings')) return 3;
    return 0; // home
  }

  
  void _onItemTapped(int index) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/discover');
        break;
      case 2:
        context.go('/maps');
        break;
      case 3:
        context.go('/settings');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final screenHeight = media.size.height;
    final bottomSafe = media.padding.bottom;

    final navBarHeight = screenHeight * 0.08;
    final navBarBottomGap = screenHeight * 0.02;
    final fabSize = screenWidth * 0.16;
    final fabGap = screenHeight * 0.015;

    // Nav bar bottom edge from screen bottom
    final navBarBottom = bottomSafe + navBarBottomGap;
    // FAB bottom edge = nav bar top edge + small gap
    final fabBottom = navBarBottom + navBarHeight + fabGap;
    // FAB right-aligned with 16px margin, above nav bar top edge
    final fabLeft = screenWidth - fabSize - 16;

 
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _locationToTabIndex(location);

    return Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: false,

      body: Stack(
        children: [
          Container(color: const Color(0xFFFFFEF9)),

          NotificationListener<UserScrollNotification>(
            onNotification: (notification) {
              if (notification.metrics.axis == Axis.vertical) {
                if (notification.direction == ScrollDirection.reverse) {
                  if (_fabVisible) setState(() => _fabVisible = false);
                } else if (notification.direction == ScrollDirection.forward) {
                  if (!_fabVisible) setState(() => _fabVisible = true);
                }
              }
              return false;
            },
            child: widget.child,
          ),

          // Bottom nav bar
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: navBarBottom),
              child: SizedBox(
                height: navBarHeight,
                child: CustomNavBar(
                  currentIndex: currentIndex, // ✅ جاي من route
                  onTap: _onItemTapped,
                ),
              ),
            ),
          ),

          // FAB — Positioned in Stack so tap area matches visual position
          Positioned(
            bottom: fabBottom,
            left: fabLeft,
            width: fabSize,
            height: fabSize,
            child: AnimatedSlide(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              offset: _fabVisible ? Offset.zero : const Offset(0, 1.5),
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _fabVisible ? 1 : 0,
                child: IgnorePointer(
                  ignoring: !_fabVisible,
                  child: GestureDetector(
                    onTap: () => context.push(AppRouter.chatRoute),
                    child: SvgPicture.asset(
                      'assets/AifloatingActionButton.svg',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
