import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _user;

  UserModel? get user => _user;

  void setUser(UserModel user) {
    _user = user;
    notifyListeners();
  }

  bool get isStudent => _user?.role == "student";
  bool get isTeacher => _user?.role == "teacher";

  void logout() {
    _user = null;
    notifyListeners();
  }
}
