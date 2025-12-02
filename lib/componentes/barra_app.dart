import 'package:flutter/material.dart';

class Barraapp extends StatelessWidget implements PreferredSizeWidget {
  const Barraapp({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(title: const Text('hiaaol'));
  }
}
