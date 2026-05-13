import 'package:assignment/app/core/network/dio_client.dart';
import 'package:assignment/app/features/users/cubit/user_cubit.dart';
import 'package:assignment/app/features/users/repository/user_repository.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void setup() {
  sl.registerLazySingleton<DioClient>(() => DioClient());
  sl.registerLazySingleton<UserRepository>(() => UserRepository(sl<DioClient>()));
  sl.registerFactory<UserCubit>(() => UserCubit(sl<UserRepository>()));
}
