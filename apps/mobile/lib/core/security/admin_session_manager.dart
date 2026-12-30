import 'dart:convert';

import '../../../features/admin/data/admin_api_client.dart';
import 'admin_auth_service.dart';

/// Coordinates persistent administrator sessions backed by secure token storage,
/// JWT expiration checks, and server-side refresh-token rotation.
class AdminSessionManager {
  final AdminTokenStorage tokenStorage;
  final AdminApiClient apiClient;

  const AdminSessionManager({
    required this.tokenStorage,
    required this.apiClient,
  });

  /// Returns `true` if the JWT access token has a valid `exp` claim that is
  /// still valid beyond [clockSkew].
  static bool isAccessTokenValid(
    String? token, {
    Duration clockSkew = const Duration(seconds: 30),
    DateTime? now,
  }) {
    if (token == null || token.isEmpty) return false;
    final parts = token.split('.');
    if (parts.length != 3) return false;
    try {
      final normalized = base64Url.normalize(parts[1]);
      final payload = jsonDecode(utf8.decode(base64Url.decode(normalized)));
      if (payload is! Map<String, dynamic>) return false;
      final exp = payload['exp'];
      if (exp is! num) return false;
      final expiresAt = DateTime.fromMillisecondsSinceEpoch(exp.toInt() * 1000, isUtc: true);
      final current = (now ?? DateTime.now().toUtc()).add(clockSkew);
      return expiresAt.isAfter(current);
    } catch (_) {
      return false;
    }
  }

  /// Restores an existing administrator session without requiring re-login.
  ///
  /// - If no refresh token is stored, returns `null` (normal public user).
  /// - If the access token is still valid, validates with `/auth/me` (falling
  ///   back to cached staff metadata if the device is temporarily offline).
  /// - If the access token is expired, rotates the refresh token via `/auth/refresh`.
  /// - Only clears stored credentials on explicit server rejection (401/403).
  Future<AdminUser?> restoreSession() async {
    final accessToken = await tokenStorage.getAccessToken();
    final refreshToken = await tokenStorage.getRefreshToken();
    final cachedUser = await tokenStorage.getUser();

    if ((refreshToken == null || refreshToken.isEmpty) &&
        (accessToken == null || accessToken.isEmpty)) {
      return null;
    }

    if (isAccessTokenValid(accessToken)) {
      try {
        final verified = await apiClient.fetchCurrentUser();
        return verified;
      } on AdminApiException catch (e) {
        if (e.statusCode == 401 || e.statusCode == 403) {
          await tokenStorage.clearSession();
          return null;
        }
        return cachedUser != null && cachedUser.isStaff ? cachedUser : null;
      } catch (_) {
        // Device is offline: preserve valid local admin session without clearing tokens.
        return cachedUser != null && cachedUser.isStaff ? cachedUser : null;
      }
    }

    if (refreshToken != null && refreshToken.isNotEmpty) {
      try {
        final refreshedUser = await apiClient.refreshSession();
        if (refreshedUser != null && refreshedUser.isStaff) {
          return refreshedUser;
        }
        await tokenStorage.clearSession();
        return null;
      } on AdminApiException catch (e) {
        if (e.statusCode == 401 || e.statusCode == 403) {
          await tokenStorage.clearSession();
        }
        return null;
      } catch (_) {
        // Network unavailable while access token is expired: keep refresh token
        // intact in secure storage so the next online launch can refresh it.
        return null;
      }
    }

    await tokenStorage.clearSession();
    return null;
  }

  Future<void> clearSession() => apiClient.logout();
}
