import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mess_managament/domain/menu_display/entity/menu_entity.dart';
import 'package:mess_managament/presentation/bloc/menu_bloc/menu_bloc.dart';
import 'package:mess_managament/presentation/bloc/menu_bloc/menu_event.dart';

import '../../../../common/widgets/basic_app_bar.dart';
import '../../../../common/widgets/buttons.dart';
import '../../../../core/configs/themes/app_colors.dart';
import '../../../bloc/menu_bloc/menu_state.dart';

class AddMenuPage extends StatefulWidget {
  const AddMenuPage({super.key});

  @override
  State<AddMenuPage> createState() => _AddMenuPageState();
}

class _AddMenuPageState extends State<AddMenuPage> {
  final TextEditingController breakFastController = TextEditingController();
  final TextEditingController lunchController = TextEditingController();
  final TextEditingController dinnerController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController daysController = TextEditingController();

  @override
  void dispose() {
    breakFastController.dispose();
    lunchController.dispose();
    dinnerController.dispose();
    dateController.dispose();
    titleController.dispose();
    daysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MenuBloc(),
      child: Scaffold(
        appBar: const BasicAppBar(
          hideBack: false,
          backgroundColor: AppColors.secondBackground,
        ),
        body: BlocListener<MenuBloc, MenuState>(
          listener: (context, state) {
            if (state.status == AppStatus.fail) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state.message.isNotEmpty
                        ? state.message
                        : "Please Try Again",
                  ),
                  backgroundColor: Colors.red,
                ),
              );
            }

            if (state.status == AppStatus.success) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Save Menu Successful!"),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.pop(context);
            }
          },
          child: BlocBuilder<MenuBloc, MenuState>(
            builder: (context, state) {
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
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _text(context),
                        const SizedBox(height: 15),
                        _breakFast(context),
                        const SizedBox(height: 10),
                        _lunch(context),
                        const SizedBox(height: 10),
                        _dinner(context),
                        const SizedBox(height: 10),
                        _date(context),
                        const SizedBox(height: 10),
                        _title(context),
                        const SizedBox(height: 10),
                        _days(context),
                        const SizedBox(height: 30),
                        _saveMenuButton(context, state),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _text(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: Text(
        "Add Menu",
        style: TextStyle(color: AppColors.primary, fontSize: 32),
      ),
    );
  }

  Widget _breakFast(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller: breakFastController,
        decoration: InputDecoration(
          suffixIcon: const Icon(Icons.description),
          hintText: "Enter BreakFast (e.g. Paratha, Egg, Tea)",
          hintStyle: const TextStyle(color: Colors.black, fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  Widget _lunch(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller: lunchController,
        decoration: InputDecoration(
          suffixIcon: const Icon(Icons.description),
          hintText: "Enter Lunch (e.g. Daal, Roti, Rice)",
          hintStyle: const TextStyle(color: Colors.black, fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  Widget _dinner(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller: dinnerController,
        decoration: InputDecoration(
          suffixIcon: const Icon(Icons.description),
          hintText: "Enter Dinner",
          hintStyle: const TextStyle(color: Colors.black, fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  Widget _date(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller: dateController,
        decoration: InputDecoration(
          suffixIcon: const Icon(Icons.description),
          hintText: "Enter Date (e.g. 25-11-2026 or 2026-11-25)",
          hintStyle: const TextStyle(color: Colors.black, fontSize: 14),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  Widget _title(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller: titleController,
        decoration: InputDecoration(
          suffixIcon: const Icon(Icons.person),
          hintStyle: const TextStyle(color: Colors.black, fontSize: 14),
          hintText: "Enter Title of Mess",
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  Widget _days(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextField(
        controller: daysController,
        decoration: InputDecoration(
          suffixIcon: const Icon(Icons.calendar_month),
          hintStyle: const TextStyle(color: Colors.black, fontSize: 14),
          hintText: "Enter Days Name (e.g. Monday)",
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  List<String> _splitItems(String rawText) {
    return rawText
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }

  DateTime _parseMenuDate(String rawDate) {
    final trimmed = rawDate.trim();
    if (trimmed.isEmpty) return DateTime.now();

    final isoDate = DateTime.tryParse(trimmed);
    if (isoDate != null) return isoDate;

    final parts = trimmed.split(RegExp(r'[-/]'));
    if (parts.length == 3) {
      final first = int.tryParse(parts[0]);
      final second = int.tryParse(parts[1]);
      final third = int.tryParse(parts[2]);

      if (first != null && second != null && third != null) {
        // Handle yyyy-MM-dd or dd-MM-yyyy
        if (parts[0].length == 4) {
          return DateTime(first, second, third);
        }
        return DateTime(third, second, first);
      }
    }

    return DateTime.now();
  }

  Widget _saveMenuButton(BuildContext context, MenuState state) {
    if (state.status == AppStatus.loading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    return Builder(
      builder: (btnContext) {
        return BasicAppButton(
          title: "Save",
          onPressed: () {
            final menuEntity = MenuEntity(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              breakfast: _splitItems(breakFastController.text),
              lunch: _splitItems(lunchController.text),
              dinner: _splitItems(dinnerController.text),
              date: _parseMenuDate(dateController.text),
              title: titleController.text.trim(),
              days: daysController.text.trim(),
            );

            btnContext.read<MenuBloc>().add(
                  SaveMenuEvent(menuEntity: menuEntity),
                );
          },
          color: AppColors.primary,
          width: 100,
        );
      },
    );
  }
}