enum UserRole {
  admin,
  staff,
}

extension UserRoleExtension on UserRole {
  String get name {
    switch (this) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.staff:
        return 'Staff';
    }
  }

  bool get isAdmin => this == UserRole.admin;
  bool get isStaff => this == UserRole.staff;
}
