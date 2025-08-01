enum UserRole { user, admin }

class User {
  int id;
  String fullname;
  String email;
  String? phone;
  DateTime? dob;
  String? address;
  int? locationId;
  UserRole role;
  DateTime? updatedAt;
  DateTime? createdAt;

  User({
    this.id=0,
    this.fullname="Guest",
    this.email="ikennaidigo@mrsholdings.com",
    this.phone,
    this.dob,
    this.address,
    this.locationId,
    this.role = UserRole.user,
    this.updatedAt,
    this.createdAt,
  });

  String get initials {
    return fullname.isNotEmpty
        ? fullname.trim().split(' ').map((e) => e[0].toUpperCase()).take(2).join()
        : '';
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      fullname: json['fullname'],
      email: json['email'],
      phone: json['phone'],
      dob: json['dob'] != null ? DateTime.parse(json['dob']) : null,
      address: json['address'],
      locationId: json['locationid'],
      role: json['role'] == 'admin' ? UserRole.admin : UserRole.user,
      updatedAt: json['updatedat'] != null ? DateTime.parse(json['updatedat']) : null,
      createdAt: DateTime.parse(json['createdat']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullname': fullname,
    'email': email,
    'phone': phone,
    'dob': dob?.toIso8601String(),
    'address': address,
    'locationid': locationId,
    'role': role == UserRole.admin ? 'admin' : 'user',
    
  };
}