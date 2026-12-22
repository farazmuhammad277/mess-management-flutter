import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mess_managament/core/configs/themes/app_colors.dart';
import 'package:mess_managament/presentation/bloc/menu_bloc/menu_bloc.dart';
import 'package:mess_managament/presentation/bloc/menu_bloc/menu_event.dart';
import 'package:mess_managament/presentation/bloc/menu_bloc/menu_state.dart';
import 'package:mess_managament/presentation/pages/HomePage/comments_page.dart';
import 'package:mess_managament/presentation/pages/HomePage/menu_display_page/menu_card.dart';

import '../../authetication/auth_gate/auth_gate.dart';
import '../../menu_page/add_menu_and_members/add_menu_and_members.dart';

class MenuDisplayPage extends StatelessWidget {
  final bool isAdmin;

  const MenuDisplayPage({
    super.key,
    required this.isAdmin,
  });

  Future<void> _logOut(BuildContext context) async {
    try {
      await FirebaseAuth.instance.signOut();
      if (!context.mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const AuthGate()),
            (route) => false,
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Logout failed: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MenuBloc()..add(GetMenuDetailEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Menu"),
          backgroundColor: AppColors.primary,
          actions: [
            Builder(
              builder: (innerContext) {
                return IconButton(
                  onPressed: () {
                    innerContext.read<MenuBloc>().add(GetMenuDetailEvent());
                  },
                  icon: const Icon(Icons.refresh),
                );
              },
            ),
            IconButton(
              tooltip: "logout",
              onPressed: () => _logOut(context),
              icon: const Icon(Icons.logout_outlined),
            ),
          ],
        ),
        floatingActionButton: isAdmin
            ? Builder(
          builder: (innerContext) {
            return FloatingActionButton(
              backgroundColor: AppColors.primary,
              onPressed: () async {
                await Navigator.push(
                  innerContext,
                  MaterialPageRoute(
                    builder: (_) => const AddMenuAndMembers(),
                  ),
                );
                if (innerContext.mounted) {
                  innerContext.read<MenuBloc>().add(GetMenuDetailEvent());
                }
              },
              child: const Icon(Icons.add),
            );
          },
        )
            : null,
        body: BlocConsumer<MenuBloc, MenuState>(
          listener: (context, state) {
            if (state.message.isNotEmpty && state.status == AppStatus.success) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.green,
                ),
              );
            } else if (state.message.isNotEmpty &&
                state.status == AppStatus.fail) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state.status == AppStatus.loading && state.menus.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == AppStatus.fail && state.menus.isEmpty) {
              return Center(
                child: Text(
                  state.message.isNotEmpty
                      ? state.message
                      : "No Menu To Display Try Again",
                ),
              );
            }

            if (state.menus.isEmpty) {
              return const Center(
                child: Text("No Menus Available"),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: state.menus.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final menu = state.menus[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CommentsPage(
                          menuId: menu.id,
                          isAdmin: isAdmin,
                        ),
                      ),
                    );
                  },
                  child: MenuCard(
                    menuEntity: menu,
                    isAdmin: isAdmin,
                    onDelete: isAdmin
                        ? () {
                      context
                          .read<MenuBloc>()
                          .add(DeleteMenuItemEvent(id: menu.id));
                    }
                        : null,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}