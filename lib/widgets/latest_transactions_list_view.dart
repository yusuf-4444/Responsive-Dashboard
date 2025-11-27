import 'package:flutter/material.dart';
import 'package:responsive_dash_board/core/utils/app_images.dart';
import 'package:responsive_dash_board/models/user_info_model.dart';
import 'package:responsive_dash_board/widgets/user_info_list_tile.dart';

class LastestTransactionsListView extends StatelessWidget {
  const LastestTransactionsListView({super.key});

  static const List<UserInfoModel> data = [
    UserInfoModel(
      image: Assets.imagesAvatar1,
      title: "Madrani Andi",
      subTitle: "Madraniadi20@gmail",
    ),
    UserInfoModel(
      image: Assets.imagesAvatar2,
      title: "Madrani Andi",
      subTitle: "Madraniadi20@gmail",
    ),
    UserInfoModel(
      image: Assets.imagesAvatar3,
      title: "Madrani Andi",
      subTitle: "Madraniadi20@gmail",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          children: List.generate(data.length, (index) {
            return IntrinsicWidth(
              child: Align(child: UserInfoListTile(userInfoModel: data[index])),
            );
          }),
        ),
      ),
    );
  }
}
