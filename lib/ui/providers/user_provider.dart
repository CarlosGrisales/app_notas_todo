import 'dart:convert';
import 'dart:developer';

import 'package:app_notas_todo/model/todo.dart';
import 'package:app_notas_todo/model/user.dart';
import 'package:app_notas_todo/services/todo_services.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  /// Instancia interna del usuario actual.
  final User _user = User();

  /// Obtiene el usuario actual.
  User get user => _user;

  /// Indica si el usuario está editando una tarea.
  ///
  /// Devuelve `true` si `indexEditing` no es -1.
  bool get isEditing => _user.indexEditing != -1;

  Future<void> initializeUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final savedJson = prefs.getString('todosJson');

    // Cargar desde local primero
    if (savedJson != null) {
      final decoded = jsonDecode(savedJson) as List;
      final localTodos = decoded.map((e) => Todo.fromJson(e)).toList();
      updateUserField(localTodos, 'todoList');
    }

    // Luego intentar reemplazar desde backend
    try {
      final todosFromBackend = await TodoService().fetchTodos();
      updateUserField(
        todosFromBackend,
        'todoList',
      ); // <-- Aquí se actualiza el estado
      prefs.setString(
        'todosJson',
        jsonEncode(todosFromBackend.map((e) => e.toJson()).toList()),
      );
    } catch (e) {
      debugPrint('Error al obtener datos del backend: $e');
    }
  }

  /// Obtiene el total de tareas del usuario.
  ///
  /// Retorna `0.0001` si la lista está vacía para evitar división por cero.
  num get totalTodos {
    if (_user.todoList.isEmpty) {
      return 0.0001;
    } else {
      return _user.todoList.length;
    }
  }

  /// Obtiene la cantidad de tareas completadas del usuario.
  ///
  /// Retorna `0.0001` si la lista está vacía para evitar división por cero.
  num get completedTodos {
    if (_user.todoList.isEmpty) {
      return 0.0001;
    } else {
      return _user.todoList
          .where((Todo todo) => todo.isCompleted)
          .toList()
          .length;
    }
  }

  /// Actualiza un campo del usuario y notifica a los oyentes.
  ///
  /// [value] es el nuevo valor que se desea asignar.
  /// [field] es el nombre del campo que se desea actualizar.
  ///
  /// Campos soportados:
  /// - `'todoList'`: Lista completa de tareas.
  /// - `'indexEditing'`: Índice de la tarea actualmente en edición.
  ///
  /// Muestra un mensaje de error en la consola si el campo no es reconocido.
  void updateUserField(dynamic value, String field) {
    switch (field) {
      case 'todoList':
        _user.todoList = value;
        break;
      case 'indexEditing':
        _user.indexEditing = value;
        break;
      default:
        log('ERROR: No se reconoce el campo [$field]');
    }
    notifyListeners();
  }

  final TodoService _todoService = TodoService();

  Future<void> syncWithBackend() async {
    try {
      _user.todoList = await _todoService.fetchTodos();
      // También puedes guardar en SharedPreferences aquí
      notifyListeners();
    } catch (_) {
      log('Error cargando desde backend, usando cache');
      // Cargar desde SharedPreferences aquí si lo tienes implementado
    }
  }
}
