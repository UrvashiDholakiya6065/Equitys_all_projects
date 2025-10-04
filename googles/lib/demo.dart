
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:get/get.dart';
import 'package:googles/marker_list.dart';
import 'map_controller.dart';

class SimpleMapGetX extends StatelessWidget {
  SimpleMapGetX({super.key});

  final MapController controller = Get.put(MapController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Stack(
        children: [
          Obx(() {
            if (controller.cameraPosition.value == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return GoogleMap(
              initialCameraPosition: controller.cameraPosition.value!,
              markers:  controller.markers.toSet(),
              circles: controller.circles.toSet(),
              myLocationEnabled: true,
              zoomControlsEnabled: false,
              onTap: (pos)  {
                controller.showDialogBox(pos,);
                // await   controller.addMarker(pos);
              },
            );
          }),
          Positioned(
            top: 50,
            right:16,
            child:ElevatedButton(onPressed: (){
              Get.to(MarkerListScreen());
            }, child: Text("View List")),

          ),
        ],
      )
    );
  }
}
