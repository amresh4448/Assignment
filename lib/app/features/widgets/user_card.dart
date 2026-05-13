import 'package:assignment/app/core/utils/constants.dart';
import 'package:assignment/app/features/users/model/user_model.dart';
import 'package:assignment/app/features/users/screens/pages/user_detail_screen.dart';
import 'package:assignment/app/features/widgets/app_image.dart';
import 'package:assignment/app/routes/app_pages.dart';
import 'package:assignment/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UserCard extends StatelessWidget {
  final UserModel user;
  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    debugPrint("avatr${user.avatar}");
    return ListTile(
      leading: CircleAvatar(
        radius: AppConstants.avatarRadiusSmall,
        child: ClipOval(
          child: AppImage(
            assetPath: user.avatar,
            width: AppConstants.avatarRadiusSmall * 2,
            height: AppConstants.avatarRadiusSmall * 2,
            fit: BoxFit.cover,
          ),
        ),
      ),
      title: Text(user.fullName),
      subtitle: Text(user.email),
      onTap: ()=>  context.push(AppPages.userDetails, extra: user),

    );
  }
}
