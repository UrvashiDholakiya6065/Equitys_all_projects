class UserModel {
  int? id;
  String userEmail;
  String userName;
  String passWord;
  String mobileNo;

  UserModel({
    this.id,
    this.userEmail = "",
    this.userName = "",
    this.passWord = "",
    this.mobileNo = "",
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      userEmail: map['userEmail'],
      userName: map['userName'],
      passWord: map['password'],
      mobileNo: map['mobileNo']
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userEmail': userEmail,
      'userName': userName,
      'password': passWord,
      'mobileNo':mobileNo
    };
  }
}
