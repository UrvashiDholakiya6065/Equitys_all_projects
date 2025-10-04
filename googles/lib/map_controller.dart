// import 'package:get/get.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:googles/db_service.dart';
// import 'package:googles/model.dart';
//
// class MapController extends GetxController {
//   var markers = <Marker>{}.obs;
//   var circles = <Circle>{}.obs;
//   var cameraPosition = Rxn<CameraPosition>();
//   Position? currentPos;
//   TextEditingController textController = TextEditingController();
//   TextEditingController disController = TextEditingController();
//
//   @override
//   void onInit() {
//     super.onInit();
//     getCurrentLocation();
//     DbService().getMarkers();
//   }
//
//   showDialogBox(pos) {
//     final markerId = MarkerId(pos.toString());
//
//     Get.dialog(
//       AlertDialog(
//         title: Text('Select From'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextFormField(controller: textController),
//             SizedBox(height: 5,),
//             TextFormField(controller: disController),
//
//             SizedBox(height: 50),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 TextButton(onPressed: () => Get.back(), child: Text("Cancel")),
//                 TextButton(
//                   onPressed: () async {
//                     await addMarker(pos);
//                     Get.back();
//                     DbService().insertMarker(
//                       MarkerModel(
//                         name: textController.text,
//                         description: disController.text,
//                         markerId: markerId.value,
//                       ),
//                     );
//                     textController.clear();
//                   },
//                   child: Text("Save"),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Future<void> getCurrentLocation() async {
//     await Geolocator.requestPermission();
//
//     currentPos = await Geolocator.getCurrentPosition();
//
//     cameraPosition.value = CameraPosition(
//       target: LatLng(currentPos!.latitude, currentPos!.longitude),
//       zoom: 15,
//     );
//
//     markers.add(
//       Marker(
//         markerId: const MarkerId("me"),
//         position: LatLng(currentPos!.latitude, currentPos!.longitude),
//         infoWindow: const InfoWindow(title: "You are here"),
//       ),
//     );
//   }
//
//   // Future<void> addMarker(LatLng pos) async {
//   //   if (currentPos == null) return;
//   //
//   //   String locationName = "Unknown place";
//   //   try {
//   //     List<Placemark> placemarks = await placemarkFromCoordinates(pos.latitude, pos.longitude);
//   //     if (placemarks.isNotEmpty) {
//   //       // final place = placemarks.first;
//   //       // locationName = "${place.name}, ${place.locality}";
//   //       locationName = textController.text;
//   //     }
//   //   } catch (e) {
//   //     locationName = "Unknown location";
//   //   }
//   //
//   //   double distance = Geolocator.distanceBetween(
//   //     currentPos!.latitude, currentPos!.longitude,
//   //     pos.latitude, pos.longitude,
//   //   );
//   //
//   //   circles.clear();
//   //   circles.add(
//   //     Circle(
//   //       circleId: const CircleId("area"),
//   //       center: LatLng(currentPos!.latitude, currentPos!.longitude),
//   //       radius: 800,
//   //       fillColor: Colors.blue.withOpacity(0.2),
//   //       strokeColor: Colors.blue,
//   //       strokeWidth: 2,
//   //     ),
//   //   );
//   //
//   //   markers.add(
//   //     Marker(
//   //       markerId: MarkerId(pos.toString()),
//   //       position: pos,
//   //       infoWindow: InfoWindow(title: locationName),
//   //     ),
//   //   );
//   //
//   //   if (distance <= 800) {
//   //     Fluttertoast.showToast(msg: "Inside 800m");
//   //   } else {
//   //     Fluttertoast.showToast(msg: "Outside 800m");
//   //   }
//   // }
//
//   Future<void> loadMarkers() async {
//     final savedMarkers = await DbService().getMarkers();
//     markers.clear();
//     for (var m in savedMarkers) {
//       markers.add(
//         Marker(
//           markerId: MarkerId(m.markerId),
//           position: LatLng(m.lat, m.lng),
//           infoWindow: InfoWindow(title: m.name, snippet: m.description),
//         ),
//       );
//     }
//   }
//
//
//   Future<void> addMarker(LatLng pos) async {
//     if (currentPos == null) return;
//
//     String locationName =
//         textController.text.isNotEmpty ? textController.text : "Unknown place";
//
//     double distance = Geolocator.distanceBetween(
//       currentPos!.latitude,
//       currentPos!.longitude,
//       pos.latitude,
//       pos.longitude,
//     );
//
//     circles.clear();
//     circles.add(
//       Circle(
//         circleId: const CircleId("area"),
//         center: LatLng(currentPos!.latitude, currentPos!.longitude),
//         radius: 800,
//         fillColor: Colors.blue.withOpacity(0.2),
//         strokeColor: Colors.blue,
//         strokeWidth: 2,
//       ),
//     );
//
//     final markerId = MarkerId(pos.toString());
//
//     markers.add(
//       Marker(
//         markerId: markerId,
//         position: pos,
//         infoWindow: InfoWindow(
//           snippet: "Edit/Delete",
//           onTap: () {
//             showMarkerOptions(markerId, pos, locationName);
//           },
//           title: locationName,
//         ),
//       ),
//     );
//
//     if (distance <= 800) {
//       Fluttertoast.showToast(msg: "Inside 800m");
//     } else {
//       Fluttertoast.showToast(msg: "Outside 800m");
//     }
//   }
//
//   void showMarkerOptions(MarkerId id, LatLng pos, String oldName) {
//     textController.text = oldName;
//
//     Get.dialog(
//       AlertDialog(
//         title: Text("Marker Options"),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextFormField(controller: textController),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 TextButton(
//                   onPressed: () {
//                     markers.removeWhere((m) => m.markerId == id);
//                     Get.back();
//                   },
//                   child: Text("Delete"),
//                 ),
//
//                 TextButton(
//                   onPressed: () {
//                     markers.removeWhere((m) => m.markerId == id);
//                     addMarker(pos);
//                     Get.back();
//                   },
//                   child: Text("Update"),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'db_service.dart';
import 'model.dart';
import 'notification_service.dart';

