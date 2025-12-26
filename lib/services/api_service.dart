import 'dart:convert';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import '../models/user.dart';

class ApiService {
  static const String usersUrl =
      "https://jsonplaceholder.typicode.com/users";

  static Future<List<User>> fetchUsers() async {
    try {
      final response = await http
          .get(Uri.parse(usersUrl))
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        return data.map((e) => User.fromJson(e)).toList();
      } else if (response.statusCode == 500) {
        throw Exception("Erreur serveur – Réessayez plus tard");
      } else {
        throw Exception("Erreur : ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Erreur réseau – Vérifiez votre connexion");
    }
  }
  final response = await http.put(
  Uri.parse("https://jsonplaceholder.typicode.com/posts/1"),
  headers: {"Content-Type": "application/json"},
  body: jsonEncode({"title": "Nouveau nom"}),
);

if (response.statusCode == 200) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text("Succès : ${response.body}")),
  );
}

}
