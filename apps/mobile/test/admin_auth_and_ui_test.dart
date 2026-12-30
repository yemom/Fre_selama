import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:fre_selama/core/security/admin_auth_service.dart';
import 'package:fre_selama/core/security/admin_session_manager.dart';
import 'package:fre_selama/core/theme/app_theme.dart';
import 'package:fre_selama/features/about/about_screen.dart';
import 'package:fre_selama/features/admin/data/admin_api_client.dart';
import 'package:fre_selama/features/admin/presentation/providers/admin_auth_provider.dart';
import 'package:fre_selama/features/admin/presentation/screens/admin_login_screen.dart';
import 'package:fre_selama/shared/widgets/fre_selama_drawer.dart';

class _InMemoryCredentialStore implements SecureCredentialStore {
  final Map<String, String> _data = {};

  @override
  Future<void> write(String key, String value) async => _data[key] = value;

  @override
  Future<String?> read(String key) async => _data[key];

  @override
  Future<void> deleteAll() async => _data.clear();
}

void main() {
  test('AdminApiClient enforces staff roles, rotates refresh tokens, and clears on logout',
      () async {
    final store = _InMemoryCredentialStore();
    final storage = AdminTokenStorage(store);
    int refreshCalls = 0;

    final client = MockClient((req) async {
      if (req.url.path.endsWith('/auth/login')) {
        final body = jsonDecode(req.body) as Map<String, dynamic>;
        if (body['email'] == 'user@freselama.org') {
          return http.Response(
            jsonEncode({
              'accessToken': 'u-access',
              'refreshToken': 'u-refresh',
              'user': {
                'id': 'u1',
                'email': 'user@freselama.org',
                'fullName': 'Ordinary User',
                'preferredLanguage': 'am',
                'active': true,
                'roles': ['USER'],
                'permissions': [],
              },
            }),
            200,
          );
        }
        return http.Response(
          jsonEncode({
            'accessToken': 'a-access-1',
            'refreshToken': 'a-refresh-1',
            'user': {
              'id': 'a1',
              'email': 'admin@freselama.org',
              'fullName': 'Super Admin',
              'preferredLanguage': 'am',
              'active': true,
              'roles': ['SUPER_ADMIN'],
              'permissions': ['MEZMUR_PUBLISH', 'USER_MANAGE'],
            },
          }),
          200,
        );
      }
      if (req.url.path.endsWith('/admin/dashboard')) {
        if (req.headers['Authorization'] == 'Bearer a-access-1') {
          return http.Response('Unauthorized', 401);
        }
        return http.Response(
          jsonEncode({
            'totalMezmurs': 10,
            'publishedMezmurs': 8,
            'draftMezmurs': 1,
            'pendingReviewMezmurs': 1,
            'categoriesCount': 6,
            'artistsCount': 3,
            'languagesCount': 5,
            'latestSyncCursor': 12,
          }),
          200,
        );
      }
      if (req.url.path.endsWith('/auth/refresh')) {
        refreshCalls += 1;
        return http.Response(
          jsonEncode({
            'accessToken': 'a-access-2',
            'refreshToken': 'a-refresh-2',
            'user': {
              'id': 'a1',
              'email': 'admin@freselama.org',
              'fullName': 'Super Admin',
              'preferredLanguage': 'am',
              'active': true,
              'roles': ['SUPER_ADMIN'],
              'permissions': ['MEZMUR_PUBLISH', 'USER_MANAGE'],
            },
          }),
          200,
        );
      }
      if (req.url.path.endsWith('/auth/logout')) {
        return http.Response('', 204);
      }
      return http.Response('Not Found', 404);
    });

    final api = AdminApiClient(
      baseUrl: 'http://localhost:8080/api/v1',
      httpClient: client,
      tokenStorage: storage,
    );

    // 1. Ordinary USER is rejected
    await expectLater(
      api.login('user@freselama.org', 'pass1234'),
      throwsA(isA<AdminApiException>()),
    );
    expect(await storage.getAccessToken(), isNull);

    // 2. SUPER_ADMIN logs in and stores tokens in secure storage
    final admin = await api.login('admin@freselama.org', 'pass1234');
    expect(admin.isSuperAdmin, isTrue);
    expect(await storage.getAccessToken(), 'a-access-1');

    // 3. 401 triggers refresh-token rotation
    final stats = await api.getDashboardStats();
    expect(refreshCalls, 1);
    expect(stats.publishedMezmurs, 8);
    expect(await storage.getAccessToken(), 'a-access-2');

    // 4. Logout clears secure storage
    await api.logout();
    expect(await storage.getAccessToken(), isNull);
    expect(await storage.getRefreshToken(), isNull);
  });

  testWidgets('Navigation Drawer renders sections and Administration navigates to login',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          adminTokenStorageProvider
              .overrideWithValue(AdminTokenStorage(_InMemoryCredentialStore())),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(
            body: FreSelamaDrawer(
              currentTabIndex: 0,
              onSelectTab: (_) {},
            ),
          ),
        ),
      ),
    );

    expect(find.text('ፍሬ ሰላማ ሰ/ት ቤት'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('About'), 200);
    expect(find.text('About'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Administration'), 200);
    expect(find.text('Administration'), findsOneWidget);
    await tester.tap(find.text('Administration'));
    await tester.pumpAndSettle();

    expect(find.byType(AdminLoginScreen), findsOneWidget);
    expect(find.text('Administrator Access'), findsOneWidget);
  });

  testWidgets('About screen displays Sunday school info and Esrom Basazinaw developer profile',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AboutScreen(),
      ),
    );

    expect(find.text('ፍሬ ሰላማ ሰ/ት ቤት'), findsOneWidget);
    await tester.fling(find.byType(ListView), const Offset(0, -500), 1000);
    await tester.pumpAndSettle();
    expect(find.text('Esrom Basazinaw', skipOffstage: false), findsOneWidget);
    expect(find.text('Portfolio', skipOffstage: false), findsOneWidget);
  });

  String makeJwt({required int expEpochSeconds}) {
    final header = base64Url.encode(utf8.encode('{"alg":"HS256","typ":"JWT"}'));
    final payload = base64Url.encode(utf8.encode('{"sub":"u1","exp":$expEpochSeconds}'));
    return '$header.$payload.sig';
  }

  test('AdminSessionManager restores valid JWT session and refreshes expired access token',
      () async {
    final storage = AdminTokenStorage(_InMemoryCredentialStore());
    final futureExp = DateTime.now().toUtc().add(const Duration(minutes: 10)).millisecondsSinceEpoch ~/ 1000;
    final pastExp = DateTime.now().toUtc().subtract(const Duration(minutes: 5)).millisecondsSinceEpoch ~/ 1000;

    final user = AdminUser(
      id: 'u1',
      email: '12yemom@gmail.com',
      fullName: 'Esrom Basazinaw',
      preferredLanguage: 'am',
      active: true,
      roles: const ['SUPER_ADMIN'],
      permissions: const ['MEZMUR_PUBLISH', 'USER_MANAGE'],
    );

    await storage.saveSession(
      accessToken: makeJwt(expEpochSeconds: futureExp),
      refreshToken: 'refresh-1',
      user: user,
    );

    final mockClient = MockClient((req) async {
      if (req.url.path.endsWith('/auth/me')) {
        return http.Response(jsonEncode(user.toJson()), 200);
      }
      if (req.url.path.endsWith('/auth/refresh')) {
        return http.Response(
          jsonEncode({
            'accessToken': makeJwt(expEpochSeconds: futureExp),
            'refreshToken': 'refresh-2',
            'user': user.toJson(),
          }),
          200,
        );
      }
      return http.Response('{}', 404);
    });

    final api = AdminApiClient(
      baseUrl: 'http://localhost:8080/api/v1',
      httpClient: mockClient,
      tokenStorage: storage,
    );
    final manager = AdminSessionManager(tokenStorage: storage, apiClient: api);

    // 1. Valid access token restores via /auth/me
    final restored = await manager.restoreSession();
    expect(restored?.email, '12yemom@gmail.com');

    // 2. Expired access token triggers /auth/refresh and rotates refresh token
    await storage.saveSession(
      accessToken: makeJwt(expEpochSeconds: pastExp),
      refreshToken: 'refresh-1',
      user: user,
    );
    final refreshed = await manager.restoreSession();
    expect(refreshed?.email, '12yemom@gmail.com');
    expect(await storage.getRefreshToken(), 'refresh-2');
  });

  test('AdminSessionManager clears session when refresh fails with 401', () async {
    final storage = AdminTokenStorage(_InMemoryCredentialStore());
    final pastExp = DateTime.now().toUtc().subtract(const Duration(minutes: 5)).millisecondsSinceEpoch ~/ 1000;
    final user = AdminUser(
      id: 'u1',
      email: '12yemom@gmail.com',
      fullName: 'Esrom Basazinaw',
      preferredLanguage: 'am',
      active: true,
      roles: const ['SUPER_ADMIN'],
      permissions: const ['MEZMUR_PUBLISH'],
    );
    await storage.saveSession(
      accessToken: makeJwt(expEpochSeconds: pastExp),
      refreshToken: 'revoked-refresh',
      user: user,
    );

    final api = AdminApiClient(
      baseUrl: 'http://localhost:8080/api/v1',
      httpClient: MockClient((_) async => http.Response('{"message":"Invalid refresh token"}', 401)),
      tokenStorage: storage,
    );
    final manager = AdminSessionManager(tokenStorage: storage, apiClient: api);

    final restored = await manager.restoreSession();
    expect(restored, isNull);
    expect(await storage.getAccessToken(), isNull);
    expect(await storage.getRefreshToken(), isNull);
  });
}
