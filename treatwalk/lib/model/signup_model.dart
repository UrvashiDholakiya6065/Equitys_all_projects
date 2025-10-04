// class SignUpModel {
//
//   String fName;
//   String iName;
//   String email;
//   String dob;
//   String password;
//   int weightUnit;
//   int loginType;
//   int distanceUnit;
//
//   SignUpModel({
//     this.fName = "",
//     this.iName = "",
//     this.email = "",
//     this.dob = "",
//     this.password = "",
//     this.weightUnit = 0,
//     this.loginType = 0,
//     this.distanceUnit = 0,
//   });
//
//   factory SignUpModel.fromMap(Map<String, dynamic> map) {
//     return SignUpModel(
//       fName: map['fName'],
//       iName: map['iName'],
//       email: map['email'],
//       dob: map['dob'],
//       password: map['password'],
//       weightUnit: map['weightUnit'],
//       loginType: map['loginType'],
//       distanceUnit: map['distanceUnit'],
//     );
//   }
//   Map<String,dynamic> toMap(){
//     return {
//       'fName':fName,
//       'iName':iName,
//       'email':email,
//       'dob':dob,
//       'password':password,
//       'weightUnit':weightUnit,
//       'loginType':loginType,
//       'distanceUnit':distanceUnit
//   };
// }
// }

// Parse JSON string → SignUpModel object


class SignUpModel {
  int? id;
  int role;
  int loginType;
  String? socialToken;
  String? image;
  String username;
  String fName;
  String lName;
  String email;
  String password;
  String reEnterPassword;
  double? lat;
  double? lang;
  String? fpToken;
  int streakCount;
  String? lastActivityDate;
  String? tempEmail;
  int unreadCount;
  int weightUnit;
  int distanceUnit;
  String dob;
  String? coverImage;
  String? location;
  String? description;
  int isEmailMarketing;
  int countryId;
  int cityId;
  int status;
  String createdAt;
  String updatedAt;
  String? countryName;
  String? cityName;
  String apikey;
  String token;
  List<dynamic> dogDetails;

  SignUpModel({
    this.id,
    this.role = 0,
    this.loginType = 0,
    this.socialToken,
    this.image,
    this.username = "",
    this.fName = "",
    this.lName = "",
    this.email = "",
    this.password = "",
    this.reEnterPassword="",
    this.lat,
    this.lang,
    this.fpToken,
    this.streakCount = 0,
    this.lastActivityDate,
    this.tempEmail,
    this.unreadCount = 0,
    this.weightUnit = 0,
    this.distanceUnit = 0,
    this.dob = "",
    this.coverImage,
    this.location,
    this.description,
    this.isEmailMarketing = 0,
    this.countryId = 0,
    this.cityId = 0,
    this.status = 0,
    this.createdAt = "",
    this.updatedAt = "",
    this.countryName,
    this.cityName,
    this.apikey = "",
    this.token = "",
    this.dogDetails = const [],
  });

  factory SignUpModel.fromMap(Map<String, dynamic> map) {
    return SignUpModel(
      id: map['id'] ?? 0,
      role: map['role'] ?? 0,
      loginType: map['login_type'] ?? 0,
      socialToken: map['social_token'],
      image: map['image'],
      username: map['username'] ?? "",
      fName: map['fname'] ?? "",
      lName: map['lname'] ?? "",
      email: map['email'] ?? "",
      password: map['password'] ?? "",
      reEnterPassword: map['reEnterPassword'] ?? "",
      lat: map['lat'] != null ? (map['lat'] as num).toDouble() : null,
      lang: map['lang'] != null ? (map['lang'] as num).toDouble() : null,
      fpToken: map['fp_token'],
      streakCount: map['streak_count'] ?? 0,
      lastActivityDate: map['last_activity_date'],
      tempEmail: map['temp_email'],
      unreadCount: map['unread_count'] ?? 0,
      weightUnit: map['weight_unit'] ?? 0,
      distanceUnit: map['distance_unit'] ?? 0,
      dob: map['dob'] ?? "",
      coverImage: map['cover_image'],
      location: map['location'],
      description: map['description'],
      isEmailMarketing: map['is_email_marketing'] ?? 0,
      countryId: map['country_id'] ?? 0,
      cityId: map['city_id'] ?? 0,
      status: map['status'] ?? 0,
      createdAt: map['created_at'] ?? "",
      updatedAt: map['updated_at'] ?? "",
      countryName: map['country_name'],
      cityName: map['city_name'],
      apikey: map['apikey'] ?? "",
      token: map['token'] ?? "",
      dogDetails: map['dog_details'] ?? [],
    );
  }
  // Map<String,String> toJson(){
  //   return {
  //     'id':id.toString(),
  //     'email':email,
  //     'password':password,
  //     'fname':fName,
  //     'lname':lName,
  //     'dob':dob,
  //     'weight_unit':weightUnit.toString(),
  //     'login_type':loginType.toString(),
  //     'distance_unit':distanceUnit.toString(),
  //     'location':location.toString(),
  //
  //   };
  // }

  Map<String, String> toMap() {
    return {
      'id': id.toString(),
      'role': role.toString(),
      'login_type': loginType.toString(),
      'social_token': socialToken.toString(),
      'image': image.toString(),
      'username': username,
      'fname': fName,
      'lname': lName,
      'email': email,
      'password': password,
      'reEnterPassword':reEnterPassword,
      'lat': lat.toString(),
      'lang': lang.toString(),
      'fp_token': fpToken.toString(),
      'streak_count': streakCount.toString(),
      'last_activity_date': lastActivityDate.toString(),
      'temp_email': tempEmail.toString(),
      'unread_count': unreadCount.toString(),
      'weight_unit': weightUnit.toString(),
      'distance_unit': distanceUnit.toString(),
      'dob': dob,
      'cover_image': coverImage.toString(),
      'location': location.toString(),
      'description': description.toString(),
      'is_email_marketing': isEmailMarketing.toString(),
      'country_id': countryId.toString(),
      'city_id': cityId.toString(),
      'status': status.toString(),
      'created_at': createdAt,
      'updated_at': updatedAt,
      'country_name': countryName.toString(),
      'city_name': cityName.toString(),
      'apikey': apikey,
      'token': token,
      'dog_details': dogDetails.toString(),
    };
  }
}
