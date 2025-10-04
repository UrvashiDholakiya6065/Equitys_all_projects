import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:treatwalk/treatwalk_controller/treatwalk_controller.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});
// final controller=Get.find<TreatWalkController>();
final controller=Get.find<TreatWalkController>();

  var currentIndex = ValueNotifier(0);
  final pages = [
    Center(child: Text("Home Page", style: TextStyle(fontSize: 24))),
    Center(child: Text("Profile Page", style: TextStyle(fontSize: 24))),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Post View"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
         Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset:  Offset(0, 3),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                 CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage('assets/profile_image.png'),
                ),
                 SizedBox(width: 10),
                 Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Bobbi Carey",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      SizedBox(height: 2),
                      Text("Jan 12  · 10 min ago",
                          style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
             OutlinedButton(
               onPressed: () {},
               style: OutlinedButton.styleFrom(
                 shape: RoundedRectangleBorder(
                   borderRadius: BorderRadius.circular(20),
                 ),
                 side: BorderSide(color: Colors.green),
               ),
               child: Text("Follow", style: TextStyle(color: Colors.green)),
             ),

             Icon(Icons.more_vert, color: Colors.grey[600]),
              ],
            ),

             SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              decoration: BoxDecoration(
                color:  Color(0xFFF3F6F4),
                borderRadius: BorderRadius.circular(12),
              ),
              child:  Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text("Time", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      SizedBox(height: 6),
                      Text("45:07",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                  SizedBox(
                    height: 40,
                    child: VerticalDivider(
                      color: Colors.grey,
                      thickness: 1,
                    ),
                  ),
                  Column(
                    children: [
                      Text("Distance", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      SizedBox(height: 6),
                      Text("7.08km",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                  SizedBox(
                    height: 40,
                    child: VerticalDivider(
                      color: Colors.grey,
                      thickness: 1,
                    ),
                  ),
                  Column(
                    children: [
                      Text("Pace", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      SizedBox(height: 6),
                      Text("12:05",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                ],
              ),
            ),


             SizedBox(height: 12),

             Text(
              "Fun time walking with the pups at the garden—fresh air, blooming flowers, and wagging tails! 🌸🐶",
              style: TextStyle(fontSize: 14, height: 1.4),
            ),


             SizedBox(height: 12),

            // ClipRRect(
            //   borderRadius: BorderRadius.circular(12),
            //   child: Image.asset(
            //     'assets/profile_image.png',
            //     height: 180,
            //     width: double.infinity,
            //     fit: BoxFit.cover,
            //   ),
            // ),
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: AssetImage('assets/profile_image.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

             SizedBox(height: 12),

            Row(
              children: [
                 Icon(Icons.favorite, color: Colors.green),
                 SizedBox(width: 6),
                 Text("349 Likes",
                    style: TextStyle(fontWeight: FontWeight.w600)),
                 SizedBox(width: 18),
                Icon(Icons.comment, color: Colors.grey[700]),
                 SizedBox(width: 6),
                 Text("14 Comments",
                    style: TextStyle(color: Colors.grey)),
              ],
            ),
          ],
        ),
            )
            // Text(controller.object.email),
            // Text(controller.object.id.toString()),
          ],
        ),
      ),
      // floatingActionButton: FloatingActionButton(onPressed: (){
      //
      //   Get.to(AddFeedScreen());
      // },child: Icon(CupertinoIcons.add),),
    );
  }
}
