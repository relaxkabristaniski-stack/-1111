
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileScreen(),
    );
  }
}

// Модель пользователя
class UserModel {
  String username;
  String email;
  String phone;
  String password;

  UserModel({
    required this.username,
    required this.email,
    required this.phone,
    required this.password,
  });
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Данные пользователя
  final UserModel user = UserModel(
    username: 'Humoyun',
    email: 'humoyun@gmail.com',
    phone: '+996 700 123 456',
    password: '12345678',
  );

  // Контроллеры полей
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  // Режим редактирования
  bool isEditing = false;

  // Фото пользователя
  Uint8List? profileImage;

  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    usernameController.text = user.username;
    emailController.text = user.email;
    phoneController.text = user.phone;
    passwordController.text = user.password;
  }

  // Выбор фотографии из галереи
  Future<void> changePicture() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {
      final bytes = await image.readAsBytes();

      setState(() {
        profileImage = bytes;
      });
    }
  }

  // Сохранение данных
  void updateProfile() {
    if (isEditing) {
      setState(() {
        user.username = usernameController.text;
        user.email = emailController.text;
        user.phone = phoneController.text;
        user.password = passwordController.text;

        isEditing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
        ),
      );
    } else {
      setState(() {
        isEditing = true;
      });
    }
  }

  // Поле профиля
  Widget profileField({
    required String title,
    required String value,
    required TextEditingController controller,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey.shade400,
            ),
          ),
          child: isEditing
              ? TextField(
                  controller: controller,
                  obscureText: isPassword,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    isPassword ? '••••••••' : value,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5F5D9),

      body: SafeArea(
        child: Column(
          children: [
            // Красная верхняя часть
            Container(
              height: 180,
              width: double.infinity,
              color: const Color(0xFFFF6657),
              alignment: Alignment.topCenter,
              padding: const EdgeInsets.only(top: 25),
              child: const Text(
                'Edit Profile',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            // Фото профиля
            Transform.translate(
              offset: const Offset(0, -65),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: CircleAvatar(
                      radius: 65,
                      backgroundColor: Colors.grey,
                      child: ClipOval(
                        child: SizedBox(
                          width: 130,
                          height: 130,
                          child: profileImage != null
                              ? Image.memory(
                                  profileImage!,
                                  fit: BoxFit.cover,
                                )
                              : Image.network(
                                  'https://randomuser.me/api/portraits/men/32.jpg',
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.person,
                                      size: 85,
                                      color: Colors.white,
                                    );
                                  },
                                ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextButton(
                    onPressed: changePicture,
                    child: const Text(
                      'Change Picture',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Поля профиля
            Expanded(
              child: Transform.translate(
                offset: const Offset(0, -45),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      profileField(
                        title: 'Username',
                        value: user.username,
                        controller: usernameController,
                      ),

                      const SizedBox(height: 18),

                      profileField(
                        title: 'Email ID',
                        value: user.email,
                        controller: emailController,
                      ),

                      const SizedBox(height: 18),

                      profileField(
                        title: 'Phone Number',
                        value: user.phone,
                        controller: phoneController,
                      ),

                      const SizedBox(height: 18),

                      profileField(
                        title: 'Password',
                        value: user.password,
                        controller: passwordController,
                        isPassword: true,
                      ),

                      const SizedBox(height: 30),

                      // Кнопка Update
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: updateProfile,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF444444),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Update',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
