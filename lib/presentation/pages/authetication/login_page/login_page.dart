import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mess_managament/presentation/pages/HomePage/menu_display_page/menu_display_page.dart';
import 'package:mess_managament/presentation/pages/menu_page/add_menu_and_members/add_menu_and_members.dart';

import '../../../../common/widgets/buttons.dart';
import '../../../../core/configs/themes/app_colors.dart';
import '../../../bloc/auth_bloc/auth_bloc.dart';
import '../../../bloc/auth_bloc/auth_event.dart';
import '../../../bloc/auth_bloc/auth_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController pakController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    pakController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: Scaffold(backgroundColor: AppColors.secondBackground,
        body: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state.status == AppStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar((SnackBar(
                content: Text(
                    state.message.isNotEmpty
                        ? state.message
                        : "please try again"),
              )));
            }
            if (state.status == AppStatus.success) {
              final bool isAdmin =
                  state.message.trim().toLowerCase() == "admin";

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Login Successful"),
                  backgroundColor: Colors.green,
                ),
              );

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => MenuDisplayPage(isAdmin: isAdmin),
                ),
              );
            }
          },
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _text(context),
                  const SizedBox(height: 20),
                  _pakNo(context),
                  const SizedBox(height: 10),
                  _password(context),
                  const SizedBox(height: 30),
                  _loginButton(context,state)

                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _text(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          "Login Page", style: TextStyle(color: Colors.white, fontSize: 32),)
    );
  }

  Widget _pakNo(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        style: TextStyle(color: Colors.white),
        // obscureText: true,
        controller: pakController,

        decoration: InputDecoration(
            suffixIcon: Icon(Icons.person, color: Colors.white54,),
            hintStyle: const TextStyle(
              color: Colors.white,
              // Aap yahan koi bhi rang de sakte hain (jaise Colors.grey, Colors.white70)
              fontSize: 14,
            ),
            hintText: "Enter Your Pak No",
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15)
            ),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15)
            )
        ),
      ),
    );
  }

  Widget _password(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        style: TextStyle(color: Colors.white),

        obscureText: true,
        controller: passwordController,

        decoration: InputDecoration(

            suffixIcon: Icon(Icons.remove_red_eye, color: Colors.white54),
            hintStyle: const TextStyle(
              color: Colors.white,
              // Aap yahan koi bhi rang de sakte hain (jaise Colors.grey, Colors.white70)
              fontSize: 14,
            ),
            hintText: "Enter Your Password",
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),

            ),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15)
            )
        ),
      ),
    );
  }

  Widget _loginButton(BuildContext context,AuthState state) {
    return  state.status==AppStatus.loading?
    Center(child: CircularProgressIndicator(color: Colors.white54,)

    ):
      BasicAppButton(
      title: "Login", onPressed: () {

      context.read<AuthBloc>().add(LogInEvent
        (pakNo: pakController.text.trim(), password: passwordController.text.trim()));
    },
      color: AppColors.primary,
      width: 100,);
  }
}