class MapController extends GetxController {
  var markers = <Marker>{}.obs;
  RxList<MarkerModel> markersList = <MarkerModel>[].obs;
  var circles = <Circle>{}.obs;
  var cameraPosition = Rxn<CameraPosition>();
  Position? currentPos;
  TextEditingController textController = TextEditingController();
  TextEditingController disController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    DbService().getMarkers();
    getCurrentLocation();
    loadMarkers();
    loadMarkers2();
  }

  Future<void> getCurrentLocation() async {
    await Geolocator.requestPermission();
    currentPos = await Geolocator.getCurrentPosition();

    cameraPosition.value = CameraPosition(
      target: LatLng(currentPos!.latitude, currentPos!.longitude),
      zoom: 15,
    );

    markers.add(
      Marker(
        markerId: MarkerId("me"),
        position: LatLng(currentPos!.latitude, currentPos!.longitude),
        infoWindow: InfoWindow(title: "You are here"),
      ),
    );
  }

  Future<void> loadMarkers() async {
    final savedMarkers = await DbService().getMarkers();
    markers.clear();
    for (var m in savedMarkers) {
      markers.add(
        Marker(
          markerId: MarkerId(m.markerId),
          position: LatLng(m.lat ?? 0.0, m.lng ?? 0.0),
          infoWindow: InfoWindow(
            title: m.name,
            snippet: m.description,
            onTap: () {
              showMarkerOptions(
                MarkerId(m.markerId),
                LatLng(m.lat ?? 0.0, m.lng ?? 0.0),
                m,
              );
            },
          ),
        ),
      );
    }
  }

  Future<void> loadMarkers2() async {
    final savedMarkers = await DbService().getMarkers();
    markersList.clear();
    markersList.addAll(savedMarkers);
  }

  showDialogBox(LatLng pos) {
    final markerId = DateTime.now().toString();

    Get.dialog(
      AlertDialog(
        title: Text('Add Marker'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: textController,
              inputFormatters: [LengthLimitingTextInputFormatter(10), FilteringTextInputFormatter.deny(RegExp(r' {2,}')),          // prevent multiple spaces
              ],

              decoration: InputDecoration(labelText: "Name"),
            ),
            SizedBox(height: 5),
            TextFormField(
              controller: disController,
              decoration: InputDecoration(labelText: "Description  (optional)"),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(onPressed: () => Get.back(), child: Text("Cancel")),
                // TextButton(
                //   onPressed: () async {
                //     await addMarker(pos, markerId);
                //     await DbService().insertMarker(
                //       MarkerModel(
                //         markerId: markerId,
                //         name: textController.text,
                //         description: disController.text,
                //         lat: pos.latitude,
                //         lng: pos.longitude,
                //       ),
                //     );
                //     await DbService().getMarkers();
                //     await loadMarkers2();
                //     textController.clear();
                //     disController.clear();
                //     Get.back();
                //   },
                //   child: Text("Save"),
                // ),
                TextButton(
                  onPressed: () async {
                    String name = textController.text.trim();

                    if (name.isEmpty) {
                      Get.snackbar(
                        "Validation Error",
                        "Name cannot be empty",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.redAccent,
                        colorText: Colors.white,
                      );
                      return;
                    }

                    if (name.length < 3) {
                      Get.snackbar(
                        "Validation Error",
                        "Name must be at least 3 characters",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.redAccent,
                        colorText: Colors.white,
                      );
                      textController.clear();
                      disController.clear();
                      return;
                    }

                    if (name.length > 10) {
                      Get.snackbar(
                        "Validation Error",
                        "Name cannot be more than 10 characters",
                        snackPosition: SnackPosition.BOTTOM,
                        backgroundColor: Colors.redAccent,
                        colorText: Colors.white,
                      );
                      textController.clear();
                      disController.clear();
                      return;
                    }

                    await addMarker(pos, markerId);
                    await DbService().insertMarker(
                      MarkerModel(
                        markerId: markerId,
                        name: name,
                        description: disController.text,
                        lat: pos.latitude,
                        lng: pos.longitude,
                      ),
                    );
                    await DbService().getMarkers();
                    await loadMarkers2();
                    textController.clear();
                    disController.clear();
                    Get.back();
                  },
                  child: Text("Save"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> addMarker(LatLng pos, String markerId) async {
    if (currentPos == null) return;

    String locationName =
        textController.text.isNotEmpty ? textController.text : "Current place";

    double distance = Geolocator.distanceBetween(
      currentPos!.latitude,
      currentPos!.longitude,
      pos.latitude,
      pos.longitude,
    );

    circles.clear();
    circles.add(
      Circle(
        circleId: const CircleId("area"),
        center: LatLng(currentPos!.latitude, currentPos!.longitude),
        radius: 800,
        fillColor: Colors.blue.withOpacity(0.2),
        strokeColor: Colors.blue,
        strokeWidth: 2,
      ),
    );

    markers.add(
      Marker(
        markerId: MarkerId(markerId),
        position: pos,
        infoWindow: InfoWindow(
          title: locationName,
          snippet: "Edit/Delete",
          onTap: () {
            showMarkerOptions(
              MarkerId(markerId),
              pos,
              MarkerModel(
                markerId: markerId,
                name: locationName,
                description: disController.text,
                lat: pos.latitude,
                lng: pos.longitude,
              ),
            );
          },
        ),
      ),
    );

    if (distance <= 800) {
      NotificationService.showNotification(
        title: locationName,
        body: "${locationName} is nearby 800m, check it out.",
      );
      // Flutter toast.showToast(msg: "Inside 800m");
    } else {
      Fluttertoast.showToast(msg: "Outside 800m");
    }
  }

  void showMarkerOptions(MarkerId id, LatLng pos, MarkerModel marker) {
    textController.text = marker.name;
    disController.text = marker.description;

    Get.dialog(
      AlertDialog(
        title: Text("Edit Marker Options"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: textController,
              decoration: InputDecoration(labelText: "Name"),
            ),
            SizedBox(height: 5),
            TextFormField(
              enabled: marker.description.isNotEmpty,
              controller: disController,
              decoration: InputDecoration(labelText: "Description  (optional)"),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () async {
                    await DbService().deleteMarker(id.value);
                    await loadMarkers();
                    await DbService().getMarkers();
                    Get.back();
                  },
                  child: Text("Delete"),
                ),

                TextButton(
                  onPressed: () async {
                    final updated = MarkerModel(
                      id: marker.id,
                      markerId: marker.markerId,
                      name: textController.text,
                      description: disController.text.isNotEmpty
                          ? disController.text
                          : marker.description,
                      lat: pos.latitude,
                      lng: pos.longitude,
                    );
                    await DbService().updateMarker(updated);
                    await loadMarkers();
                    await loadMarkers2();

                    // final updated = MarkerModel(
                    //   markerId: id.value,
                    //   name: textController.text,
                    //   description: disController.text,
                    //   lat: pos.latitude,
                    //   lng: pos.longitude,
                    // );
                    // await addMarker(pos, id.value);
                    // await DbService().updateMarker(updated);
                    Get.back();
                  },
                  child: Text("Update"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
