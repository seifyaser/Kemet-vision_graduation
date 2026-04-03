import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kemetvision/core/helper/skeleton/PlaceListTileSkeleton.dart';
import 'package:kemetvision/core/routes/app_router.dart';
import 'package:kemetvision/core/shared/FailureScreen.dart';
import 'package:kemetvision/core/utils/CustomShimmerEffect.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Cubit/DiscoverPlaces_cubit.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Cubit/discoverPlaces_states.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Widgets/OfflineBanner.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Widgets/placeListtile.dart';
import 'package:url_launcher/url_launcher.dart';

class CategoryPlacesPage extends StatelessWidget {
  final String categoryName;

  const CategoryPlacesPage({
    super.key,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffffef9),

      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => context.go(AppRouter.discoverRoute),

        ),
        backgroundColor: const Color(0xfffffef9),
        elevation: 0,
        title: Text(
          categoryName.replaceAll("_", " "),
          style: const TextStyle(color: Colors.black),
        ),
      ),

      body: BlocBuilder<DiscoverCubit, DiscoverPlacesState>(
        builder: (context, state) {
          // LOADING
          if (state is DiscoverPlacesLoading) {
            return CustomSkeletonizer(
              enabled: true,
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: 5,
                separatorBuilder: (_, __) => const SizedBox(height: 15),
                itemBuilder: (_, __) => const PlaceListTileSkeleton(),
              ),
            );
          }

          // ERROR
          if (state is DiscoverPlacesError) {
            return FailureScreen(
              message: state.message,
              onRetry: () {
                context
                    .read<DiscoverCubit>()
                    .getPlacesByCategory(categoryName);
              },
            );
          }

          // SUCCESS
          if (state is DiscoverPlacesSuccess) {
            final places = state.places;

            return Column(
              children: [
                // Offline banner
                if (state.isOffline)
                  const Offlinebanner(),

                  // ELSE SHOW
                // Places list
                Expanded(
                  child: ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    itemCount: places.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: 15),
                    itemBuilder: (context, index) {
                      final place = places[index];

                      return PlaceListTile(
                    //    placeId: place.id.toString(),
                        image: place.imageLink.isNotEmpty
                            ? place.imageLink[0]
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
                ),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
