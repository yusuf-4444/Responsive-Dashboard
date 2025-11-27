import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:responsive_dash_board/core/utils/app_images.dart';
import 'package:responsive_dash_board/core/utils/app_styles.dart';
import 'package:responsive_dash_board/models/drawer_item_model.dart';
import 'package:responsive_dash_board/widgets/custom_drawer_item.dart';

class DrawerItemListView extends StatefulWidget {
  const DrawerItemListView({super.key});

  @override
  State<DrawerItemListView> createState() => _DrawerItemListViewState();
}

class _DrawerItemListViewState extends State<DrawerItemListView> {
  final List<DrawerItemModel> drawerItem = const [
    DrawerItemModel(image: Assets.imagesDashboard, title: "Dashboard"),
    DrawerItemModel(image: Assets.imagesMyTransctions, title: "My Transaction"),
    DrawerItemModel(
      image: Assets.imagesStatistics,
      title: "Statistics             ",
    ),
    DrawerItemModel(image: Assets.imagesWalletAccount, title: "Wallet Account"),
    DrawerItemModel(image: Assets.imagesMyInvestments, title: "My Investments"),
  ];

  int isActive = 0;

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: drawerItem.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: GestureDetector(
            onTap: () {
              if (isActive != index) {
                isActive = index;
                setState(() {});
                print(index);
              }
            },
            child: CustomDrawerItem(
              drawerItemModel: drawerItem[index],
              isActive: isActive == index,
              selectedIndex: index,
              style: AppStyles.styleBold16.copyWith(
                color: isActive == index ? const Color(0xff4EB7F2) : null,
              ),
              trailing: isActive == index
                  ? Container(
                      color: const Color(0xff4EB7F2),
                      width: 3.27,
                    ).animate().fade().scale()
                  : const SizedBox.shrink(),
            ),
          ),
        );
      },
    );
  }
}
