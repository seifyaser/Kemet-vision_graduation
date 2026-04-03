import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:kemetvision/core/utils/CustomShimmerEffect.dart';
import 'package:kemetvision/features/DiscoverPage/data/models/CategoryModel_icons.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Widgets/CategoryItem.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Widgets/SearchHistoryItem.dart';
import 'package:kemetvision/features/Home/presentation/widgets/CustomSearchBar.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchRemoteCubit/search_cubit.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchRemoteCubit/search_cubit_state.dart';

import 'package:kemetvision/features/search/presentaion/cubits/SearchHistoryCubit/SearchHistoryCubit.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchHistoryCubit/SearchHistoryState.dart';
import 'package:kemetvision/features/search/presentaion/screens/searchResultsView.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  static bool _hasLoadedBefore = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    if (!_hasLoadedBefore) {
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          setState(() {
            isLoading = false;
            _hasLoadedBefore = true;
          });
        }
      });
    } else {
      isLoading = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFEF9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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

                  return Expanded(
                    child: ListView(
                      children: [

                        const Text(
                          "Categories",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F0C01),
                          ),
                        ),
                        const SizedBox(height: 14),

                        CustomSkeletonizer(
                          enabled: isLoading,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: Colors.black54,
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceAround,
                              children: categories.map(
                                (cat) => GestureDetector(
                                  onTap: () {
                                    context.push(
                                      '/discover/${cat.categoryslug}',
                                    );
                                  },
                                  child: CategoryItem(
                                    imageUrl: cat.imageAsset,
                                    label: cat.name,
                                  ),
                                ),
                              ).toList(),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),


                        BlocBuilder<SearchHistoryCubit,
                            SearchHistoryState>(
                          builder: (context, historyState) {
                            if (historyState is SearchHistoryLoaded &&
                                historyState.history.isNotEmpty) {
                              return Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Search History",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF0F0C01),
                                    ),
                                  ),
                                  const SizedBox(height: 10),

                                  ListView.separated(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount:
                                        historyState.history.length ,
                                    separatorBuilder: (_, __) =>
                                        const Divider(
                                      color: Colors.black26,
                                      thickness: 0.8,
                                      indent: 8,
                                      endIndent: 8,
                                      height: 16,
                                    ),
                                    itemBuilder: (context, index) {
                                      final query =
                                          historyState.history[index];
                                      return SearchHistoryitem(
                                        title: query,
                                     
                                      );
                                    },
                                  ),
                                ],
                              );
                            }

                            return const SizedBox();
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
