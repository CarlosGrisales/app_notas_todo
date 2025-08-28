import 'package:app_notas_todo/ui/providers/user_provider.dart';
import 'package:app_notas_todo/util/customs.dart';
import 'package:app_notas_todo/util/data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TodoCard extends StatelessWidget {
  /// Crea una tarjeta de tarea personalizada.
  ///
  /// - [bgColor]: color de fondo de la tarjeta.
  /// - [index]: índice de la tarea dentro de la lista del usuario.
  /// - [onTap]: función a ejecutar cuando se pulsa la tarjeta.
  /// - [title]: título de la tarea.
  /// - [description]: descripción detallada de la tarea.
  const TodoCard({
    super.key,
    required this.bgColor,
    required this.index,
    required this.onTap,
    this.title = '',
    this.description = '',
  });

  /// Color de fondo de la tarjeta.
  final Color bgColor;

  /// Título de la tarea.
  final String title;

  /// Descripción de la tarea.
  final String description;

  /// Índice de la tarea en la lista del usuario.
  final int index;

  /// Función ejecutada cuando se pulsa la tarjeta completa.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    /// Obtiene el proveedor de usuario y la tarea correspondiente.
    final userProvider = context.watch<UserProvider>();
    final todoList = userProvider.user.todoList;
    final todoItem = todoList[index];
    final isCompleted = todoItem.isCompleted;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 450, minHeight: 70),
      child: InkWell(
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const SizedBox(height: 15),
              Row(
                children: [
                  const SizedBox(width: 25),

                  /// Muestra el título de la tarea, si está definido.
                  if (title.isNotEmpty)
                    Expanded(
                      child: Text(
                        title,
                        overflow: TextOverflow.clip,
                        style: CustomTitleStyles.small.copyWith(
                          color:
                              isCompleted
                                  ? CustomColors.primary200
                                  : Colors.black,
                          decoration:
                              isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    )
                  else
                    const Spacer(),

                  /// Botón para marcar como completado o reiniciar.
                  IconButton(
                    onPressed: () {
                      final updatedList = [...todoList];
                      updatedList[index].isCompleted = !isCompleted;

                      context.read<UserProvider>().updateUserField(
                        updatedList,
                        'todoList',
                      );
                      Data.updateUserField(
                        Data.jsonFromTodoList(updatedList),
                        'todosJson',
                      );
                    },
                    icon: Icon(
                      isCompleted
                          ? Icons.restart_alt
                          : Icons.check_circle_outline,
                      color:
                          isCompleted ? CustomColors.primary200 : Colors.black,
                    ),
                  ),

                  /// Botón para eliminar la tarea de la lista.
                  IconButton(
                    onPressed: () {
                      final updatedList = [...todoList]..removeAt(index);
                      context.read<UserProvider>().updateUserField(
                        updatedList,
                        'todoList',
                      );
                      Data.updateUserField(
                        Data.jsonFromTodoList(updatedList),
                        'todosJson',
                      );
                    },
                    icon: const Icon(Icons.delete_outline, color: Colors.black),
                  ),

                  const SizedBox(width: 25),
                ],
              ),

              /// Descripción de la tarea.
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 10,
                ),
                child: Align(
                  alignment: const Alignment(-1, 0),
                  child: Text(
                    description,
                    textAlign: TextAlign.justify,
                    style: CustomTextStyles.small.copyWith(
                      color:
                          isCompleted ? CustomColors.primary200 : Colors.black,
                      decoration:
                          isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
