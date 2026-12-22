import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mess_managament/domain/suggestion_book/entity/suggestion_book_entity.dart';
import 'package:mess_managament/presentation/bloc/suggestion_bloc/suggestion_bloc.dart';
import 'package:mess_managament/presentation/bloc/suggestion_bloc/suggestion_event.dart';
import 'package:mess_managament/presentation/bloc/suggestion_bloc/suggestion_state.dart';
import 'package:mess_managament/presentation/pages/HomePage/comments_page.dart';
import '../../common/widgets/buttons.dart';
import '../../core/configs/themes/app_colors.dart';

class SuggestionBookPage extends StatefulWidget {
  final String menuId;
   SuggestionBookPage({super.key,required this.menuId});

  @override
  State<SuggestionBookPage> createState() => _SuggestionBookPageState();
}

class _SuggestionBookPageState extends State<SuggestionBookPage> {
  final List<String> ranksList=[
    "CWO","WO","AWO","Chf Tech","Snr Tech","Cpl Tech","Jnr Tech","SAC"
  ];
  String? selectedRank; // Selected rank store karne ke liye
  final TextEditingController rankController=TextEditingController();
  final TextEditingController nameController=TextEditingController();
  final TextEditingController pakController=TextEditingController();
  final TextEditingController unitController=TextEditingController();
  final TextEditingController suggestionController=TextEditingController();
  final TextEditingController dateController=TextEditingController();
  final TextEditingController menuIdController=TextEditingController();



  @override
  void dispose() {
    rankController.dispose();
    nameController.dispose();
    pakController.dispose();
    unitController.dispose();
    suggestionController.dispose();
    dateController.dispose();

    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => SuggestionBloc(),
  child: Scaffold(appBar: AppBar(title: Text("Comments"),backgroundColor: AppColors.primary,
    ),
      body: BlocListener<SuggestionBloc,SuggestionState>(listener: (context,state){
        if(state.status==AppStatus.fail){
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text(state.message.isNotEmpty?state.message:"data"))
) ;       }
        if(state.status==AppStatus.success){
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Suggestion Posted Successfully"))
        ) ;
        Navigator.pop(context);}
      },child: BlocBuilder<SuggestionBloc,SuggestionState>(
          builder: (context,state){
            return Center(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _rank(context),
                    const SizedBox(height: 20),
                    _name(context),
                    const SizedBox(height: 20),
                    _pakNo(context),
                    const SizedBox(height: 20),
                    _unit(context),
                    const SizedBox(height: 20),
                    _suggestion(context),
                    const SizedBox(height: 20),
                    _date(context),
                    const SizedBox(height: 40),
                    state.status == AppStatus.loading

                        ? const CircularProgressIndicator(color: Colors.black)
                        :
                    _suggestionButton(context, state),


                  ],
                ),
              ),
            );

      }),)

     
    ),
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
              hintStyle: const TextStyle(color: Colors.white10, fontSize: 14),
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
            suffixIcon: Icon(Icons.person),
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
        controller: pakController,
        decoration: InputDecoration(
            suffixIcon: Icon(Icons.description),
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
  Widget _unit(BuildContext context){
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller: unitController,

        decoration: InputDecoration(
            suffixIcon: Icon(Icons.security),
            hintStyle: const TextStyle(
              color: Colors.black, // Aap yahan koi bhi rang de sakte hain (jaise Colors.grey, Colors.white70)
              fontSize: 14,
            ),
            hintText: "Enter Your unit",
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
  Widget _suggestion(BuildContext context){
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller: suggestionController,

        decoration: InputDecoration(
            suffixIcon: Icon(Icons.settings_suggest),
            hintStyle: const TextStyle(
              color: Colors.black, // Aap yahan koi bhi rang de sakte hain (jaise Colors.grey, Colors.white70)
              fontSize: 14,
            ),
            hintText: "Give Suggestion",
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

  Widget _date(BuildContext context){
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller: dateController,

        decoration: InputDecoration(
            suffixIcon: Icon(Icons.date_range),
            hintStyle: const TextStyle(
              color: Colors.black, // Aap yahan koi bhi rang de sakte hain (jaise Colors.grey, Colors.white70)
              fontSize: 14,
            ),
            hintText: "Enter Date",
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

  Widget _suggestionButton(BuildContext context,SuggestionState state){
    return  state.status==AppStatus.loading?
    Center(child: CircularProgressIndicator(color: Colors.white54,)

    ):
    BasicAppButton(
      title: "Post", onPressed: () {
      final rank = (selectedRank ?? rankController.text).trim();
      final name = nameController.text.trim();
      final pakNo = pakController.text.trim();
      final unit = unitController.text.trim();
      final comment = suggestionController.text.trim();
      final dateText = dateController.text.trim();

      if (rank.isEmpty ||
          name.isEmpty ||
          pakNo.isEmpty ||
          unit.isEmpty ||
          comment.isEmpty ||
          dateText.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please fill all fields before posting"),
          ),
        );
        return;
      }

        final entity=SuggestionBookEntity(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            rank: rankController.text.trim(),
            name: nameController.text.trim(),
            pakNo: pakController.text.trim(),
            unit: unitController.text.trim(),
            comment:suggestionController.text.trim()
        , date: DateTime.now(),
            menuId: widget.menuId);



      context.read<SuggestionBloc>().add(AddSuggestionEvent(
          suggestionBookEntity: entity
         ));
      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
      //   return CommentsPage(menuId: widget.menuId,);
      // }));


    },
      color: AppColors.primary,
      width: 100,);
  }
}
