import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/auth_bloc/auth_bloc.dart';
import '../../../bloc/auth_bloc/auth_event.dart';
import '../../../bloc/auth_bloc/auth_state.dart';
import '../../HomePage/menu_display_page/menu_display_page.dart';
import '../login_page/login_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;
        if (user == null) {
          return const LoginPage();
        }

        return BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state.role == null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (context.mounted && context.read<AuthBloc>().state.role == null) {
                  context.read<AuthBloc>().add(LoadUserRoleEvent());
                }
              });

              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            return MenuDisplayPage(
              isAdmin: state.role?.toLowerCase() == 'admin',
            );
          },
        );
      },
    );
  }
}