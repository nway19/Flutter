import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';


Future<List<User>> getGitHubUsers() async {
  final response = await http.get(
    Uri.parse('https://api.github.com/users'),
  );

  if(response.statusCode != 200){
    throw Exception("Failed to load users");
  }

  final List data = jsonDecode(response.body);
  return data.map((e)=>User.fromJson(e)).toList();
}
