import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../app/routes/api_routes.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const CustomAppBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(76);

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

    return AppBar(
      title: Text(title),
      toolbarHeight: 76,
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              scheme.surfaceContainerHighest.withOpacity(isDark ? .35 : .7),
              scheme.surface.withOpacity(isDark ? .45 : .8),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: scheme.shadow.withOpacity(.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(color: Colors.transparent),
          ),
        ),
      ),

      // --- Avatar + Greeting ---
      // title: Consumer<ProfileNotifier>(
      //   builder: (context, notifier, child) {
      //     final state = notifier.state;
      //     if (state.isLoading) {
      //       return Shimmer.fromColors(
      //         baseColor: Colors.grey[300]!,
      //         highlightColor: Colors.grey[100]!,
      //         child: Row(
      //           children: [
      //             Container(
      //               width: 44,
      //               height: 44,
      //               decoration: const BoxDecoration(
      //                 color: Colors.white,
      //                 shape: BoxShape.circle,
      //               ),
      //             ),
      //             const SizedBox(width: 12),
      //             Column(
      //               crossAxisAlignment: CrossAxisAlignment.start,
      //               mainAxisSize: MainAxisSize.min,
      //               children: [
      //                 Container(width: 80, height: 10, color: Colors.white),
      //                 const SizedBox(height: 4),
      //                 Container(width: 120, height: 14, color: Colors.white),
      //               ],
      //             ),
      //           ],
      //         ),
      //       );
      //     } else if (state.isSuccess && state.user != null) {
      //       final user = state.user!;
      //       return Row(
      //         children: [
      //           Container(
      //             width: 44,
      //             height: 44,
      //             decoration: BoxDecoration(
      //               shape: BoxShape.circle,
      //               border: Border.all(
      //                 color: scheme.outlineVariant.withOpacity(.4),
      //                 width: 2,
      //               ),
      //               image: DecorationImage(
      //                 image: NetworkImage(
      //                   '${ApiRoutes.baseUrl}${user.avatarUrl}',
      //                 ),
      //                 fit: BoxFit.cover,
      //               ),
      //             ),
      //           ),
      //           const SizedBox(width: 12),
      //           Column(
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             mainAxisSize: MainAxisSize.min,
      //             children: [
      //               Text(
      //                 _greeting(),
      //                 style: Theme.of(context).textTheme.bodySmall?.copyWith(
      //                   color: scheme.onSurfaceVariant,
      //                   fontWeight: FontWeight.w500,
      //                 ),
      //               ),
      //               Text(
      //                 user.name,
      //                 style: Theme.of(context).textTheme.titleMedium?.copyWith(
      //                   color: scheme.onSurface,
      //                   fontWeight: FontWeight.w700,
      //                 ),
      //               ),
      //             ],
      //           ),
      //         ],
      //       );
      //     }
      //     return const SizedBox.shrink();
      //   },
      // ),

      // --- Notification bell ---
      // actions: [
      //   Container(
      //     margin: const EdgeInsets.only(right: 16),
      //     width: 40,
      //     height: 40,
      //     decoration: BoxDecoration(
      //       color: scheme.surfaceContainerHighest.withOpacity(isDark ? .3 : .6),
      //       shape: BoxShape.circle,
      //       boxShadow: [
      //         BoxShadow(
      //           color: scheme.shadow.withOpacity(.06),
      //           blurRadius: 10,
      //           offset: const Offset(0, 4),
      //         ),
      //       ],
      //     ),
      //     child: IconButton(
      //       icon: Icon(
      //         Icons.notifications_none_rounded,
      //         color: scheme.onSurfaceVariant,
      //         size: 22,
      //       ),
      //       onPressed: () {},
      //     ),
      //   ),
      // ],
    );
  }
}
