import 'package:app_notas_todo/model/todo.dart';

class User {
  /// Lista de tareas del usuario.
  List<Todo> todoList;

  /// Índice de la tarea actualmente en edición.
  ///
  /// Valor por defecto: `-1` (ninguna tarea en edición).
  int indexEditing;

  /// Constructor del usuario.
  ///
  /// [todoList] es la lista inicial de tareas.
  /// [indexEditing] es el índice de la tarea que se está editando.
  User({this.todoList = const [], this.indexEditing = -1});
}
