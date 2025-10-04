import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:googles/map_controller.dart';
import 'db_service.dart';
import 'model.dart';

class MarkerListScreen extends StatelessWidget {
   MarkerListScreen({super.key});


  final controller=Get.find<MapController>();
  // @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Markers")),
      body: Obx(()=>controller.markersList.isEmpty
          ? const Center(child: Text("No markers found"))
          : ListView.builder(
        itemCount: controller.markersList.length,
        itemBuilder: (context, index) {
          print("Length of marker list:::${controller.markersList.length}");
          final marker = controller.markersList[index];
          return ListTile(
            leading: const Icon(Icons.place),
            title: Text(marker.name),
            trailing: IconButton(onPressed: () async {
              await DbService().deleteMarker(marker.markerId);
              await controller.loadMarkers2();
              await controller.loadMarkers();
              await DbService().getMarkers();

            }, icon: Icon(Icons.close)),
          );
        },
      ),)
    );
  }
}
