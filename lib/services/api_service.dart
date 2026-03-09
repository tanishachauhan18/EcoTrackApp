import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/habit.dart';

class ApiService {
  Future<List<Habit>> fetchHabits() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      List jsonData = json.decode(response.body);
      return jsonData.map((item) => Habit.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load eco habits');
    }
  }
}