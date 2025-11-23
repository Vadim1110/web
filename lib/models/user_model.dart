class UserModel {
  final String name;
  final int age;
  final String education;
  final String hobby;
  final String email;
  final String phone;

  UserModel({
    required this.name,
    required this.age,
    required this.education,
    required this.hobby,
    required this.email,
    required this.phone,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'age': age,
        'education': education,
        'hobby': hobby,
        'email': email,
        'phone': phone,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        name: json['name'],
        age: json['age'],
        education: json['education'],
        hobby: json['hobby'],
        email: json['email'],
        phone: json['phone'],
      );
}
