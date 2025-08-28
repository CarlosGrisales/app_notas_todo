import 'dart:developer';

import 'package:app_notas_todo/model/todo.dart';
import 'package:app_notas_todo/model/user.dart';
import 'package:app_notas_todo/services/todo_services.dart';
import 'package:app_notas_todo/ui/providers/user_provider.dart';
import 'package:app_notas_todo/ui/widgets/custom_input_decoration.dart';
import 'package:app_notas_todo/util/customs.dart';
import 'package:app_notas_todo/util/data.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class NewTask extends StatefulWidget {
  const NewTask({super.key});

  @override
  State<NewTask> createState() => _NewTaskState();
}

class _NewTaskState extends State<NewTask> {
  final todoService = TodoService();

  Widget circleClickableColor(Color color) {
    return SizedBox(
      width: 20,
      height: 20,
      child: InkWell(
        onTap: () {
          setState(() {
            bgColor = color;
          });
        },
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(),
          ),
        ),
      ),
    );
  }

  Color bgColor = CustomColors.primary300;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  late User currentUser;

  @override
  void initState() {
    currentUser = context.read<UserProvider>().user;
    if (context.read<UserProvider>().isEditing) {
      titleController.text =
          currentUser.todoList[currentUser.indexEditing].title;
      descriptionController.text =
          currentUser.todoList[currentUser.indexEditing].description;
      bgColor = currentUser.todoList[currentUser.indexEditing].bgColor;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      context.read<UserProvider>().updateUserField(
                        -1,
                        'indexEditing',
                      );
                      context.go('/inicio');
                    },
                    icon: const Icon(
                      Icons.arrow_back_outlined,
                      size: 35,
                      color: CustomColors.primary200,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    context.watch<UserProvider>().isEditing
                        ? 'Editar tarea'
                        : 'Nueva tarea',
                    style: CustomTitleStyles.large,
                  ),
                  const Spacer(flex: 2),
                ],
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: CustomTextInput(
                    controller: titleController,
                    hintText: 'Título de la tarea',
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: CustomTextInput(
                    controller: descriptionController,
                    maxLines: 5,
                    hintText:
                        'Contenido de la tarea... Descripción detallada de lo que hay que hacer',
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  children: [
                    const Spacer(),
                    Text('Color', style: CustomTextStyles.medium),
                    const SizedBox(width: 10),
                    circleClickableColor(CustomColors.primary100),
                    const SizedBox(width: 10),
                    circleClickableColor(CustomColors.accentDeep100),
                    const SizedBox(width: 10),
                    circleClickableColor(CustomColors.accent100),
                    const SizedBox(width: 10),
                    circleClickableColor(CustomColors.primary300),
                    const Spacer(),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              InkWell(
                onTap: () async {
                  if (titleController.text.isEmpty &&
                      descriptionController.text.isEmpty)
                    return;

                  final todoService = TodoService();
                  final newTodo = Todo(
                    title: titleController.text,
                    description: descriptionController.text,
                    bgColor: bgColor,
                  );

                  final userProvider = context.read<UserProvider>();
                  final currentUser = userProvider.user;

                  try {
                    if (userProvider.isEditing) {
                      final index = currentUser.indexEditing;
                      final existingTodo = currentUser.todoList[index];

                      // Usamos el ID del todo actual para actualizar
                      final updatedTodo = Todo(
                        id: existingTodo.id,
                        title: titleController.text,
                        description: descriptionController.text,
                        bgColor: bgColor,
                        isCompleted: existingTodo.isCompleted,
                      );

                      await todoService.updateTodo(updatedTodo.id, updatedTodo);
                      currentUser.todoList[index] = updatedTodo;

                      userProvider.updateUserField(-1, 'indexEditing');
                    } else {
                      final createdTodo = await todoService.createTodo(newTodo);
                      userProvider.updateUserField([
                        ...currentUser.todoList,
                        createdTodo,
                      ], 'todoList');
                    }

                    // Opcional: guardar en SharedPreferences si necesitas persistencia offline
                    Data.updateUserField(
                      Data.jsonFromTodoList([...currentUser.todoList]),
                      'todosJson',
                    );

                    context.go('/inicio');
                  } catch (e) {
                    log('Error al guardar tarea: $e');
                  }
                },
                child: SizedBox(
                  height: 40,
                  width: context.read<UserProvider>().isEditing ? 180 : 140,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: CustomColors.primary200,
                      boxShadow: const [
                        BoxShadow(
                          color: CustomColors.dark,
                          spreadRadius: 0.2,
                          blurRadius: 0.2,
                          offset: Offset(0, 1.5),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          context.watch<UserProvider>().isEditing
                              ? 'Guardar cambios'
                              : 'Guardar tarea',
                          textAlign: TextAlign.center,
                          style: CustomTextStyles.medium.copyWith(
                            color: CustomColors.text100,
                          ),
                        ),
                      ),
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
