import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const _userIdKey = 'user_id';
  static const _managerIdKey = 'manager_id';
  static const _managerNameKey = 'manager_name';
  static const _roleIdKey = 'role_id';
  static const _accessTokenKey = 'access_token';

  late final SharedPreferences _prefs;

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  Future<void> saveLogin(
    int id,
    String name,
    String empId, {
    int? managerId,
    String? managerName,
    int? roleId,
    String? accessToken,
  }) async {
    await _prefs.setBool('isLogin', true);
    await _prefs.setInt(_userIdKey, id);
    await _prefs.setString("name", name);
    await _prefs.setString("employee_id", empId);
    if (managerId != null) {
      await _prefs.setInt(_managerIdKey, managerId);
    } else {
      await _prefs.remove(_managerIdKey);
    }
    if (managerName != null && managerName.trim().isNotEmpty) {
      await _prefs.setString(_managerNameKey, managerName.trim());
    } else {
      await _prefs.remove(_managerNameKey);
    }
    if (roleId != null) {
      await _prefs.setInt(_roleIdKey, roleId);
    } else {
      await _prefs.remove(_roleIdKey);
    }
    final token = accessToken?.trim();
    if (token != null && token.isNotEmpty) {
      await _prefs.setString(_accessTokenKey, token);
    } else {
      await _prefs.remove(_accessTokenKey);
    }
  }

  Future<void> saveManagerId(int? managerId) async {
    if (managerId != null) {
      await _prefs.setInt(_managerIdKey, managerId);
    } else {
      await _prefs.remove(_managerIdKey);
    }
  }

  Future<void> saveManagerName(String? managerName) async {
    if (managerName != null && managerName.trim().isNotEmpty) {
      await _prefs.setString(_managerNameKey, managerName.trim());
    } else {
      await _prefs.remove(_managerNameKey);
    }
  }

  // Read
  int? get userId => _prefs.getInt(_userIdKey);
  String? get userName => _prefs.getString("name");
  String? get userEmpId => _prefs.getString("employee_id");
  int? get managerId => _prefs.getInt(_managerIdKey);
  String? get managerName => _prefs.getString(_managerNameKey);
  int? get roleId => _prefs.getInt(_roleIdKey);
  String? get accessToken => _prefs.getString(_accessTokenKey);

  bool get isLoggedIn => _prefs.getBool('isLogin') ?? false;

  // Clear
  Future<void> clearLogin() async {
    await _prefs.clear();
  }
}
