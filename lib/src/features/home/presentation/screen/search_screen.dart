import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_app/src/core/constants/appAssets/icons/app_icons.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../../../core/widgets/app_search_icon.dart';
import '../../../../core/widgets/app_svg_icon.dart';
import '../../domain/entities/task_entity.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/edit_task_sheet.dart';
import '../widgets/task_search_result_card_widget.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  static const heroTag = 'search-bar-hero';

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: context.read<HomeCubit>().state.searchQuery,
    );
    _focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _openEditTask(TaskEntity task) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => EditTaskSheet(task: task),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: AppSvgIcon(
            assetPath: context.arrowLeftIcon,
            size: 24,
            color: colors.textPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Hero(
          tag: SearchScreen.heroTag,
          child: Material(
            color: Colors.transparent,
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              onChanged: context.read<HomeCubit>().updateSearchQuery,
              style: GoogleFonts.inter(fontSize: 16, color: colors.textPrimary),
              decoration: InputDecoration(
                hintText: 'Vazifalarni qidirish...',
                border: InputBorder.none,
                isDense: true,
                hintStyle: GoogleFonts.inter(color: colors.textHint),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 8, right: 6),
                  child: AppSearchIcon(
                    size: 18,
                    color: colors.textHint,
                  ),
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 32,
                  minHeight: 32,
                ),
              ),
            ),
          ),
        ),
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final results = state.filteredTasks;

          if (_controller.text.trim().isEmpty) {
            return Center(
              child: Text(
                'Qidirish uchun yozing',
                style: GoogleFonts.inter(color: colors.textSecondary),
              ),
            );
          }

          if (results.isEmpty) {
            return Center(
              child: Text(
                'Vazifalar topilmadi',
                style: GoogleFonts.inter(color: colors.textSecondary),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: results.length,
            itemBuilder: (context, index) {
              final task = results[index];
              return TaskSearchResultCardWidget(
                task: task,
                onTap: () => _openEditTask(task),
              );
            },
          );
        },
      ),
    );
  }
}

class SearchPageRoute extends PageRouteBuilder<void> {
  SearchPageRoute()
      : super(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const SearchScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final offsetAnimation = Tween<Offset>(
              begin: const Offset(1, 0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            );

            return SlideTransition(position: offsetAnimation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 350),
        );
}
