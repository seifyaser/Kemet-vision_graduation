import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:kemetvision/core/helper/skeleton/PlaceListTileSkeleton.dart';
import 'package:kemetvision/core/routes/app_router.dart';
import 'package:kemetvision/core/shared/FailureScreen.dart';
import 'package:kemetvision/core/utils/CustomShimmerEffect.dart';

import 'package:kemetvision/features/DiscoverPage/presentation/Widgets/placeListtile.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchRemoteCubit/search_cubit.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchRemoteCubit/search_cubit_state.dart';
import 'package:kemetvision/features/search/presentaion/screens/NoSearchFound.dart';

class SearchResultsView extends StatelessWidget {
  const SearchResultsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        /// 🔄 Loading
        if (state is SearchLoading) {
          return CustomSkeletonizer(
            enabled: true,
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 2,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (_, __) => const PlaceListTileSkeleton(),
            ),
          );
        }


        if (state is SearchEmpty) {
          return const Nosearchfound();
        }


        if (state is SearchError) {
          log("Search error: ${state.message}");
          return FailureScreen(message: state.message);
        }

        /// ✅ Success
        if (state is SearchSuccess) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Search Results",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: state.results.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (_, index) {
                  final place = state.results[index];

                  return PlaceListTile(
                    image: place.imageLink.isNotEmpty
                        ? place.imageLink.first
                        : "",
                    title: place.name,
                    city: place.governorate,
                    onTap: () {
                      context.push(
                        AppRouter.placeDetailsRoute,
                        extra: place,
                      );
                    },
                  );
                },
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
