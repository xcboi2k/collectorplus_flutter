import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../features/loader_provider.dart';

class CustomLoader extends ConsumerWidget {
  const CustomLoader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(loaderProvider);

    if (!isLoading) {
      return const SizedBox.shrink();
    }

    return Container(
      color: Colors.black54,
      child: const Center(
        child: CircularProgressIndicator(color: AppColors.colorOne),
      ),
    );
  }
}
