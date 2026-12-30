import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GuestMode extends Notifier<bool> {
  GuestMode(this._initial);

  static const prefsKey = 'guest_mode';
  final bool _initial;

  @override
  bool build() => _initial;

  Future<void> enable() async {
    state = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefsKey, true);
  }

  Future<void> disable() async {
    state = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(prefsKey);
  }
}

final guestModeProvider =
    NotifierProvider<GuestMode, bool>(() => GuestMode(false));