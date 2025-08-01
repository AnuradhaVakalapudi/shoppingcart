import 'package:shared_preferences/shared_preferences.dart';

class SharedService {
  static SharedPreferences? _preferences;

  static Future init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  static void setCart(List<String> cartList) {
    _preferences?.setStringList('cart', cartList);
  }

  static List<String> getCart() {
    return _preferences?.getStringList('cart') ?? [];
  }
}
