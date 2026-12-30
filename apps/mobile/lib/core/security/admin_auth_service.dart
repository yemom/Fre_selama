import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AdminUser {
  final String id;
  final String email;
  final String fullName;
  final String preferredLanguage;
  final bool active;
  final List<String> roles;
  final List<String> permissions;

  const AdminUser({
    required this.id,
    required this.email,
    required this.fullName,
    required this.preferredLanguage,
    required this.active,
    required this.roles,
    required this.permissions,
  });

  bool get isStaff =>
      active &&
      roles.any((r) => const {'SUPER_ADMIN', 'REVIEWER', 'EDITOR'}.contains(r));

  bool get isSuperAdmin => active && roles.contains('SUPER_ADMIN');
  bool get canReview =>
      isSuperAdmin ||
      (active &&
          (roles.contains('REVIEWER') || permissions.contains('MEZMUR_REVIEW')));
  bool get canPublish =>
      isSuperAdmin || (active && permissions.contains('MEZMUR_PUBLISH'));
  bool get canEdit =>
      isSuperAdmin ||
      (active &&
          (roles.contains('EDITOR') ||
              roles.contains('REVIEWER') ||
              permissions.contains('MEZMUR_CREATE') ||
              permissions.contains('MEZMUR_EDIT')));
  bool get canManageTaxonomy =>
      isSuperAdmin || (active && permissions.contains('TAXONOMY_MANAGE'));
  bool get canManageUsers =>
      isSuperAdmin || (active && permissions.contains('USER_MANAGE'));
  bool get canViewAudit =>
      isSuperAdmin || (active && permissions.contains('AUDIT_READ'));

  String get primaryRole {
    if (roles.contains('SUPER_ADMIN')) return 'SUPER_ADMIN';
    if (roles.contains('REVIEWER')) return 'REVIEWER';
    if (roles.contains('EDITOR')) return 'EDITOR';
    return roles.isNotEmpty ? roles.first : 'USER';
  }

  factory AdminUser.fromJson(Map<String, dynamic> json) {
    return AdminUser(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['fullName'] as String,
      preferredLanguage: (json['preferredLanguage'] as String?) ?? 'am',
      active: (json['active'] as bool?) ?? true,
      roles: (json['roles'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      permissions: (json['permissions'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'fullName': fullName,
        'preferredLanguage': preferredLanguage,
        'active': active,
        'roles': roles,
        'permissions': permissions,
      };
}

abstract class SecureCredentialStore {
  Future<void> write(String key, String value);
  Future<String?> read(String key);
  Future<void> deleteAll();
}

class FlutterSecureCredentialStore implements SecureCredentialStore {
  final FlutterSecureStorage _storage;

  FlutterSecureCredentialStore([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> deleteAll() => _storage.deleteAll();
}

class AdminTokenStorage {
  static const _accessKey = 'fs_mobile_admin_access';
  static const _refreshKey = 'fs_mobile_admin_refresh';
  static const _userKey = 'fs_mobile_admin_user';

  final SecureCredentialStore store;

  AdminTokenStorage(this.store);

  Future<void> saveSession({
    required String accessToken,
    required String refreshToken,
    required AdminUser user,
  }) async {
    await store.write(_accessKey, accessToken);
    await store.write(_refreshKey, refreshToken);
    await store.write(_userKey, jsonEncode(user.toJson()));
  }

  Future<String?> getAccessToken() => store.read(_accessKey);
  Future<String?> getRefreshToken() => store.read(_refreshKey);

  Future<AdminUser?> getUser() async {
    final raw = await store.read(_userKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      return AdminUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearSession() => store.deleteAll();
}
