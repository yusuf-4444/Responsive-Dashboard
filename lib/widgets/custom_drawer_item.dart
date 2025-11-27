import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:responsive_dash_board/models/drawer_item_model.dart';

class CustomDrawerItem extends StatefulWidget {
  const CustomDrawerItem({
    super.key,
    required this.drawerItemModel,
    this.isActive,
    this.selectedIndex,
    this.style,
    this.trailing,
  });

  final DrawerItemModel drawerItemModel;
  final bool? isActive;
  final int? selectedIndex;
  final TextStyle? style;
  final Widget? trailing;

  @override
  State<CustomDrawerItem> createState() => _CustomDrawerItemState();
}

class _CustomDrawerItemState extends State<CustomDrawerItem> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(
        widget.drawerItemModel.image,
      ).animate().fade().scale(),
      title: FittedBox(
        alignment: Alignment.centerLeft,
        fit: BoxFit.scaleDown,
        child: Text(widget.drawerItemModel.title, style: widget.style),
      ),
      trailing: widget.trailing,
    );
  }
}
