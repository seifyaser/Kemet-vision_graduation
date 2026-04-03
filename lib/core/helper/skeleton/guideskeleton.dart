import 'package:flutter/material.dart';
import 'package:kemetvision/core/utils/CashedImageNetwork.dart';

class GuidecardSkeleton extends StatelessWidget {


  const GuidecardSkeleton({super.key, });

  @override
  Widget build(BuildContext context) {
    return

          //  const Text(
           
          //                "Tourist Guidelines",
          //                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          //              ),
        Container(
          width: 165,
              decoration: BoxDecoration(
                color: const Color.fromARGB(164, 155, 140, 79).withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
          //  boxShadow: const [
          //     BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
          //   ],
            border: Border.all(color: const Color(0xFF3E3103)),
              ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        
        
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CustomCachedImage(
                    imageUrl: "instruction.imageUrl",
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
                      height: 40,     
                      child: Text(
                        "instruction.place,",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        softWrap: true,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
        
                    const SizedBox(height: 6),
        
        
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF5E4A04),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        onPressed: () {
                         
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

Widget GuideCardSkeletonList() {
  return  Column(
    children: [
                 Align(
                    alignment: Alignment.topLeft,
                   child: const Text(
                              
                           "Tourist Guidelines",
                           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                         ),
                 ),
          const SizedBox(height: 12),
      SizedBox(
          height: 250,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            itemCount: 3,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, __) => const GuidecardSkeleton(),
          ),
        ),
    ],
  );
}

