import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/nearestPlaceCubit/nearest_place_cubit.dart';
import 'package:kemetvision/features/Mapping/presentation/cubit/nearestPlaceCubit/nearest_place_state.dart';
import 'package:url_launcher/url_launcher.dart';

class NearestPlaceScreen extends StatelessWidget {
  const NearestPlaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: 
          IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
              
            
            ), onPressed: () { Navigator.pop(context); },
        ),
        title: const Text("Nearest Place for You",
        textAlign: TextAlign.center,
            style: TextStyle(
              
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
        ),
      //  backgroundColor: const Color(0xff6d5d26),
      ),
      backgroundColor: const Color(0xfffffef9),
      body: SafeArea(
  child: Padding(
    padding: const EdgeInsets.all(16.0),
    child: BlocBuilder<NearestPlaceCubit, NearestPlaceState>(
      builder: (context, state) {
        if (state is NearestPlaceLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is NearestPlaceFailure) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        if (state is NearestPlaceSuccess) {
          final place = state.place;

          return Column(
            children: [
              /// IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  place.imageLink [0] ?? "no image available",
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 25),

              /// DESCRIPTION
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.black, width: 1),
                ),
                child: Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.black87,
                    ),
                    children: [
                      const TextSpan(
                        text: "The nearest tourist place to you is\n",
                      ),
                      TextSpan(
                        text: "${place.name}\n",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          height: 2,
                        ),
                      ),
                      const TextSpan(
                        text: "It is about\n",
                      ),
                      TextSpan(
                        text:
                            "${state.distanceKm.toStringAsFixed(1)} km\n",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const TextSpan(
                        text:
                            "away from you. You can easily visit it and enjoy the experience.",
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 35),

              /// MAP BUTTON
              ElevatedButton(
                onPressed: () async{
                            
                                {
                    final Uri url = Uri.parse(place.gmapsLink);
                    log("url: $url");
                    final bool launched = await launchUrl(
                      url,
                      mode: LaunchMode.externalApplication,
                    );
                  }
                             
                          },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff6d5d26),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Map Link",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.navigation, color: Colors.white),
                  ],
                ),
              ),
            ],
          );
        }

        return const SizedBox();
      },
    ),
  ),
      ),
    );
  }
}