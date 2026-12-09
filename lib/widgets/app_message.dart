import 'package:flutter/material.dart';

/// Shows a short floating message. Pass [aboveTabBar] when called from a tab.
void showAppMessage(BuildContext context, String message, {bool aboveTabBar = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.fromLTRB(16, 0, 16, aboveTabBar ? 96 : 16),
        duration: const Duration(milliseconds: 1600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
}
