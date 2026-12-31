import 'package:cloud_firestore/cloud_firestore.dart';

enum UserRole { user, moderator, admin }

class RoleService {
  RoleService._();

  static final RoleService instance = RoleService._();

  UserRole _currentRole = UserRole.user;

  UserRole get currentRole => _currentRole;

  bool get isAdmin => _currentRole == UserRole.admin;

  bool get isModeratorOrAdmin =>
      _currentRole == UserRole.moderator || _currentRole == UserRole.admin;

  Future<UserRole> fetchUserRole(String uid) async {
    try {
      final doc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      final roleString = (doc.data()?['role'] as String?)?.toLowerCase();
      _currentRole = _parseRole(roleString);
      return _currentRole;
    } catch (_) {
      _currentRole = UserRole.user;
      return _currentRole;
    }
  }

  void clearRole() {
    _currentRole = UserRole.user;
  }

  UserRole _parseRole(String? value) {
    switch (value) {
      case 'admin':
        return UserRole.admin;
      case 'moderator':
        return UserRole.moderator;
      default:
        return UserRole.user;
    }
  }
}
