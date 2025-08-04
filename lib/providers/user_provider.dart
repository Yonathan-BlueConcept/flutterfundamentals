import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<User> _users = [];
  bool _isLoading = true;
  String? _error;

  // for data reading purpose
  // we are accessing the private variable through public variable
  List<User> get users => _users;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadUsers() async {
    try {
      _isLoading = true;
      notifyListeners();

      _users = await _apiService.fetchUsers();
      _error = null;
    }
    // it doen't run if the try block code succeed
    catch (e) {
      _error = e.toString();
    }
    /// it runs at any condition. if the try block code runs or catch block code runs
    finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
