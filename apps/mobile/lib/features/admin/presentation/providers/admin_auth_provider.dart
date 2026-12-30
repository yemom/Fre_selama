import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../../core/providers/app_providers.dart';
import '../../../../core/security/admin_auth_service.dart';
import '../../../../core/security/admin_session_manager.dart';
import '../../data/admin_api_client.dart';

class AdminAuthState {
  final AdminUser? user;
  final bool loading;
  final String? error;

  const AdminAuthState({
    this.user,
    this.loading = false,
    this.error,
  });

  bool get isAuthenticated => user != null && user!.isStaff;

  AdminAuthState copyWith({
    AdminUser? user,
    bool clearUser = false,
    bool? loading,
    String? error,
  }) {
    return AdminAuthState(
      user: clearUser ? null : (user ?? this.user),
      loading: loading ?? this.loading,
      error: error,
    );
  }
}

final Provider<AdminTokenStorage> adminTokenStorageProvider =
    Provider<AdminTokenStorage>((ref) {
  return AdminTokenStorage(FlutterSecureCredentialStore());
});

final Provider<AdminApiClient> adminApiClientProvider =
    Provider<AdminApiClient>((ref) {
  return AdminApiClient(
    baseUrl: defaultApiBaseUrl,
    httpClient: http.Client(),
    tokenStorage: ref.watch(adminTokenStorageProvider),
    onSessionExpired: () {
      ref.read(adminAuthProvider.notifier).expireSession();
    },
  );
});

final Provider<AdminSessionManager> adminSessionManagerProvider =
    Provider<AdminSessionManager>((ref) {
  return AdminSessionManager(
    tokenStorage: ref.watch(adminTokenStorageProvider),
    apiClient: ref.watch(adminApiClientProvider),
  );
});

class AdminAuthNotifier extends StateNotifier<AdminAuthState> {
  final AdminTokenStorage storage;
  final AdminApiClient api;
  final AdminSessionManager sessionManager;

  AdminAuthNotifier(this.storage, this.api, {AdminSessionManager? sessionManager})
      : sessionManager = sessionManager ??
            AdminSessionManager(tokenStorage: storage, apiClient: api),
        super(const AdminAuthState());

  Future<void> restoreSession() async {
    final user = await sessionManager.restoreSession();
    if (user == null || !user.isStaff) {
      state = const AdminAuthState();
      return;
    }
    state = AdminAuthState(user: user);
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final user = await api.login(email, password);
      state = AdminAuthState(user: user, loading: false);
      return true;
    } catch (e) {
      state = AdminAuthState(
        user: null,
        loading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  Future<void> logout() async {
    await api.logout();
    state = const AdminAuthState();
  }

  void expireSession() {
    state = const AdminAuthState(
      error: 'Administrator session expired. Please sign in again.',
    );
  }
}

final StateNotifierProvider<AdminAuthNotifier, AdminAuthState>
    adminAuthProvider =
    StateNotifierProvider<AdminAuthNotifier, AdminAuthState>((ref) {
  return AdminAuthNotifier(
    ref.watch(adminTokenStorageProvider),
    ref.watch(adminApiClientProvider),
  );
});
