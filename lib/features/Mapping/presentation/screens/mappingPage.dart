
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kemetvision/core/services/LocationServiceBanner.dart';
import 'package:kemetvision/core/services/service_locator.dart';
import 'package:kemetvision/core/shared/FailureScreen.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/MappingSitesCubit/MappingSites_cubit.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/MappingSitesCubit/MappingSites_states.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/UserLocationCubit/user_location_cubit.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/UserLocationCubit/user_Location_state.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/nearestPlaceCubit/nearest_place_cubit.dart';
import 'package:kemetvision/features/Mapping/presentation/screens/NearestplaceScreen.dart';
import 'package:kemetvision/features/Mapping/presentation/widgets/mapPlaceCard.dart';
import 'package:url_launcher/url_launcher.dart';

class MappingPage extends StatelessWidget {
  const MappingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<UserLocationCubit>()..getUserLocation()),
        BlocProvider(create: (_) => sl<MappingSitesCubit>()..getMappingSites()),
        BlocProvider(create: (_) => sl<NearestPlaceCubit>()),
      ],
      child: const _MappingView(),
    );
  }
}

class _MappingView extends StatelessWidget {
  const _MappingView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffffef9),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                /// 🔹 Custom AppBar
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 18,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// USER LOCATION
                      BlocBuilder<UserLocationCubit, UserLocationState>(
                        builder: (context, state) {
                          if (state is UserLocationLoading) {
                            return const Text(
                              "Detecting location...",
                              style: TextStyle(fontSize: 12),
                            );
                          }

                          if (state is UserLocationFailure) {
                            return const Text(
                              "Location unavailable",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.redAccent,
                              ),
                            );
                          }

                        if (state is UserLocationSuccess) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Row(
        children: [
          Icon(Icons.location_on_outlined, size: 20),
          SizedBox(width: 6),
          Text(
            "Your location is",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
      const SizedBox(height: 5),
      Row(
        children: [
         Tooltip(
  message: state.cityName,
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 140),
    child: Text(
      state.cityName,
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
      style: const TextStyle(
        height: 1,
        fontSize: 18,
        fontWeight: FontWeight.w500,
      ),
    ),
  ),
),

          const SizedBox(width: 6),

          /// 🔄 Refresh location
          GestureDetector(
            onTap: () {
              context
    .read<UserLocationCubit>()
    .getUserLocation(force: true);

          
            },
            child: const Icon(
              Icons.refresh_rounded,
              size: 18,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    ],
  );
}


                          return const SizedBox();
                        },
                      ),

                      /// BUTTON
            BlocBuilder<UserLocationCubit, UserLocationState>(
  builder: (context, state) {
    final isEnabled = state is UserLocationSuccess;
    final baseColor = Theme.of(context).colorScheme.tertiary;

    return ElevatedButton.icon(
      onPressed: isEnabled
          ? () {
              final locationState =
                  state;

              context
                  .read<NearestPlaceCubit>()
                  .findNearestPlace(
                    userLat: locationState.latitude,
                    userLng: locationState.longitude,
                  );

              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value:
                        context.read<NearestPlaceCubit>(),
                    child:
                        const NearestPlaceScreen(),
                  ),
                ),
              );
            }
          : null, // disabled

      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xff6d5d27),
        disabledBackgroundColor:
            baseColor.withOpacity(0.35),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 14,
        ),
      ),
      icon: const Icon(
        Icons.explore_rounded,
        size: 18,
        color: Colors.white,
      ),
      label: const Text(
        "Nearby Places",
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  },
),


                    ],
                  ),
                ),

                /// 🔹 LIST
                Expanded(
                  child: BlocBuilder<MappingSitesCubit, MappingSitesState>(
                    builder: (context, state) {
                      if (state is MappingSitesLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state is MappingSitesFailure) {
                        return FailureScreen(message: state.message);
                      }

                      if (state is MappingSitesSuccess) {
                        final sites = state.sites.take(6).toList();

                        return ListView(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          children: [
                            const Text(
                              "Most Famous Sites",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 20),
                            ...sites.map(
                              (site) => Padding(
                                padding: const EdgeInsets.only(bottom: 20),
                                child: MapPlaceCard(
                                  imageurl: site.imageLink.isNotEmpty
                                      ? site.imageLink.first
                                      : "",

                                  title: site.name,
                                  onMapLinkPressed: () {
                                    launchUrl(Uri.parse(site.gmapsLink));
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(height: 130),
                          ],
                        );
                      }

                      return const SizedBox();
                    },
                  ),
                ),
              ],
            ),

            LocationServiceBanner(),
          ],
        ),
      ),
    );
  }
}
