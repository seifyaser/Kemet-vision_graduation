
import 'package:flutter/material.dart';
import 'package:kemetvision/core/utils/CashedImageNetwork.dart';

class MapPlaceCard extends StatelessWidget {
  final String imageurl;
  final String title;
  final void Function()? onMapLinkPressed;

  const MapPlaceCard({
    required this.imageurl,
    required this.title,
    super.key,
    required this.onMapLinkPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xffFAF6E6),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Row(
        children: [

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CustomCachedImage(
              imageUrl: imageurl,
              height: 80,
              width: 80,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 15),


          Expanded(
            child: Text(
  title,
  style: const TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w500,
  ),
  maxLines: 3, 
  overflow: TextOverflow.ellipsis,
  softWrap: true,
)

          ),

          const SizedBox(width: 10),

          // MAP LINK BUTTON
          ElevatedButton(
            onPressed: onMapLinkPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff6d5d26),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              minimumSize: const Size(10, 36),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Map Link",
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
                SizedBox(width: 5),
                Icon(Icons.map, color: Colors.white, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
