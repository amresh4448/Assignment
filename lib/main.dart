import 'package:assignment/app/core/network/dio_client.dart';
import 'package:assignment/app/features/users/cubit/user_cubit.dart';
import 'package:assignment/app/features/users/repository/user_repository.dart';
import 'package:assignment/app/injection/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app/routes/app_routes.dart';

void main() {
  setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UserCubit(UserRepository(sl<DioClient>())),
      child: MaterialApp.router(
        title: 'Users App',
        debugShowCheckedModeBanner: false,
        routerConfig: AppRoutes.router,
      ),
    );
  }
}
