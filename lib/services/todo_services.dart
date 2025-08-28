import 'dart:convert';

import 'package:app_notas_todo/model/todo.dart';
import 'package:http/http.dart' as http;

class TodoService {
  // Cambia localhost por la IP real o URL accesible desde el dispositivo/emulador
  static const baseUrl = 'http://localhost:8090/notas';

  Future<List<Todo>> fetchTodos() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List jsonList = json.decode(response.body);
      return jsonList.map((e) => Todo.fromJson(e)).toList();
    } else {
      throw Exception('Error al obtener notas');
    }
  }

  Future<Todo> createTodo(Todo todo) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(todo.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = json.decode(response.body);
      return Todo.fromJson(data);
    } else {
      throw Exception('Error al crear tarea');
    }
  }

  Future<Todo> updateTodo(int id, Todo todo) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(todo.toJson()),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Todo.fromJson(data);
    } else {
      throw Exception('Error al actualizar nota');
    }
  }
}
