import 'package:flutter/material.dart';
import 'package:mess_managament/common/widgets/basic_app_bar.dart';
import 'package:mess_managament/presentation/pages/authetication/signup_page/SignUp_Page.dart';
import 'package:mess_managament/presentation/pages/menu_page/add_menu_page/add_menu_page.dart';

import '../../../../common/widgets/buttons.dart';
import '../../../../core/configs/themes/app_colors.dart';

class AddMenuAndMembers extends StatefulWidget {
  const AddMenuAndMembers({super.key});

  @override
  State<AddMenuAndMembers> createState() => _AddMenuAndMembersState();
}

class _AddMenuAndMembersState extends State<AddMenuAndMembers> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: BasicAppBar(hideBack: false),
      
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _text(context),
          SizedBox(height: 30,),

          _AddMenuButton(context),
          SizedBox(height: 30,),
          _AddMembersButton(context)
        ],
      ),
    );
  }
  Widget _text(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          "Home Page", style: TextStyle(color: Colors.black, fontSize: 32),)
    );
  }

  Widget _AddMembersButton(BuildContext context){
    return BasicAppButton(
      title: "Add Members", onPressed: () {
      Navigator.push(context, MaterialPageRoute(builder: (context){
        return SignUpPage();
      })

      );


    },
      color: AppColors.primary,
      width: 100,);
  }

  Widget _AddMenuButton(BuildContext context){
    return Center(
      child: BasicAppButton(
        title: "Add Menu", onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context){
          return AddMenuPage();
        })

        );


      },
        color: AppColors.primary,
        width: 100,),
    );
  }
}
