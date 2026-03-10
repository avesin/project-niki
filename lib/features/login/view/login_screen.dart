import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:niki/core/auth/auth_controller.dart';
import 'package:niki/core/constants/app_colors.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<void>>(authControllerProvider, (_, state) {
      if (state is AsyncError) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(state.error.toString())));
      }
    });

    final authState = ref.watch(authControllerProvider);

    return Scaffold(
        body: Container(
            width: double.infinity,
            height: double.infinity,
            padding: EdgeInsets.all(16),
            child: Center(
              child: SizedBox(
                height: 230,
                child: Column(
                  children: [
                    TextField(decoration: InputDecoration(labelText: 'Email')),
                    Spacer(),
                    TextField(
                        decoration: InputDecoration(labelText: 'Password')),
                    Spacer(),
                    Container(
                        constraints: BoxConstraints.expand(height: 60),
                        child: ElevatedButton(
                          onPressed: authState.isLoading
                              ? null
                              : () => ref
                                  .read(authControllerProvider.notifier)
                                  .login('email@admin.com', 'password123'),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Text(
                                "Login",
                                style: TextStyle(
                                  color: authState.isLoading
                                      ? AppColors.transparent
                                      : AppColors.white,
                                ),
                              ),
                              if (authState
                                  .isLoading)
                                SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          AppColors.white),
                                    )),
                            ],
                          ),
                        )),
                  ],
                ),
              ),
            )));
  }
}
