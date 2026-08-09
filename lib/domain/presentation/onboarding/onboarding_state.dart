import 'package:flutter/material.dart';

class OnboardingState extends ChangeNotifier {
  OnboardingState({this.onFinish});

  static const int totalPages = 3;

  final VoidCallback? onFinish;

  final PageController controller = PageController();

  int _page = 0;
  int get page => _page;

  bool get isLastPage => _page == totalPages - 1;

  void onPageChanged(int index) {
    _page = index;
    notifyListeners();
  }

  void next() {
    if (isLastPage) {
      onFinish?.call();
      return;
    }
    controller.nextPage(
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  void skip() {
    if (isLastPage) {
      onFinish?.call();
      return;
    }
    controller.animateToPage(
      totalPages - 1,
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}