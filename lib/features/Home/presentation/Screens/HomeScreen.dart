import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:kemetvision/core/helper/skeleton/ListbookcardSkeleton.dart';
import 'package:kemetvision/core/helper/skeleton/guideskeleton.dart';
import 'package:kemetvision/core/routes/app_router.dart';
import 'package:kemetvision/core/shared/FailureScreen.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchRemoteCubit/search_cubit.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchRemoteCubit/search_cubit_state.dart';

import 'package:kemetvision/features/search/presentaion/cubits/SearchHistoryCubit/SearchHistoryCubit.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchHistoryCubit/SearchHistoryState.dart';
import 'package:kemetvision/features/search/presentaion/screens/searchResultsView.dart';

import 'package:kemetvision/features/Home/presentation/Cubit/get_places_booking_now/get_places_booking_now_cubit.dart';
import 'package:kemetvision/features/Home/presentation/Cubit/get_instructions/get_instructions_cubit.dart';
import 'package:kemetvision/features/Home/presentation/widgets/BookNowCard.dart';
import 'package:kemetvision/features/Home/presentation/widgets/CustomAppBar.dart';
import 'package:kemetvision/features/Home/presentation/widgets/CustomSearchBar.dart';
import 'package:kemetvision/features/Home/presentation/widgets/GuideCard.dart';

import 'package:kemetvision/features/DiscoverPage/presentation/Widgets/SearchHistoryItem.dart';
import 'package:kemetvision/core/utils/CustomShimmerEffect.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController(viewportFraction: 1);
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Customappbar(),
      backgroundColor: const Color(0xfffffef9),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 90),
        children: [
          /// 🔍 Search Bar
          Customsearchbar(
            onSearch: (query, filters) {
              context.read<SearchCubit>().search(
                    query: query,
                    filters: filters,
                  );
            },
          ),

          const SizedBox(height: 20),

          /// 🔎 Search Results
          const SearchResultsView(),

          /// باقي الصفحة تظهر بس لو مفيش بحث
          BlocBuilder<SearchCubit, SearchState>(
            builder: (context, state) {
              if (state is! SearchInitial) {
                return const SizedBox();
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [


                         
    

                  /// ======================
                  /// 📦 Book Now Section
                  /// ======================
                  BlocBuilder<GetPlacesBookingNowCubit,
                      GetPlacesBookingNowState>(
                    builder: (context, snap) {
                      if (snap is GetPlacesBookingNowLoading) {
                        return CustomSkeletonizer(
                          enabled: true,
                          child: BookCardSkeleton(),
                        );
                      }

                      if (snap is GetPlacesBookingNowSuccess) {
                        final places = snap.places;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "You Can Book Now!",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),

                            SizedBox(
                              height: 335,
                              child: PageView.builder(
                                controller: _pageController,
                                itemCount: places.length,
                                onPageChanged: (i) =>
                                    setState(() => _currentPage = i),
                                itemBuilder: (_, i) => BookNowCard(
                                  place: places[i],
                                  onTap: () {
                                    context.push(
                                      AppRouter.placeDetailsRoute,
                                      extra: places[i],
                                    );
                                  },
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),
 Center(
                child: SmoothPageIndicator(
                  controller: _pageController,
                  count: places.length,
                  effect: ScrollingDotsEffect(
                    activeDotColor: Color(0xFF5E4A04),
                    dotColor: Colors.grey.shade400,
                    dotHeight: 9,
                    dotWidth: 9,
                    spacing: 6,
                    maxVisibleDots: 5,
                    fixedCenter: false,
                  ),
                ),
              ),
                          ],
                        );
                      }

                      return const SizedBox();
                    },
                  ),

                  const SizedBox(height: 25),

                  /// ======================
                  /// 📘 Tourist Guidelines
                  /// ======================
                  BlocBuilder<GetInstructionsCubit,
                      GetInstructionsState>(
                    builder: (context, snap) {
                      if (snap is GetInstructionsLoading) {
                        return CustomSkeletonizer(
                          enabled: true,
                          child: GuideCardSkeletonList(),
                        );
                      }

                      if (snap is GetInstructionsError) {
                        log("ERROR FROM HOME SCREEN: ${snap.message}");
                        return FailureScreen(
                          message: snap.message,
                          onRetry: () {
                            context
                                .read<GetPlacesBookingNowCubit>()
                                .getPlacesBookingNow();
                            context
                                .read<GetInstructionsCubit>()
                                .getInstructions();
                          },
                        );
                      }

                      if (snap is GetInstructionsSuccess) {
                        final items = snap.instructions;

                        return Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Tourist Guidelines",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),

                            SizedBox(
                              height: 240,
                              child: ListView.separated(
                                cacheExtent: 300,
                                scrollDirection: Axis.horizontal,
                                itemCount: items.length,
                                itemBuilder: (_, i) =>
                                    Guidecard(
                                        instruction: items[i]),
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 12),
                              ),
                            ),
                          ],
                        );
                      }

                      return const SizedBox();
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
