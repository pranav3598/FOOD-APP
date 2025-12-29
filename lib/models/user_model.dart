class AppUser {
  final String uid;
  final String email;
  final String role;

  AppUser({required this.uid, required this.email, this.role = 'customer'});

  Map<String, dynamic> toFirestore() {
    return {
      'uid': uid,
      'email': email,
      'role': role,
    };
  }

  factory AppUser.fromFirestore(Map<String, dynamic> firestore) {
    return AppUser(
      uid: firestore['uid'],
      email: firestore['email'],
      role: firestore['role'] ?? 'customer',
    );
  }
}
