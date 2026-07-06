import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import '../../config/router/app_router.dart';
import '../theme/app_color_scheme.dart';
import 'no_internet_container_widget.dart';

class ConnectivityListener extends StatefulWidget {
  const ConnectivityListener({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  State<ConnectivityListener> createState() => _ConnectivityListenerState();
}

class _ConnectivityListenerState extends State<ConnectivityListener> {
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  bool _isBottomSheetOpen = false;

  @override
  void initState() {
    super.initState();
    _subscription = Connectivity().onConnectivityChanged.listen(
      _onConnectivityChanged,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final status = await Connectivity().checkConnectivity();
      _onConnectivityChanged(status);
    });
  }

  void _onConnectivityChanged(List<ConnectivityResult> status) {
    final navigatorContext = AppRouter.instance.rootNavigatorKey.currentContext;
    if (navigatorContext == null || !navigatorContext.mounted) return;

    final isOffline = status.contains(ConnectivityResult.none);

    if (isOffline) {
      _showNoInternetSheet(navigatorContext);
    } else {
      _hideNoInternetSheet(navigatorContext);
    }
  }

  void _showNoInternetSheet(BuildContext context) {
    if (_isBottomSheetOpen) return;
    _isBottomSheetOpen = true;

    final colors = context.appColors;

    showModalBottomSheet<void>(
      context: context,
      isDismissible: false,
      enableDrag: false,
      useSafeArea: true,
      barrierColor: colors.textPrimary.withValues(alpha: 0.7),
      builder: (context) => const NoInternetContainerWidget(),
    ).whenComplete(() => _isBottomSheetOpen = false);
  }

  void _hideNoInternetSheet(BuildContext context) {
    if (!_isBottomSheetOpen) return;
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    }
    _isBottomSheetOpen = false;
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
