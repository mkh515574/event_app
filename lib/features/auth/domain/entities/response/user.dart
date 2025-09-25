class User{
  String name;
  String email;
  static const String collectionName = "Users";
  String userId;
  String userImage;
  String createdAt;

  User({
    required this.createdAt,
    required this.name,
    required this.email,
    this.userId = "",
    this.userImage = "",
  });


}
