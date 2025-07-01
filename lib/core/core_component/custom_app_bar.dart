import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final canPop = context.canPop();
    return AppBar(
      leading:
          canPop
              ? IconButton(
                onPressed: () => context.pop(),
                icon: Icon(Icons.arrow_back_ios),
              )
              : null,

      title: Align(alignment: Alignment(-0.2, 0), child: Text(title)),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
