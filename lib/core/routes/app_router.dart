import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:kemetvision/core/services/service_locator.dart';
import 'package:kemetvision/core/shared/MainLayout.dart';

import 'package:kemetvision/features/About/aboutPage.dart';
import 'package:kemetvision/features/DiscoverPage/data/repos/discover_repo_impl.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Cubit/DiscoverPlaces_cubit.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Screens/CategoryPlacesPage.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Screens/DiscoverPage.dart';
import 'package:kemetvision/features/DiscoverPage/presentation/Screens/PlaceDetailsScreen.dart';

import 'package:kemetvision/features/Home/data/models/HomeTouristPlaceInstructions.dart';
import 'package:kemetvision/features/Home/domain/repositories/home_repo.dart';
import 'package:kemetvision/features/Home/presentation/Cubit/get_instructions/get_instructions_cubit.dart';
import 'package:kemetvision/features/Home/presentation/Cubit/get_places_booking_now/get_places_booking_now_cubit.dart';
import 'package:kemetvision/features/Home/presentation/Screens/HomeScreen.dart';
import 'package:kemetvision/features/Home/presentation/Screens/ViewGuidelines.dart';

import 'package:kemetvision/features/Mapping/presentation/screens/mappingPage.dart';
import 'package:kemetvision/features/OnBoardingScreen/presentation/Screens/onboardingScreen.dart';
import 'package:kemetvision/features/WelcomeScreen/Presentation/Screens/WelcomeScreen.dart';

import 'package:kemetvision/features/search/data/repositories/Search_repo_impl.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchHistoryCubit/SearchHistoryCubit.dart';
import 'package:kemetvision/features/search/presentaion/cubits/SearchRemoteCubit/search_cubit.dart';


import 'package:kemetvision/features/Mapping/presentation/screens/mappingPage.dart';
import 'package:kemetvision/features/Chat/presentation/screens/ChatScreen.dart';

abstract class AppRouter {
  static const String onBoardingRoute = '/onboarding';
  static const String welcomeRoute = '/started';
  static const String homeRoute = '/home';
  static const String discoverRoute = '/discover';
  static const String mapsRoute = '/maps';
  static const String settingsRoute = '/settings';
  static const String guidelinesDetailsRoute = '/guidelinesDetails';
  static const String placeDetailsRoute = '/placeDetails';
  static const String chatRoute = '/chat';

  static GoRouter router(bool isFirstTime, bool isFirstWelcome) {
    final startRoute = isFirstTime
        ? onBoardingRoute
        : isFirstWelcome
            ? welcomeRoute
            : homeRoute;

    return GoRouter(
      initialLocation: startRoute,
      routes: [
        GoRoute(
          path: onBoardingRoute,
          builder: (_, __) => const OnboardingScreen(),
        ),
        GoRoute(
          path: welcomeRoute,
          builder: (_, __) => const WelcomeScreen(),
        ),

 
        /// ================= CHAT =================
        GoRoute(
          path: chatRoute,
          builder: (_, __) => const ChatScreen(),
        ),

        /// ================= GUIDELINES DETAILS =================
        GoRoute(
          path: guidelinesDetailsRoute,
          builder: (_, state) {
            final instruction = state.extra as HomeTouristPlaceInstructions;
            return ViewGuideLines(instruction: instruction);
          },
        ),

        /// Category places
        GoRoute(
          path: '/discover/:category',
          builder: (context, state) {
            final category = state.pathParameters['category']!;
            return BlocProvider(
              create: (_) => DiscoverCubit(
                discoverRepo: sl<DiscoverRepoImpl>(),
              )..getPlacesByCategory(category),
              child: CategoryPlacesPage(categoryName: category),
            );
          },
        ),

        /// Place details
        GoRoute(
          path: placeDetailsRoute,
          builder: (context, state) {
            final place = state.extra as dynamic;
            return PlaceDetailsPage(
              title: place.name,
              images: place.imageLink,
              city: place.governorate,
              description: place.description,
              onTap: () async {
                final url = Uri.parse(place.gmapsLink);
                await launchUrl(url, mode: LaunchMode.externalApplication);
              },
            );
          },
        ),

        /// Main layout
        ShellRoute(
          builder: (_, __, child) => MainLayout(child: child),
          routes: [
            /// HOME
            GoRoute(
              path: homeRoute,
              builder: (context, state) {
                final homeRepo = sl<HomeRepo>();
                final searchRepo = sl<SearchRepo>();

                return MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (_) =>
                          SearchHistoryCubit(searchRepo)..loadHistory(),
                    ),
                    BlocProvider(
                      create: (context) => SearchCubit(
                        searchRepo: searchRepo,
                        searchHistoryCubit:
                            context.read<SearchHistoryCubit>(),
                      ),
                    ),
                    BlocProvider(
                      create: (_) =>
                          GetPlacesBookingNowCubit(homeRepo: homeRepo)
                            ..getPlacesBookingNow(),
                    ),
                    BlocProvider(
                      create: (_) =>
                          GetInstructionsCubit(homeRepo: homeRepo)
                            ..getInstructions(),
                    ),
                  ],
                  child: const HomePage(),
                );
              },
            ),

            /// DISCOVER
            GoRoute(
              path: discoverRoute,
              builder: (context, state) {
                final searchRepo = sl<SearchRepo>();

                return MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (_) =>
                          SearchHistoryCubit(searchRepo)..loadHistory(),
                    ),
                    BlocProvider(
                      create: (context) => SearchCubit(
                        searchRepo: searchRepo,
                        searchHistoryCubit:
                            context.read<SearchHistoryCubit>(),
                      ),
                    ),
                  ],
                  child: const DiscoverPage(),
                );
              },
            ),

            /// MAPS
            GoRoute(
              path: mapsRoute,
              builder: (_, __) => const MappingPage(),
            ),

            /// SETTINGS
            GoRoute(
              path: settingsRoute,
              builder: (_, __) => const AboutPage(),
            ),
          ],
        ),
      ],
    );
  }
}
