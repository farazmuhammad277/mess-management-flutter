import 'package:flutter/material.dart';

import '../../core/configs/themes/app_colors.dart';

class BasicAppBar extends StatelessWidget implements PreferredSizeWidget{
  final Color? backgroundColor;
  final Widget? action;
  final Widget? title;
  final bool hideBack;
  final double? height;
  const BasicAppBar({
    super.key,
    this.backgroundColor,
    this.action,
    this.title,
    required this.hideBack,
    this.height});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor?? Colors.transparent,
      actions: [action??Container()],
      title: title?? Text(""),
      leading: hideBack? null:
          IconButton(onPressed: (){
            Navigator.pop(context);

          }, icon: Container(
            height: 50,
            width: 50,
            decoration: const BoxDecoration(
              color: AppColors.secondBackground,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back_ios_new,
              size: 15,
              color: Colors.white,
            ),
          ),)

    );
  }
  @override
  Size get preferredSize => Size.fromHeight(height ?? 80);
}
