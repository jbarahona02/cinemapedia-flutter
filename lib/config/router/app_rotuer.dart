

import 'package:cinemapedia/presentation/screens/screens.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: "/home/0",
  routes: [

    GoRoute(
      path: "/home/:page",
      name: HomeScreen.name,
      builder: (context, state) {
        final pageIndex = state.pathParameters["page"] ?? '0';

        return HomeScreen(pageIndex: int.parse(pageIndex));
      },
      routes: [
        GoRoute(
          path: "movie/:id",
          name: MovieScreen.name,
          builder: (context, state) {
            final movieId = state.pathParameters['id'] ?? 'no-id'; 
            return MovieScreen(movieId: movieId);
          },
        ),
      ]
    ),

    GoRoute(
      path: '/',
      redirect: (_, __) => '/home/0',
    )





    // Rutas padre/hioj
    // GoRoute(
    //   path: "/",
    //   name: HomeScreen.name,
    //   builder: (context, state) => HomeScreen(childView: HomeView(),),
    //   routes: [
    //     GoRoute(
    //       path: "movie/:id",
    //       name: MovieScreen.name,
    //       builder: (context, state) {
    //         final movieId = state.pathParameters['id'] ?? 'no-id'; 
    //         return MovieScreen(movieId: movieId);
    //       },
    //     ),
    //   ]
    // ),

    
  ]
);