import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoaderNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void startLoading() => state = true;

  void stopLoading() => state = false;
}

final loaderProvider = NotifierProvider<LoaderNotifier, bool>(
  LoaderNotifier.new,
);
