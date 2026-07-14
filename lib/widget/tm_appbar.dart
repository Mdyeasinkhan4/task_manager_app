
import 'package:flutter/material.dart';
import 'package:task_manager_app/controller/auth_controller.dart';
import '../screens/update_profile_screen.dart';

import '../utils/app_colors.dart';

class TmAppBar extends StatelessWidget implements PreferredSize{
  const TmAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {



    return AppBar(
      backgroundColor: AppColors.PColor,
      title: InkWell(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => UpdateProfileScreen()));
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage('https://i.postimg.cc/W4FfXNcG/profile.jpg'),
            ),
        
            SizedBox(width: 10,),
        
            Column(
              children: [
                Text('${AuthController.userData!.firstName} ${AuthController.userData!.lastName}',
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Colors.white
                  ),
                ),
                Text(AuthController.userData!.email.toString(),
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Colors.white
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  // TODO: implement child
  Widget get child => throw UnimplementedError();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}