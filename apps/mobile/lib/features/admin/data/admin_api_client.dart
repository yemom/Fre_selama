import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../core/security/admin_auth_service.dart';

class AdminApiException implements Exception {
  final int statusCode;
  final String message;

  AdminApiException(this.statusCode, this.message);

  @override
  String toString() => message;
}

class DashboardStatsDto {
  final int totalMezmurs;
  final int publishedMezmurs;
  final int draftMezmurs;
  final int pendingReviewMezmurs;
  final int categoriesCount;
  final int artistsCount;
  final int languagesCount;
  final int latestSyncCursor;

  const DashboardStatsDto({
    required this.totalMezmurs,
    required this.publishedMezmurs,
    required this.draftMezmurs,
    required this.pendingReviewMezmurs,
    required this.categoriesCount,
    required this.artistsCount,
    required this.languagesCount,
    required this.latestSyncCursor,
  });

  factory DashboardStatsDto.fromJson(Map<String, dynamic> json) {
    return DashboardStatsDto(
      totalMezmurs: (json['totalMezmurs'] as num?)?.toInt() ?? 0,
      publishedMezmurs: (json['publishedMezmurs'] as num?)?.toInt() ?? 0,
      draftMezmurs: (json['draftMezmurs'] as num?)?.toInt() ?? 0,
      pendingReviewMezmurs: (json['pendingReviewMezmurs'] as num?)?.toInt() ?? 0,
      categoriesCount: (json['categoriesCount'] as num?)?.toInt() ?? 0,
      artistsCount: (json['artistsCount'] as num?)?.toInt() ?? 0,
      languagesCount: (json['languagesCount'] as num?)?.toInt() ?? 0,
      latestSyncCursor: (json['latestSyncCursor'] as num?)?.toInt() ?? 0,
    );
  }
}

class AdminApiClient {
  final String baseUrl;
  final http.Client httpClient;
  final AdminTokenStorage tokenStorage;
  final void Function()? onSessionExpired;

  AdminApiClient({
    required this.baseUrl,
    required this.httpClient,
    required this.tokenStorage,
    this.onSessionExpired,
  });

