import 'package:flutter/material.dart';
import '../theme/text_styles.dart';
import '../theme/colors.dart';
import 'home_screen.dart';
import 'password_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Верхние и нижние цветные фигуры фона
          Positioned(
            left: -40,
            top: -40,
            child: Container(
              width: 260,
              height: 260,
              decoration: const BoxDecoration(
                color: AppColors.secondaryBlob,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(220),
                ),
              ),
            ),
          ),
          Positioned(
            left: -120,
            top: -120,
            child: Container(
              width: 320,
              height: 320,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(260),
                ),
              ),
            ),
          ),
          Positioned(
            right: -40,
            top: 170,
            child: Container(
              width: 120,
              height: 160,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(100),
                  bottomLeft: Radius.circular(100),
                ),
              ),
            ),
          ),
          Positioned(
            right: -100,
            bottom: -80,
            child: Container(
              width: 260,
              height: 220,
              decoration: const BoxDecoration(
                color: AppColors.secondaryBlob,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(220),
                ),
              ),
            ),
          ),

          // Контент
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 400),
                  Text(
                    'Login',
                    style: AppTextStyles.title.copyWith(fontSize: 50),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      Text(
                        'Good to see you back!',
                        style: TextStyle(
                          fontSize: 24,
                          color: AppColors.text,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.favorite,
                        size: 20,
                        color: AppColors.text,
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // Поле Email
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Email',
                      filled: true,
                      fillColor: const Color(0xFFF7F7F7),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Кнопка LogIn
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PasswordScreen(),
                          ),
                        );
                      },
                      style: Theme.of(context).elevatedButtonTheme.style,
                      child: const Text(
                        'Log In',
                        style: TextStyle(
                          color: AppColors.buttonText,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Cancel
                  Center(
                    child: GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
