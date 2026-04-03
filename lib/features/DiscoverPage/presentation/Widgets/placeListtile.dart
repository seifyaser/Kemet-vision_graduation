import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kemetvision/core/utils/CashedImageNetwork.dart';

class PlaceListTile extends StatelessWidget {
  final String image;
  final String title;
  final String city;
  final void Function()? onTap;

  const PlaceListTile({
    super.key,
    required this.image,
    required this.title,
    required this.city,required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
              borderRadius: BorderRadius.circular(12),
              child: CustomCachedImage(imageUrl: image, width: 120, height: 70, fit: BoxFit.cover)
            ),
      
            const SizedBox(width: 12),
      
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.location_on,
                          size: 16, color: Colors.black54),
                      const SizedBox(width: 3),
                      Text(
                        city,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              
            ),
      
           SvgPicture.asset(
              'assets/arrow.svg',
              height: 7,
      
              color: Colors.black54,
            ),
          ],
          
        ),
       
      ),
    );
    
  }
}
