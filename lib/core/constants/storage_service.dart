import 'package:get_storage/get_storage.dart';
class StorageService {
  static final _box = GetStorage();
  static const _tokenKey = 'token';
  static const _refreshKey = 'refresh';
  static const _drivingLicenseKey = 'driving_license';
  static const _isLocationEnabled = 'base_url';

  /// Save tokens
  static Future<void> saveTokens(String accessToken, String refreshToken) async {
    await _box.write(_tokenKey, accessToken);
    await _box.write(_refreshKey, refreshToken);
  }

  /// Save driving license status
  static Future<void> saveDrivingLicenseStatus(bool hasDrivingLicense) async {
    await _box.write(_drivingLicenseKey, hasDrivingLicense);
  }

  static Future<void> saveLocationStatus(bool isLocationEnabled) async {
    await _box.write(_isLocationEnabled, isLocationEnabled);
  }

  static bool get isLocationEnabled => _box.read(_isLocationEnabled) ?? false;

  static Future<void> clearLocationStatus() async {
    await _box.remove(_isLocationEnabled);
  }

  /// Get access token
  static String? get accessToken => _box.read(_tokenKey);

  /// Get refresh token
  static String? get refreshToken => _box.read(_refreshKey);

  /// Get driving license status
  static bool get hasDrivingLicense => _box.read(_drivingLicenseKey) ?? false;

  /// Check if user has valid tokens
  static bool get hasToken =>
      accessToken != null && accessToken!.isNotEmpty;

  /// Clear all tokens
  static Future<void> clearTokens() async {
    await _box.remove(_tokenKey);
    await _box.remove(_refreshKey);
  }

  /// Clear driving license status
  static Future<void> clearDrivingLicenseStatus() async {
    await _box.remove(_drivingLicenseKey);
  }

  /// Clear all stored data
  static Future<void> clearAllData() async {
    await _box.remove(_tokenKey);
    await _box.remove(_refreshKey);
    await _box.remove(_drivingLicenseKey);
    await _box.remove(_isLocationEnabled);
  }

  /// Save user login data (tokens + driving license status)
  static Future<void> saveLoginData({
    required String accessToken,
    required String refreshToken,
    required bool drivingLicense,
  }) async {
    await saveTokens(accessToken, refreshToken);
    await saveDrivingLicenseStatus(drivingLicense);
  }

  /// 🚪 Log out user (clear all stored session data)
  static Future<void> logout() async {
    await clearAllData();
  }
}