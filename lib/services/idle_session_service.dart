// lib/services/idle_session_service.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../controllers/role_permission_controller.dart';
import '../routes/app_pages.dart';
import '../views/layout/main_layout.dart';

class IdleSessionService extends GetxService with WidgetsBindingObserver {
  static IdleSessionService get to => Get.find<IdleSessionService>();

  static const Duration idleTimeout = Duration(minutes: 15);
  static const Duration _persistThrottle = Duration(seconds: 5);

  static const String _tokenKey = 'auth_token';
  static const String _lastActivityKey = 'bmp_last_activity_ms';
  static const String _baseUrl =
      'https://backend-berlianmandiriperkasa.vercel.app/api/api';

  late SharedPreferences _prefs;
  Timer? _idleTimer;

  int _lastActivityMs = 0;
  int _lastPersistedMs = 0;
  bool _isLoggedIn = false;

  /// Ditampilkan sebagai banner rapi di LoginView jika user keluar karena idle 15 menit
  final idleExpiredNotice = false.obs;

  bool get hasValidSession => _isLoggedIn;

  Future<IdleSessionService> init() async {
    _prefs = await SharedPreferences.getInstance();
    WidgetsBinding.instance.addObserver(this);

    final token = _prefs.getString(_tokenKey);
    if (token == null || token.isEmpty) {
      _isLoggedIn = false;
      return this;
    }

    final savedLast = _prefs.getInt(_lastActivityKey);
    final now = DateTime.now().millisecondsSinceEpoch;

    // Cek idle SEBELUM halaman pertama dirender (anti-flash Dashboard)
    if (savedLast != null && (now - savedLast) >= idleTimeout.inMilliseconds) {
      await _prefs.remove(_tokenKey);
      await _prefs.remove(_lastActivityKey);
      _isLoggedIn = false;
      idleExpiredNotice.value = true;
      return this;
    }

    // Sesi masih aktif
    _isLoggedIn = true;
    _lastActivityMs = savedLast ?? now;
    if (savedLast == null) {
      _lastPersistedMs = now;
      await _prefs.setInt(_lastActivityKey, now);
    } else {
      _lastPersistedMs = savedLast;
    }

    _scheduleTimer();
    return this;
  }

  /// Panggil tepat setelah login berhasil (di AuthController.login)
  void startSession() {
    final now = DateTime.now().millisecondsSinceEpoch;
    _isLoggedIn = true;
    _lastActivityMs = now;
    _lastPersistedMs = now;
    idleExpiredNotice.value = false;
    _prefs.setInt(_lastActivityKey, now);
    _scheduleTimer();
  }

  /// Dipanggil otomatis oleh Listener global di BMPErpApp saat ada sentuhan user
  void recordUserActivity() {
    if (!_isLoggedIn) return;

    final now = DateTime.now().millisecondsSinceEpoch;
    // Jika timer sempat tertunda OS (Doze mode) melewati 15 menit, langsung logout
    if (_isExpiredAt(now)) {
      logout(isIdle: true);
      return;
    }

    _lastActivityMs = now;

    // Throttle penulisan SharedPreferences tiap 5 detik agar scroll tetap mulus
    if (now - _lastPersistedMs >= _persistThrottle.inMilliseconds) {
      _lastPersistedMs = now;
      _prefs.setInt(_lastActivityKey, now);
    }

    _scheduleTimer();
  }

  void dismissIdleNotice() {
    idleExpiredNotice.value = false;
  }

  bool _isExpiredAt(int nowMs) {
    if (_lastActivityMs <= 0) return false;
    return (nowMs - _lastActivityMs) >= idleTimeout.inMilliseconds;
  }

  void _scheduleTimer() {
    _idleTimer?.cancel();
    if (!_isLoggedIn) return;

    final now = DateTime.now().millisecondsSinceEpoch;
    final elapsed = now - _lastActivityMs;
    final remainingMs = idleTimeout.inMilliseconds - elapsed;

    if (remainingMs <= 0) {
      logout(isIdle: true);
      return;
    }

    _idleTimer = Timer(Duration(milliseconds: remainingMs), () {
      if (_isLoggedIn && _isExpiredAt(DateTime.now().millisecondsSinceEpoch)) {
        logout(isIdle: true);
      } else if (_isLoggedIn) {
        _scheduleTimer();
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_isLoggedIn) return;

    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      // Simpan timestamp terakhir agar akurat meski aplikasi dimatikan OS
      if (_lastActivityMs > 0) {
        _prefs.setInt(_lastActivityKey, _lastActivityMs);
      }
      _idleTimer?.cancel();
    } else if (state == AppLifecycleState.resumed) {
      final now = DateTime.now().millisecondsSinceEpoch;
      if (_isExpiredAt(now)) {
        logout(isIdle: true);
      } else {
        _scheduleTimer();
      }
    }
  }

  /// LOGOUT INSTAN (0ms) — langsung pindah ke Login tanpa menunggu server
  void logout({bool isIdle = false}) {
    _idleTimer?.cancel();
    _idleTimer = null;

    final tokenToRevoke = _prefs.getString(_tokenKey);
    _isLoggedIn = false;
    _lastActivityMs = 0;
    _lastPersistedMs = 0;
    idleExpiredNotice.value = isIdle;

    // 1. Bersihkan storage lokal (fire-and-forget, tidak menahan UI)
    _prefs.remove(_tokenKey);
    _prefs.remove(_lastActivityKey);

    // 2. Hapus controller sesi agar bersih saat user baru login
    if (Get.isRegistered<RolePermissionController>()) {
      Get.delete<RolePermissionController>(force: true);
    }
    if (Get.isRegistered<MainLayoutController>()) {
      Get.delete<MainLayoutController>(force: true);
    }

    // 3. Langsung arahkan ke Login SAAT ITU JUGA
    if (Get.currentRoute != Routes.LOGIN) {
      Get.offAllNamed(Routes.LOGIN);
    }

    // 4. Revoke token Sanctum di server di latar belakang
    if (tokenToRevoke != null && tokenToRevoke.isNotEmpty) {
      unawaited(
        http
            .post(
              Uri.parse('$_baseUrl/logout'),
              headers: {
                'Authorization': 'Bearer $tokenToRevoke',
                'Accept': 'application/json',
              },
            )
            .timeout(const Duration(seconds: 8))
            .catchError((_) => http.Response('', 500)),
      );
    }
  }

  @override
  void onClose() {
    _idleTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }
}