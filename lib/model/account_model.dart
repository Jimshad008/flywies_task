class Account{
  final String name;
  final String email;
  final String mobile;
  final String password;

//<editor-fold desc="Data Methods">
  const Account({
    required this.name,
    required this.email,
    required this.mobile,
    required this.password,
  });


  Account copyWith({
    String? name,
    String? email,
    String? mobile,
    String? password,
  }) {
    return Account(
      name: name ?? this.name,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': this.name,
      'email': this.email,
      'mobile': this.mobile,
      'password': this.password,
    };
  }

  factory Account.fromMap(Map<String, dynamic> map) {
    return Account(
      name: map['name'] ??"",
      email: map['email']??"",
      mobile: map['mobile']??"",
      password: map['password']??"",
    );
  }

//</editor-fold>
}