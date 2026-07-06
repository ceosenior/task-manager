import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../../../core/widgets/app_error_state_widget.dart';
import '../../../auth/presentation/cubit/user_profile_cubit.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/tasks_board_widget.dart';
import '../widgets/home_search_icon_button.dart';
import '../widgets/home_user_greeting_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().init();
    context.read<UserProfileCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vazifalar'),
        actions: const [
          HomeSearchIconButton(),
        ],
      ),
      body: BlocConsumer<HomeCubit, HomeState>(
        listener: (context, state) {
          if (state.errorMessage != null && state.tasks.isNotEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.errorMessage!,
                  style: GoogleFonts.inter(),
                ),
                backgroundColor: context.appColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state.isLoading && state.tasks.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.errorMessage != null && state.tasks.isEmpty) {
            return AppErrorStateWidget(
              message: state.errorMessage,
              onRetry: () {
                context.read<HomeCubit>().refresh();
                context.read<UserProfileCubit>().refresh();
              },
            );
          }

          final boardHeight = MediaQuery.of(context).size.height - 200;

          return RefreshIndicator(
            onRefresh: () async {
              await context.read<HomeCubit>().refresh();
              if (!context.mounted) return;
              context.read<UserProfileCubit>().refresh();
            },
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                const SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HomeUserGreetingWidget(),
                      SizedBox(height: 8),
                    ],
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: boardHeight,
                    child: const TasksBoardWidget(),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
          );
        },
      ),
    );
  }
}
