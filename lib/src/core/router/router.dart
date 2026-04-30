import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wabiz/src/features/category/view/category/category_page.dart';
import 'package:wabiz/src/features/home/views/home/home_page.dart';
import 'package:wabiz/src/features/home/views/wabiz_app_shell.dart';
import 'package:wabiz/src/features/login/views/sign_in_page.dart';
import 'package:wabiz/src/features/login/views/sign_up_page.dart';
import 'package:wabiz/src/features/my/views/my_page.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: "/home",
  routes: [
    GoRoute(path: '/signin', builder: (context, state) => const SignInPage()),
    GoRoute(
      path: '/signup',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const SignUpPage(),
    ),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return WabizAppShell(
          currentIndex: switch (state.uri.path) {
            var p when p.startsWith('/my') => 3,
            _ => 0,
          },
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: "/home",
          parentNavigatorKey: _shellNavigatorKey,
          builder: (context, state) => const HomePage(),
          routes: [
            GoRoute(
              path: "category/:id",
              builder: (context, state) {
                final id = state.pathParameters['id'];
                return CategoryPage(categoryId: id ?? '0');
              },
            ),
          ],
        ),
        GoRoute(
          path: '/my',
          parentNavigatorKey: _shellNavigatorKey,
          builder: (context, state) => const MyPage(),
        ),
      ],
    ),
  ],
);
