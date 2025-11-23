class Resume {
  final String name;
  final int age;
  final String education;
  final String hobby;
  final String email;
  final String phone;

  Resume({
    required this.name,
    required this.age,
    required this.education,
    required this.hobby,
    required this.email,
    required this.phone,
  });

  factory Resume.fromJson(Map<String, dynamic> json) {
    return Resume(
      name: json['name'],
      age: json['age'],
      education: json['education'],
      hobby: json['hobby'],
      email: json['email'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'education': education,
      'hobby': hobby,
      'email': email,
      'phone': phone,
    };
  }
}
