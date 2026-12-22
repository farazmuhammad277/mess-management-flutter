import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mess_managament/core/configs/themes/app_colors.dart';
import 'package:mess_managament/presentation/bloc/suggestion_bloc/suggestion_bloc.dart';
import 'package:mess_managament/presentation/bloc/suggestion_bloc/suggestion_event.dart';
import 'package:mess_managament/presentation/bloc/suggestion_bloc/suggestion_state.dart';
import 'package:mess_managament/presentation/suggestion_book_page/suggestion_book_page.dart';

class CommentsPage extends StatelessWidget {
  final String menuId;
  final bool isAdmin;
  const CommentsPage({super.key,required this.menuId,this.isAdmin=false});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SuggestionBloc()..add(GetSuggestionEvent(menuId:menuId)),
      child: Scaffold(
        appBar: AppBar(title: const Text("Comments",),
          backgroundColor: AppColors.primary,actions: [
          Builder(builder: (innerContext){
      return IconButton(onPressed: () {
      innerContext.read<SuggestionBloc>().add(GetSuggestionEvent(menuId: menuId));
      }, icon: Icon(Icons.refresh));
      }),
       
        ],),
        floatingActionButton:Builder(builder: (innerContext) =>_addCommentsBtn(innerContext)),
        body: BlocBuilder<SuggestionBloc, SuggestionState>(
          builder: (context, state) {
            if (state.status == AppStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == AppStatus.fail) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.message.isNotEmpty
                          ? state.message
                          : "Failed to load comments",
                    ),
                    // const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {
                        context.read<SuggestionBloc>().add(GetSuggestionEvent(menuId: menuId));
                      },
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              );
            }

            if (state.status == AppStatus.success) {
              if (state.suggestions.isEmpty) {
                return const Center(child: Text("No comments yet"));
              }

              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: state.suggestions.length,
                separatorBuilder: (context, index) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final suggestion = state.suggestions[index];

                  return ListTile(

                    leading: CircleAvatar(child: Text(suggestion.rank)),
                    title: Text(suggestion.comment),
                    subtitle: Text(
                      "${suggestion.name} (${suggestion.pakNo}) • ${"${suggestion.unit} ${suggestion.date.day}-${suggestion.date.month}-${suggestion.date.year}"}",
                    ),
                    trailing:isAdmin? IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        context
                            .read<SuggestionBloc>()
                            .add(RemoveSuggestionEvent(id: suggestion.id));
                      },
                    ):null
                  );
                },
              );
            }

            return const SizedBox.shrink();
          },
        ),
       
      ),
    );
  }
  Widget _addCommentsBtn(BuildContext context){
    return FloatingActionButton(
      backgroundColor: AppColors.primary,
      onPressed: ()async{

      await Navigator.push(context, MaterialPageRoute(builder: (context){
        return SuggestionBookPage(menuId: menuId,);
      }));
      if (context.mounted) {
        context
            .read<SuggestionBloc>()
            .add(GetSuggestionEvent(menuId: menuId));
      }
    },child: Icon(Icons.add),);
  }
}