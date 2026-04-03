import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kemetvision/core/routes/navigation.dart';
import 'package:kemetvision/core/utils/CashedImageNetwork.dart';
import 'package:kemetvision/features/Home/data/models/HomeTouristPlaceInstructions.dart';

class Guidecard extends StatelessWidget {
  final HomeTouristPlaceInstructions instruction;

  const Guidecard({super.key, required this.instruction});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 165,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF3E3103)),
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CustomCachedImage(
                imageUrl: instruction.imageUrl,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               SizedBox(
  height: 50,
  child: Text(
    instruction.place,
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    softWrap: true,
    style: const TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 14,
    ),
  ),
),




                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5E4A04),
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    onPressed: () {
                    // pushTo(context, '/guidelinesDetails', instruction);
                    context.push('/guidelinesDetails',
                        extra: instruction);

                    },
                    child: const Text(
                      "Learn More >>",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