  Future<AdminUser> login(String email, String password) async {
    final res = await httpClient.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email.trim(), 'password': password}),
    );

    final body = _decodeMap(res.bodyBytes);
    if (res.statusCode != 200) {
      throw AdminApiException(
        res.statusCode,
        (body['message'] as String?) ?? 'Invalid email or password',
      );
    }

    final user = AdminUser.fromJson(body['user'] as Map<String, dynamic>);
    if (!user.isStaff) {
      await tokenStorage.clearSession();
      throw AdminApiException(
        403,
        'Access denied. Only active SUPER_ADMIN, REVIEWER, or EDITOR accounts can access Administration.',
      );
    }

    await tokenStorage.saveSession(
      accessToken: body['accessToken'] as String,
      refreshToken: body['refreshToken'] as String,
      user: user,
    );
    return user;
  }

  Future<AdminUser> fetchCurrentUser() async {
    final data = await _authorizedJson('GET', '/auth/me');
    final user = AdminUser.fromJson(data as Map<String, dynamic>);
    if (!user.isStaff) {
      await tokenStorage.clearSession();
      onSessionExpired?.call();
      throw AdminApiException(403, 'Administrative permissions revoked');
    }
    return user;
  }

  Future<AdminUser?> refreshSession() async {
    final refreshed = await _tryRefresh();
    if (!refreshed) return null;
    return tokenStorage.getUser();
  }

  Future<void> logout() async {
    final refresh = await tokenStorage.getRefreshToken();
    await tokenStorage.clearSession();
    if (refresh != null && refresh.isNotEmpty) {
      try {
        await httpClient.post(
          Uri.parse('$baseUrl/auth/logout'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'refreshToken': refresh}),
        );
      } catch (_) {
        // Local credentials are already cleared
      }
    }
  }

  Future<DashboardStatsDto> getDashboardStats() async {
    final data = await _authorizedJson('GET', '/admin/dashboard');
    return DashboardStatsDto.fromJson(data as Map<String, dynamic>);
  }

  // Categories
  Future<List<Map<String, dynamic>>> listCategories() async {
    final data = await _authorizedJson('GET', '/admin/categories');
    return (data as List<dynamic>).cast<Map<String, dynamic>>();
  }

  Future<Map<String, dynamic>> createCategory(
      Map<String, dynamic> payload) async {
    final data =
        await _authorizedJson('POST', '/admin/categories', body: payload);
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateCategory(
      String id, Map<String, dynamic> payload) async {
    final data =
        await _authorizedJson('PUT', '/admin/categories/$id', body: payload);
    return data as Map<String, dynamic>;
  }

  Future<void> deleteCategory(String id) async {
    await _authorizedVoid('DELETE', '/admin/categories/$id');
  }

  // Languages, Artists, Albums
  Future<List<Map<String, dynamic>>> listLanguages() async {
    final data = await _authorizedJson('GET', '/admin/languages');
    return (data as List<dynamic>).cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> listArtists() async {
    final data = await _authorizedJson('GET', '/admin/artists');
    return (data as List<dynamic>).cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> listAlbums() async {
    final data = await _authorizedJson('GET', '/admin/albums');
    return (data as List<dynamic>).cast<Map<String, dynamic>>();
  }

  // Mezmurs & Editorial Workflow
  Future<Map<String, dynamic>> listMezmurs({
    String? status,
    int page = 0,
    int size = 25,
  }) async {
    final query = StringBuffer('?page=$page&size=$size');
    if (status != null && status.isNotEmpty) {
      query.write('&status=$status');
    }
    final data = await _authorizedJson('GET', '/admin/mezmurs$query');
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getMezmur(String id) async {
    final data = await _authorizedJson('GET', '/admin/mezmurs/$id');
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> createMezmur(
      Map<String, dynamic> payload) async {
    final data = await _authorizedJson('POST', '/admin/mezmurs', body: payload);
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateMezmur(
      String id, Map<String, dynamic> payload) async {
    final data =
        await _authorizedJson('PUT', '/admin/mezmurs/$id', body: payload);
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> submitForReview(String id) async {
    final data =
        await _authorizedJson('POST', '/admin/mezmurs/$id/submit-review');
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> startReview(String id) async {
    final data =
        await _authorizedJson('POST', '/admin/mezmurs/$id/start-review');
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> approveMezmur(String id) async {
    final data = await _authorizedJson('POST', '/admin/mezmurs/$id/approve');
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> rejectMezmur(String id, String reason) async {
    final data = await _authorizedJson('POST', '/admin/mezmurs/$id/reject',
        body: {'reason': reason});
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> requestChangesMezmur(
      String id, String reason) async {
    final data = await _authorizedJson(
        'POST', '/admin/mezmurs/$id/request-changes',
        body: {'reason': reason});
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> publishMezmur(String id,
      {String? changeSummary}) async {
    final data = await _authorizedJson('POST', '/admin/mezmurs/$id/publish',
        body: {'changeSummary': changeSummary});
    return data as Map<String, dynamic>;
  }

  Future<List<Map<String, dynamic>>> listRevisions(String id) async {
    final data = await _authorizedJson('GET', '/admin/mezmurs/$id/revisions');
    return (data as List<dynamic>).cast<Map<String, dynamic>>();
  }

  Future<Map<String, dynamic>> listContributions({int page = 0}) async {
    final data = await _authorizedJson(
        'GET', '/admin/contributions?page=$page&size=25');
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> reviewContribution(
      String id, String status, String reviewNotes) async {
    final data = await _authorizedJson(
        'POST', '/admin/contributions/$id/review',
        body: {'status': status, 'reviewNotes': reviewNotes});
    return data as Map<String, dynamic>;
  }

  Future<List<Map<String, dynamic>>> listUsers({
    String? q,
    String? role,
    String? status,
  }) async {
    final params = <String>[];
    if (q != null && q.trim().isNotEmpty) {
      params.add('q=${Uri.encodeQueryComponent(q.trim())}');
    }
    if (role != null && role.isNotEmpty && role != 'ALL') {
      params.add('role=$role');
    }
    if (status != null && status.isNotEmpty && status != 'ALL') {
      params.add('status=$status');
    }
    final qs = params.isEmpty ? '' : '?${params.join('&')}';
    final data = await _authorizedJson('GET', '/admin/users$qs');
    return (data as List<dynamic>).cast<Map<String, dynamic>>();
  }

  Future<Map<String, dynamic>> getUser(String id) async {
    final data = await _authorizedJson('GET', '/admin/users/$id');
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> createAdminUser(
      Map<String, dynamic> payload) async {
    final data = await _authorizedJson('POST', '/admin/users', body: payload);
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateAdminUser(
      String id, Map<String, dynamic> payload) async {
    final data =
        await _authorizedJson('PUT', '/admin/users/$id', body: payload);
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> updateUserStatus(
      String id, String status) async {
    final data = await _authorizedJson(
        'PATCH', '/admin/users/$id/status',
        body: {'status': status});
    return data as Map<String, dynamic>;
  }

  Future<void> resetUserPassword(String id, String temporaryPassword) async {
    await _authorizedVoid('POST', '/admin/users/$id/reset-password',
        body: {'temporaryPassword': temporaryPassword});
  }

  Future<Map<String, dynamic>> getUserAuditLogs(String id,
      {int page = 0}) async {
    final data = await _authorizedJson(
        'GET', '/admin/users/$id/audit-logs?page=$page&size=30');
    return data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> listAuditLogs({int page = 0}) async {
    final data =
        await _authorizedJson('GET', '/admin/audit-logs?page=$page&size=30');
    return data as Map<String, dynamic>;
  }

  Future<dynamic> _authorizedJson(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final res = await _sendAuthorized(method, path, body: body);
    if (res.bodyBytes.isEmpty) return null;
    return jsonDecode(utf8.decode(res.bodyBytes));
  }

  Future<void> _authorizedVoid(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    await _sendAuthorized(method, path, body: body);
  }

  Future<http.Response> _sendAuthorized(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    var access = await tokenStorage.getAccessToken();
    if (access == null || access.isEmpty) {
      throw AdminApiException(401, 'Not authenticated');
    }

    var res = await _execute(method, path, access, body: body);
    if (res.statusCode == 401) {
      final refreshed = await _tryRefresh();
      if (!refreshed) {
        await tokenStorage.clearSession();
        onSessionExpired?.call();
        throw AdminApiException(401, 'Session expired. Please sign in again.');
      }
      access = (await tokenStorage.getAccessToken())!;
      res = await _execute(method, path, access, body: body);
    }

    if (res.statusCode < 200 || res.statusCode >= 300) {
      final errBody = _decodeMap(res.bodyBytes);
      throw AdminApiException(
        res.statusCode,
        (errBody['message'] as String?) ??
            'Request failed (${res.statusCode})',
      );
    }
    return res;
  }

  Future<http.Response> _execute(
    String method,
    String path,
    String accessToken, {
    Map<String, dynamic>? body,
  }) {
    final uri = Uri.parse('$baseUrl$path');
    final headers = <String, String>{
      'Authorization': 'Bearer $accessToken',
      'Content-Type': 'application/json',
    };
    final encoded = body != null ? jsonEncode(body) : null;

    return switch (method) {
      'GET' => httpClient.get(uri, headers: headers),
      'POST' => httpClient.post(uri, headers: headers, body: encoded),
      'PUT' => httpClient.put(uri, headers: headers, body: encoded),
      'PATCH' => httpClient.patch(uri, headers: headers, body: encoded),
      'DELETE' => httpClient.delete(uri, headers: headers),
      _ => throw UnsupportedError('Unsupported HTTP method $method'),
    };
  }

  Future<bool> _tryRefresh() async {
    final refresh = await tokenStorage.getRefreshToken();
    if (refresh == null || refresh.isEmpty) return false;
    try {
      final res = await httpClient.post(
        Uri.parse('$baseUrl/auth/refresh'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'refreshToken': refresh}),
      );
      if (res.statusCode != 200) return false;
      final body = _decodeMap(res.bodyBytes);
      final user = AdminUser.fromJson(body['user'] as Map<String, dynamic>);
      if (!user.isStaff) return false;
      await tokenStorage.saveSession(
        accessToken: body['accessToken'] as String,
        refreshToken: body['refreshToken'] as String,
        user: user,
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Map<String, dynamic> _decodeMap(List<int> bytes) {
    if (bytes.isEmpty) return {};
    try {
      final decoded = jsonDecode(utf8.decode(bytes));
      return decoded is Map<String, dynamic> ? decoded : {};
    } catch (_) {
      return {};
    }
  }
}
