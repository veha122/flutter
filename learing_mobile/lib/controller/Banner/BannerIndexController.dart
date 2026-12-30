import 'package:flutter_riverpod/flutter_riverpod.dart';

class BannerIndexController extends Notifier<int> {
  @override
  int build() => 0;

  void changeIndex(int index) {
    state = index;
  }
}
