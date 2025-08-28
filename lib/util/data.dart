import 'dart:developer';

import 'package:app_notas_todo/model/todo.dart';
import 'package:flutter/material.dart' show Color;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class Data {
  /// Recupera los datos del usuario almacenados en `SharedPreferences`.
  ///
  /// Retorna un `Map<String, dynamic>` con los campos:
  /// - `'name'`: nombre del usuario (o `'Anónimo'` si no existe).
  /// - `'surname'`: apellido del usuario.
  /// - `'completedTodos'`: número de tareas completadas.
  /// - `'todosJson'`: string JSON con la lista de tareas.
  static Future<Map<String, dynamic>> getUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.get('userName') ?? 'Anónimo',
      'surname': prefs.get('usersurname') ?? '',
      'completedTodos': prefs.get('completedTodos') ?? 0.0001,
      'todosJson': prefs.get('todosJson') ?? '',
    };
  }

  /// Convierte un string en formato JSON a una lista de objetos [Todo].
  ///
  /// Si el `jsonString` está vacío, retorna una lista vacía.
  ///
  /// Cada tarea incluye:
  /// - `title`: título
  /// - `description`: descripción
  /// - `bgColor`: color de fondo (valor entero convertido a [Color])
  /// - `isCompleted`: si la tarea está completada
  static List<Todo> todoListFromJson(String jsonString) {
    if (jsonString.isEmpty) return [];
    final List data = jsonDecode(jsonString);
    List<Todo> todoList = [];

    for (var element in data) {
      Color color = const Color(0xFFfff3b0);
      if (element['bgColor'] != null) {
        // Manejar si viene como String o int
        final dynamic rawColor = element['bgColor'];
        final int colorValue = rawColor is int ? rawColor : int.parse(rawColor);
        color = Color(colorValue);
      }
      todoList.add(
        Todo(
          id: element['id'] ?? -1,
          title: element['title'] ?? '',
          description: element['description'] ?? '',
          bgColor: color,
          isCompleted: element['isCompleted'] ?? false,
        ),
      );
    }
    return todoList;
  }

  /// Convierte una lista de objetos [Todo] a un string en formato JSON.
  ///
  /// Cada tarea se serializa incluyendo los campos:
  /// - `title`
  /// - `description`
  /// - `bgColor` (como valor entero)
  /// - `isCompleted`
  static String jsonFromTodoList(List<Todo> todoList) {
    List<Map<String, dynamic>> jsonList = [];

    for (Todo element in todoList) {
      jsonList.add({
        'title': element.title,
        'description': element.description,
        'bgColor': element.bgColor.value,
        'isCompleted': element.isCompleted,
      });
    }

    return jsonEncode(jsonList);
  }

  /// Actualiza un campo del usuario en `SharedPreferences`.
  ///
  /// Actualmente solo reconoce y actualiza el campo `'todosJson'`.
  /// Si se intenta actualizar un campo no reconocido, imprime un mensaje de error en la consola.
  ///
  /// - [value]: el nuevo valor a guardar.
  /// - [field]: el nombre del campo a actualizar.
  static void updateUserField(dynamic value, String field) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    switch (field) {
      case 'todosJson':
        prefs.setString('todosJson', value);
        break;
      default:
        log('ERROR: No se reconoce el campo [$field]');
    }
  }
}
