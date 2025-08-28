import 'package:app_notas_todo/ui/views/home_page.dart';
import 'package:app_notas_todo/ui/views/new_task.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

/// Crea una [CustomTransitionPage] con una animación de transición por defecto (fade).
///
/// Esta función se utiliza para definir cómo se mostrarán las páginas
/// al navegar con GoRouter.
///
/// - [context]: El contexto de la construcción.
/// - [state]: El estado actual del router, que incluye la clave de la página.
/// - [child]: El widget de contenido a mostrar en la página.
///
/// Retorna una [CustomTransitionPage] con una transición de desvanecimiento (fade).
CustomTransitionPage buildPageWithDefaultTransition<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionsBuilder:
        (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
  );
}

/// Configuración principal de rutas usando [GoRouter].
///
/// Define las rutas disponibles en la aplicación y la página inicial.
/// Cada ruta usa una transición de fade personalizada mediante
/// la función [buildPageWithDefaultTransition].
final GoRouter router = GoRouter(
  /// Ruta inicial de la aplicación.
  initialLocation: '/inicio',

  /// Lista de rutas disponibles en la app.
  routes: <RouteBase>[
    /// Ruta a la página de inicio (HomePage).
    GoRoute(
      path: '/inicio',
      pageBuilder:
          (BuildContext context, GoRouterState state) =>
              buildPageWithDefaultTransition(
                context: context,
                state: state,
                child: const HomePage(),
              ),
    ),

    /// Ruta para crear una nueva tarea (NewTask).
    GoRoute(
      path: '/nueva-tarea',
      pageBuilder:
          (BuildContext context, GoRouterState state) =>
              buildPageWithDefaultTransition(
                context: context,
                state: state,
                child: const NewTask(),
              ),
    ),

    /// Ruta para editar una tarea existente (usa la misma vista que crear).
    GoRoute(
      path: '/editar-tarea',
      pageBuilder:
          (BuildContext context, GoRouterState state) =>
              buildPageWithDefaultTransition(
                context: context,
                state: state,
                child: const NewTask(),
              ),
    ),
  ],
);
