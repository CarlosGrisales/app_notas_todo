import 'package:app_notas_todo/model/user.dart';
import 'package:app_notas_todo/ui/providers/user_provider.dart';
import 'package:app_notas_todo/ui/widgets/todo_card.dart';
import 'package:app_notas_todo/util/customs.dart';
import 'package:app_notas_todo/util/data.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  /// Crea una instancia de [HomePage].
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

/// Estado asociado a la clase [HomePage].
///
/// Se encarga de obtener los datos del usuario, controlar el estado de carga,
/// y renderizar la UI una vez que los datos están disponibles.
class _HomePageState extends State<HomePage> {
  /// Ancho de la pantalla (se puede usar para diseño responsivo).
  double screenWidth = 0.0;

  /// Altura de la pantalla (se puede usar para diseño responsivo).
  double screenHeigth = 0.0;

  /// Indica si los datos del usuario ya han sido cargados.
  bool isDataLoaded = false;

  /// Obtiene los datos del usuario de forma simulada.
  ///
  /// Una vez que los datos están disponibles, actualiza el estado global
  /// del usuario en el [UserProvider] y marca los datos como cargados.
  void getData() async {
    await Future.delayed(
      const Duration(seconds: 1),
    ); // Simula la carga de datos
    Map<String, dynamic> data = await Data.getUserData();

    if (!mounted) return;

    context.read<UserProvider>().updateUserField(
      Data.todoListFromJson(data['todosJson'] ?? ''),
      'todoList',
    );

    isDataLoaded = true;
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    /// Obtiene el usuario actual desde el proveedor.
    User currentUser = context.watch<UserProvider>().user;

    return Scaffold(
      backgroundColor: CustomColors.dark,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: CustomColors.primary200,
        child: const Icon(Icons.add_rounded, color: CustomColors.text100),
        onPressed: () {
          context.go('/nueva-tarea');
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Column(
                children: <Widget>[
                  const SizedBox(height: 30),

                  /// Mensaje de bienvenida.
                  Text(
                    CustomDateTime.wellcomeMessage,
                    style: CustomTitleStyles.large.copyWith(
                      fontWeight: FontWeight.w300,
                      fontSize: 60,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Texto introductorio e imagen de marca.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Te damos la bienvenida al gestor de tareas',
                        style: CustomTextStyles.disclaimer,
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  /// Muestra contenido principal si los datos están cargados.
                  if (isDataLoaded) ...[
                    /// Fecha actual y progreso de tareas.
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              CustomDateTime.weekday,
                              style: CustomTextStyles.medium,
                            ),
                            Text(
                              CustomDateTime.dayMonthYear,
                              style: CustomTextStyles.disclaimer,
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${((context.watch<UserProvider>().completedTodos * 100) / context.watch<UserProvider>().totalTodos).roundToDouble()}% Tareas',
                              style: CustomTextStyles.medium,
                            ),
                            Text(
                              'Completadas',
                              style: CustomTextStyles.disclaimer,
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    /// Texto con número de tareas completadas.
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '''${context.watch<UserProvider>().completedTodos.toInt()} de ${context.watch<UserProvider>().totalTodos.toInt()}''',
                          style: CustomTextStyles.medium,
                        ),
                        Text(
                          " tareas completadas",
                          style: CustomTextStyles.medium,
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    /// Barra de progreso con porcentaje de tareas completadas.
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        color: CustomColors.primary100,
                        minHeight: 15,
                        value:
                            context.watch<UserProvider>().completedTodos /
                            context.watch<UserProvider>().totalTodos,
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// Lista de tarjetas de tareas del usuario.
                    ...List.generate(
                      currentUser.todoList.length,
                      (index) => Padding(
                        padding: const EdgeInsets.all(10),
                        child: TodoCard(
                          key: Key('todoCard-$index'),
                          onTap: () {
                            context.read<UserProvider>().updateUserField(
                              index,
                              'indexEditing',
                            );
                            context.go('/editar-tarea');
                          },
                          index: index,
                          title: currentUser.todoList[index].title,
                          description: currentUser.todoList[index].description,
                          bgColor: currentUser.todoList[index].bgColor,
                        ),
                      ),
                    ),
                  ] else
                    /// Indicador de carga mientras se obtienen los datos.
                    const CircularProgressIndicator.adaptive(
                      backgroundColor: CustomColors.primary200,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
