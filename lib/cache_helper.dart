import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsManager {
  static late SharedPreferences _prefs;

  // =========================================
  // 1. دالة التهيئة (لازم تشتغل أول ما التطبيق يفتح)
  // =========================================
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // =========================================
  // 2. دوال الحفظ (Write / Set)
  // =========================================

  // حفظ نص
  static Future<bool> saveString(String key, String value) async {
    return await _prefs.setString(key, value);
  }

  // حفظ رقم صحيح
  static Future<bool> saveInt(String key, int value) async {
    return await _prefs.setInt(key, value);
  }

  // حفظ رقم عشري
  static Future<bool> saveDouble(String key, double value) async {
    return await _prefs.setDouble(key, value);
  }

  // حفظ صح أو غلط (True/False)
  static Future<bool> saveBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }

  // حفظ لستة من النصوص (زي قائمة كلمات بحث سابقة مثلاً)
  static Future<bool> saveStringList(String key, List<String> value) async {
    return await _prefs.setStringList(key, value);
  }

  // =========================================
  // 3. دوال القراءة (Read / Get)
  // =========================================

  // قراءة نص
  static String? getString(String key) {
    return _prefs.getString(key);
  }

  // قراءة رقم صحيح
  static int? getInt(String key) {
    return _prefs.getInt(key);
  }

  // قراءة رقم عشري
  static double? getDouble(String key) {
    return _prefs.getDouble(key);
  }

  // قراءة صح أو غلط
  static bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  // قراءة لستة نصوص
  static List<String>? getStringList(String key) {
    return _prefs.getStringList(key);
  }

  // =========================================
  // 4. دوال التحكم والمسح (Delete & Manage)
  // =========================================

  // مسح قيمة معينة باستخدام المفتاح بتاعها
  static Future<bool> removeData(String key) async {
    return await _prefs.remove(key);
  }

  // مسح الذاكرة كلهاااا (تستخدمها لما اليوزر يعمل تسجيل خروج مثلاً)
  static Future<bool> clearAllData() async {
    return await _prefs.clear();
  }

  // التأكد هل في بيانات متسجلة بالمفتاح ده ولا لأ (بترجع True لو موجود)
  static bool containsKey(String key) {
    return _prefs.containsKey(key);
  }
}
