import 'package:flutter/foundation.dart';

/// Holds the current user's session data.
/// Notifies listeners when state changes so the UI rebuilds automatically.
class UserProvider extends ChangeNotifier {
  String _name = 'Alex Johnson';
  String _email = 'alex@arena.app';
  String _phone = '+1 555 000 1234';
  String _location = 'New York, USA';
  String _favoriteSport = 'Football';
  int _notificationCount = 3;

  // ── Getters ───────────────────────────────────────────────────────────────
  String get name => _name;
  String get email => _email;
  String get phone => _phone;
  String get location => _location;
  String get favoriteSport => _favoriteSport;
  int get notificationCount => _notificationCount;

  /// Returns up to two uppercase initials derived from [_name].
  String get avatarInitials {
    final parts = _name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    final safe = _name.trim();
    return safe.substring(0, safe.length.clamp(1, 2)).toUpperCase();
  }

  // ── Mutations ─────────────────────────────────────────────────────────────
  void updateProfile({
    String? name,
    String? email,
    String? phone,
    String? location,
    String? favoriteSport,
  }) {
    if (name != null) _name = name;
    if (email != null) _email = email;
    if (phone != null) _phone = phone;
    if (location != null) _location = location;
    if (favoriteSport != null) _favoriteSport = favoriteSport;
    notifyListeners();
  }

  void markNotificationsRead() {
    _notificationCount = 0;
    notifyListeners();
  }
}
