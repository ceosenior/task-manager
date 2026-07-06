import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_scheme.dart';
import '../../../../core/widgets/app_search_icon.dart';
import '../screen/search_screen.dart';

class HomeSearchIconButton extends StatelessWidget {
  const HomeSearchIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Hero(
      tag: SearchScreen.heroTag,
      child: Material(
        color: Colors.transparent,
        child: IconButton(
          tooltip: 'Qidiruv',
          onPressed: () {
            Navigator.of(context).push(SearchPageRoute());
          },
          icon: AppSearchIcon(
            size: 20,
            color: colors.textPrimary,
          ),
        ),
      ),
    );
  }
}
