class User {
  String id;

  User.fromJson(Map<String, dynamic> json)
    : id = json['id'];
}