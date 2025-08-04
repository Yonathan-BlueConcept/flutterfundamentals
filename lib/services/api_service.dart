import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  Future<List<User>> fetchUsers() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );

    if (response.statusCode == 200) {
      final List usersData = json.decode(response.body);
      return usersData.map((userData) => User.fromJson(userData)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
