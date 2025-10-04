import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:treatwalk/model/feed_model.dart';
import 'package:treatwalk/treatwalk_controller/treatwalk_controller.dart';
import 'package:logger/logger.dart';

import '../model/signup_model.dart';

Logger logger = Logger();

class ApiService {
  final controller = Get.find<TreatWalkController>();

  static String baseUrl = "https://treatwalkapi.equitysoft.net/api/auth";
  static String baseUrl2 = "https://treatwalkapi.equitysoft.net/api/feed";

  static Future<Map<String, dynamic>> signUpUser(
    SignUpModel model,
    File image,
  ) async {
    try {
      final Map<String, String> body = model.toMap();
      final url = Uri.parse("$baseUrl/signup");

      final request = http.MultipartRequest('POST', url);
      request.fields.addAll(body);
      request.files.add(await http.MultipartFile.fromPath('image', image.path));

      logger.i("Signup Request Body ::: ${jsonEncode(model.toMap())}");

      http.StreamedResponse response = await request.send();

      final responseBody = await response.stream.bytesToString();
      logger.w("Signup Response:: $responseBody");

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(responseBody);

        final int status = data["s"] ?? 0;
        final String message = data["m"] ?? "Unknown error";

        if (status == 1) {
          final token = data["token"]?.toString() ?? "";
          final apiKey = data["apiKey"]?.toString() ?? "";

          await saveAuth(token, apiKey);
          return {"success": true, "message": message, "r": data["r"]};
        } else {
          return {"success": false, "message": message};
        }
      } else {
        return {
          "success": false,
          "message": "Server error: ${response.statusCode}",
        };
      }
    } catch (e) {
      logger.e("Error in signUpUser: $e");
      return {"success": false, "message": e.toString()};
    }
  }

  static Future<Map<String, dynamic>> getUserById(String userId) async {
    // final auth = await ApiService.getAuth();

    try {
      final auth = await ApiService.getAuth();

      final url = Uri.parse(
        "https://treatwalkapi.equitysoft.net/api/user/get-user-by-id?user_id=$userId",
      );
      print("Fetching user with ID: $userId");
      print("Using Token: ${auth["token"]}");
      print("Using ApiKey: ${auth["apikey"]}");

      logger.w("Id get user in method ::  $userId");
      final response = await http.get(
        url,
        headers: {"Content-Type": "application/json",
        "apikey":auth["apikey"]??"",
          "token":auth["token"]??""

        },
      );
      print("Get User by Id Response code: ${response.statusCode}");
      print(" get user Response body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {"success": true, "data": data};
      } else {
        return {
          "success": false,
          "message": "Server error: ${response.statusCode}",
          "body": response.body,
        };
      }
    } catch (e) {
      print("Error in getUserById: $e");
      return {"success": false, "message": e.toString()};
    }
  }

  static Future<void> saveAuth(String token, String apikey) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", token);
    await prefs.setString("apikey", apikey);
  }

  static Future<Map<String, String?>> getAuth() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      "token": prefs.getString("token"),
      "apikey": prefs.getString("apikey"),
    };
  }

  static void debugAuth() async {
    final auth = await ApiService.getAuth();
    print("Saved Token: ${auth["token"]}");
    print("Saved ApiKey: ${auth["apikey"]}");
  }

  Future<void> clearAuth() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");
    await prefs.remove("apikey");
  }

  static Future<Map<String, dynamic>> loginUser(
    emailController,
    passwordController,
    role,
  ) async {
    try {
      final url = Uri.parse("$baseUrl/login");
      // print("Print Model ::::${jsonEncode(model.toMap())}");

      final Map<String, dynamic> body = {
        "email": emailController,
        "password": passwordController,
        "role": role,
      };

      // print("Login Request: ${jsonEncode(body)}");
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          // "Content-Type": "application/x-www-form-urlencoded",
        },
        body: jsonEncode(body),

        // body: body
      );

      // print("Print Model ::::${jsonEncode(model.toMap())}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        final int status = data["s"] ?? 0;
        final String message = data["m"] ?? "Unknown error";

        if (status == 1) {
          final token = data["token"]?.toString() ?? "";
          final apiKey = data["apiKey"]?.toString() ?? "";

          await saveAuth(token, apiKey);
          print("Response${response.body}");

          print("Login Success: $message");
          return {"success": true, "message": message, "r": data['r']};
        } else {
          print("Login Failed: $message");
          return {"success": false, "message": message};
        }
      } else {
        print("HTTP Error: ${response.statusCode} - ${response.body}");
        return {
          "success": false,
          "message": "Server error: ${response.statusCode}",
        };
      }
    } catch (e) {
      print("Error in loginUser: $e");
      return {"success": false, "message": e.toString()};
    }
  }

  static Future<Map<String, dynamic>> updateProfile(SignUpModel model) async {
    try {
      final auth = await getAuth();

      final url = Uri.parse(
        "https://treatwalkapi.equitysoft.net/api/user/edit-user",
      );

      print("Update Profile Request: ${jsonEncode(model.toMap())}");
      print("Using Token: ${auth["token"]}");
      print("Using ApiKey: ${auth["apikey"]}");

      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "token": auth["token"] ?? "",
          "apikey": auth["apikey"] ?? "",
        },
        body: jsonEncode(model.toMap()),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final int status = data["s"] ?? 0;
        final String message = data["m"] ?? "Unknown error";

        if (status == 1) {
          print("Profile Update Success: $message");
          return {"success": true, "message": message, "r": data["r"]};
        } else {
          print("Profile Update Failed: $message");
          return {"success": false, "message": message};
        }
      } else {
        print("HTTP Error: ${response.statusCode} - ${response.body}");
        return {
          "success": false,
          "message": "Server error: ${response.statusCode}",
        };
      }
    } catch (e) {
      print("Error in updateProfile: $e");
      return {"success": false, "message": e.toString()};
    }
  }

  static Future<Map<String, dynamic>> addFeed(FeedModel feedModel) async {
    try {
      final url = Uri.parse(
        "https://treatwalkapi.equitysoft.net/api/feed/add-feed",
      );

      print("add Feed  Request: ${jsonEncode(feedModel.toMap())}");

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(feedModel.toMap()),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final int status = data["s"] ?? 0;
        final String message = data["m"] ?? "Unknown error";

        if (status == 1) {
          print("Feed add Success: $message");
          return {"success": true, "message": message, "r": data["r"]};
        } else {
          print("Feed add Failed: $message");
          return {"success": false, "message": message};
        }
      } else {
        print("HTTP Error: ${response.statusCode} - ${response.body}");
        return {
          "success": false,
          "message": "Server error: ${response.statusCode}",
        };
      }
    } catch (e) {
      print("Error in add feed: $e");
      return {"success": false, "message": e.toString()};
    }
  }

  // static Future<Map<String, dynamic>> updateProfile(SignUpModel model) async {
  //   try {
  //
  //
  //     final auth = await getAuth();
  //
  //     final url = Uri.parse("https://treatwalkapi.equitysoft.net/api/user/edit-user");
  //
  //     print("Update Profile Request: ${jsonEncode(model.toMap())}");
  //
  //     final response = await http.post(
  //       url,
  //       headers: {
  //         "Content-Type": "application/json",
  //         "token": auth["token"] ?? "",
  //         "apikey": auth["apikey"] ?? "",
  //
  //       },
  //       body: jsonEncode(model.toMap()),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final Map<String, dynamic> data = jsonDecode(response.body);
  //       final int status = data["s"] ?? 0;
  //       final String message = data["m"] ?? "Unknown error";
  //
  //       if (status == 1) {
  //         print("Profile Update Success: $message");
  //         return {"success": true, "message": message,"token": token,
  //           "apiKey": apiKey,
  //           "r": data["r"]};
  //       } else {
  //         print("Profile Update Failed: $message");
  //         return {"success": false, "message": message};
  //       }
  //     } else {
  //       print("HTTP Error: ${response.statusCode} - ${response.body}");
  //       return {"success": false, "message": "Server error: ${response.statusCode}"};
  //     }
  //   } catch (e) {
  //     print("Error in updateProfile: $e");
  //     return {"success": false, "message": e.toString()};
  //   }
  // }

  static Future<Map<String, dynamic>> forgotPassword(SignUpModel model) async {
    try {
      final url = Uri.parse("$baseUrl/forget-password");
      print("Print Model ::::${jsonEncode(model.toMap())}");

      // final body = {
      //   "email": model.email,
      //   "role":model.role
      // };

      // print("forgot Request: ${jsonEncode(body)}");
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        // body: body
        // body: jsonEncode(body),
        body: jsonEncode(model.toMap()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        final int status = data["s"] ?? 0;
        final String message = data["m"] ?? "Unknown error";

        if (status == 1) {
          print("forgot Success: $message");
          return {"success": true, "message": message};
        } else {
          print("forgot Failed: $message");
          return {"success": false, "message": message};
        }
      } else {
        print("HTTP Error: ${response.statusCode} - ${response.body}");
        return {
          "success": false,
          "message": "Server error: ${response.statusCode}",
        };
      }
    } catch (e) {
      print("Error in forgotPassword: $e");
      return {"success": false, "message": e.toString()};
    }
  }
}
