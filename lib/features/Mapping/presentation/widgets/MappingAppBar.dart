// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:kemetvision/core/routes/navigation.dart';
// import 'package:kemetvision/features/Mapping/presentation/cubit/NearestPlaceCubit/nearest_place_cubit.dart';
// import 'package:kemetvision/features/Mapping/presentation/cubit/UserLocationCubit/user_Location_state.dart';
// import 'package:kemetvision/features/Mapping/presentation/cubit/UserLocationCubit/user_location_cubit.dart';
// import 'package:kemetvision/features/Mapping/presentation/screens/NearestplaceScreen.dart';



// class Mappingappbar extends StatelessWidget {
//   const Mappingappbar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: const Color(0xfffffef9),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           /// LEFT: USER LOCATION
//          BlocBuilder<UserLocationCubit, UserLocationState>(
//   builder: (context, state) {
//     if (state is UserLocationLoading) {
//       return const Text("Detecting location...");
//     }

//     if (state is UserLocationFailure) {
//       return const Text("Location unavailable");
//     }

//     if (state is UserLocationSuccess) {
//       return Text(
//         state.cityName,
//         style: const TextStyle(
//           fontSize: 26,
//           fontWeight: FontWeight.bold,
//         ),
//       );
//     }

//     return const SizedBox();
//   },
// ),

//           /// RIGHT: BUTTON
//           ElevatedButton(
//            onPressed: () {
//   final locationState = context.read<UserLocationCubit>().state;
//   if (locationState is! UserLocationSuccess) return;

//   context.read<NearestPlaceCubit>().findNearestPlace(
//     userLat: locationState.latitude,
//     userLng: locationState.longitude,
//   );

//   showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     builder: (_) => BlocProvider.value(
//       value: context.read<NearestPlaceCubit>(),
//       child: const NearestPlaceScreen(),
//     ),
//   );
// },



//             style: ElevatedButton.styleFrom(
//               minimumSize: const Size(110, 55),
//               backgroundColor: const Color(0xff6d5d26),
//               elevation: 0,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(25),
//               ),
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 10,
//                 vertical: 10,
//               ),
//             ),
//             child: Row(
//               children: [
//                 const Text(
//                   "Check Nearby Place",
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: Colors.white,
//                     height: 1.2,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(width: 6),
//                 SvgPicture.asset(
//                   "assets/mapIcon.svg",
//                   height: 20,
//                   width: 20,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
