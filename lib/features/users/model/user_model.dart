class UserModel {
  final String name;
  final String lastname;
  final String city;
  final String image;
  final String id;

  const UserModel({
    required this.name,
    required this.lastname,
    required this.city,
    required this.image,
    required this.id,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json["name"],
      lastname: json["lastname"],
      city: json["city"],
      image: json["image"],
      id: json["id"],
    );
  }

  Map<String, dynamic> toJson(){
    return{"name" : name, "lastname" : lastname, "city" : city};
  }
}
