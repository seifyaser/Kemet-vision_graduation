import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/UserLocationCubit/user_Location_state.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/UserLocationCubit/user_location_cubit.dart';
import 'package:kemetvision/features/Mapping/presentation/widgets/StatusBarBanner.dart';

class LocationServiceBanner extends StatefulWidget {
  const LocationServiceBanner({super.key});

  @override
  State<LocationServiceBanner> createState() => _LocationServiceBannerState();
}

class _LocationServiceBannerState extends State<LocationServiceBanner> {

  Future<void> _retryWhenEnabled(BuildContext context) async {
    for (int i = 0; i < 20; i++) {
      await Future.delayed(const Duration(milliseconds: 500));
      if (await Geolocator.isLocationServiceEnabled()) {
        if (context.mounted) {
          context.read<UserLocationCubit>().getUserLocation();
        }
        return;
      }
    }

    if (context.mounted) {
      context.read<UserLocationCubit>().getUserLocation();
    }
  }

  void _resetStatusBar() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light, // iOS
      ),
    );
  }

  @override
  void dispose() {
    // ✅ مهم جدًا: يرجّع الـ status bar لطبيعته لما الصفحة تتقفل
    _resetStatusBar();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserLocationCubit, UserLocationState>(
      builder: (context, state) {

        /// لما مفيش بانر → رجّع الـ status bar
        if (state is UserLocationSuccess ||
            state is UserLocationInitial ||
            state is UserLocationLoading) {
          _resetStatusBar();
          return const SizedBox.shrink();
        }

        if (state is UserLocationServiceDisabled) {
          return StatusBarBanner(
            icon: Icons.location_disabled,
            message: "Location service is disabled. Tap to enable it",
            color: Colors.redAccent,
            onTap: () async {
              await Geolocator.openLocationSettings();
              _retryWhenEnabled(context);
            },
          );
        }

        if (state is UserLocationFailure) {
          final msg = state.message.toLowerCase();

          if (msg.contains("permission")) {
            return StatusBarBanner(
              icon: Icons.location_off,
              message: "Location permission is required. Tap to allow",
              color: Colors.redAccent,
              onTap: () async {
                await Geolocator.requestPermission();
                if (context.mounted) {
                  context.read<UserLocationCubit>().getUserLocation();
                }
              },
            );
          }

          return StatusBarBanner(
            icon: Icons.error_outline,
            message: "Failed to get location. Tap to retry",
            color: Colors.deepOrange,
            onTap: () {
              context.read<UserLocationCubit>().getUserLocation();
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
