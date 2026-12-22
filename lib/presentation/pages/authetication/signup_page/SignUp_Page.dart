import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mess_managament/common/widgets/basic_app_bar.dart';
import 'package:mess_managament/common/widgets/buttons.dart';
import 'package:mess_managament/core/configs/themes/app_colors.dart';
import 'package:mess_managament/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:mess_managament/presentation/bloc/auth_bloc/auth_state.dart';
import 'package:mess_managament/presentation/pages/HomePage/menu_display_page/menu_display_page.dart';
import 'package:mess_managament/presentation/pages/authetication/login_page/login_page.dart';

import '../../../bloc/auth_bloc/auth_event.dart';
import '../../HomePage/comments_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}


class _SignUpPageState extends State<SignUpPage> {
  final List<String> ranksList=[
    "CWO","WO","AWO","Chf Tech","Snr Tech","Cpl Tech","Jnr Tech","SAC"
  ];
  String? selectedRank; // Selected rank store karne ke liye
  final TextEditingController rankController=TextEditingController();
  final TextEditingController nameController=TextEditingController();
  final TextEditingController pakController=TextEditingController();
  final TextEditingController passwordController=TextEditingController();
  @override
  void dispose() {
    // 🟢 Memory leaks se bachne ke liye controllers ko dispose kar diya
    rankController.dispose();
    nameController.dispose();
    pakController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: Scaffold(
        appBar: BasicAppBar(hideBack: true,
          backgroundColor: AppColors.secondBackground,),
        body: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state.status == AppStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message.isNotEmpty
                      ? state.message
                      : "Please Try Again"),
                  backgroundColor: Colors.red,
                ),
              );
            }

     if (state.status == AppStatus.success) {
       ScaffoldMessenger.of(context).showSnackBar(
         const SnackBar(
           content: Text("Sign Up Successful!"),
           backgroundColor: Colors.green,

         ),
       );
       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
         return LoginPage();
       }));
     }
     },child: BlocBuilder<AuthBloc,AuthState>(builder: (context,state){

          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(

                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.white,
                  Colors.grey,
                  Colors.amber,
                ],
              ),
            ),
            child:


            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _text(context),
                    const SizedBox(height: 25),
                    _rank(context),
                    const SizedBox(height: 20),
                    _name(context),
                    const SizedBox(height: 20),
                    _pakNo(context),
                    const SizedBox(height: 20),
                    _password(context),
                    const SizedBox(height: 30),
                    state.status == AppStatus.loading
                        ? const CircularProgressIndicator(color: AppColors.primary)
                        : _registerButton(context,state),
                  ],
                ),
              ),
            ),
          );
        })
        ),

      ),

        );
  }


Widget _text(BuildContext context) {
  return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        "Signup Page", style: TextStyle(color: Colors.black45, fontSize: 32),)
  );
}


Widget _rank(BuildContext context){
  return Padding(
    padding: const EdgeInsets.all(4.0),
    child: DropdownButtonFormField(
         value: selectedRank,
        dropdownColor: Colors.grey,
        style: const TextStyle(color: Colors.black, fontSize: 14),
        icon: const Icon(Icons.arrow_drop_down, color: Colors.black,size: 40,),
        decoration: InputDecoration(
          suffixIcon: const Icon(Icons.stars, color: Colors.white70),
          hintText: "Select Your Rank",
          hintStyle: const TextStyle(color: Colors.black, fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.black),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        items: ranksList.map((String rank){
          return DropdownMenuItem<String>(child: Text(rank),value:
            rank,);
        }).toList(), onChanged:(String? newValue) {
setState(() {
selectedRank = newValue;
rankController.text = selectedRank ?? ''; // Controller mein bhi value set ho jayegi
});})
  );
}

  Widget _name(BuildContext context){
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller:nameController ,
        decoration: InputDecoration(
            suffixIcon: Icon(Icons.description),
            hintText: "Enter Your Name",
            hintStyle: const TextStyle(

              color: Colors.black, // Aap yahan koi bhi rang de sakte hain (jaise Colors.grey, Colors.white70)
              fontSize: 14,
            ),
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

Widget _pakNo(BuildContext context){
  return Padding(
    padding: const EdgeInsets.all(4.0),
    child: TextField(
      // obscureText: true,
      controller: pakController,

      decoration: InputDecoration(
        suffixIcon: Icon(Icons.person),
          hintStyle: const TextStyle(
            color: Colors.black, // Aap yahan koi bhi rang de sakte hain (jaise Colors.grey, Colors.white70)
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
  Widget _password(BuildContext context){
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
         obscureText: true,
        controller: passwordController,

        decoration: InputDecoration(
            suffixIcon: Icon(Icons.remove_red_eye),
            hintStyle: const TextStyle(
              color: Colors.black, // Aap yahan koi bhi rang de sakte hain (jaise Colors.grey, Colors.white70)
              fontSize: 14,
            ),
            hintText: "Enter Your Password",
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
Widget _registerButton(BuildContext context,AuthState state){
  return  state.status==AppStatus.loading?
  Center(child: CircularProgressIndicator(color: Colors.white54,)

  ):
   BasicAppButton(
      title: "Register", onPressed: () {

        context.read<AuthBloc>().add(SignUpEvent(
            rank: rankController.text.trim(),
            name: nameController.text.trim(),
            pakNo: pakController.text.trim(),
            password: passwordController.text.trim(),
        role:"user" ));


  },
  color: AppColors.primary,
  width: 100,);
}
}
