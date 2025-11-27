import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_dash_board/core/utils/app_styles.dart';
import 'package:responsive_dash_board/models/user_info_model.dart';

class UserInfoListTile extends StatelessWidget {
  const UserInfoListTile({super.key, required this.userInfoModel});

  final UserInfoModel userInfoModel;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(userInfoModel.image),
      title: FittedBox(
        child: Text(userInfoModel.title, style: AppStyles.styleSemiBold16),
      ),
      subtitle: FittedBox(
        child: Text(userInfoModel.subTitle, style: AppStyles.styleRegular12),
      ),
    );
  }
}
