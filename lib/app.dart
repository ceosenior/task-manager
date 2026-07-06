import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'src/config/router/app_router.dart';
import 'src/core/widgets/connectivity_listener.dart';
import 'src/core/theme/app_theme.dart';
import 'src/features/auth/data/datasources/user_data_source_impl.dart';
import 'src/features/auth/data/repositories/user_repository_impl.dart';
import 'src/features/auth/presentation/login/cubit/login_cubit.dart';
import 'src/features/auth/presentation/cubit/user_profile_cubit.dart';
import 'src/features/auth/presentation/signup/cubit/signup_cubit.dart';
import 'src/features/home/data/datasources/tasks_data_source_impl.dart';
import 'src/features/home/data/repositories/tasks_repository_impl.dart';
import 'src/features/home/presentation/cubit/home_cubit.dart';

class TaskManager extends StatelessWidget {
  const TaskManager({super.key});

  static final _userRepository = UserRepositoryImpl(
    dataSource: UserDataSourceImpl(),
  );
  static final _tasksRepository = TasksRepositoryImpl(
    dataSource: TasksDataSourceImpl(),
  );

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginCubit>(
          create: (_) => LoginCubit(userRepository: _userRepository),
        ),
        BlocProvider<SignupCubit>(
          create: (_) => SignupCubit(userRepository: _userRepository),
        ),
        BlocProvider<UserProfileCubit>(
          create: (_) => UserProfileCubit(userRepository: _userRepository),
        ),
        BlocProvider<HomeCubit>(
          create: (_) => HomeCubit(repository: _tasksRepository),
        ),
      ],
      child: ConnectivityListener(
        child: MaterialApp.router(
          title: 'Vazifalar',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.instance.light,
          darkTheme: AppTheme.instance.dark,
          themeMode: ThemeMode.system,
          routerConfig: AppRouter.instance.router,
        ),
      ),
    );
  }
}
