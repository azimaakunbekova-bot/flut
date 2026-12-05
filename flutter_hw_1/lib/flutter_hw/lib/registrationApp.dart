import 'package:flutter/material.dart';

void main() => runApp(const RegistrationApp());

// ГЛАВНОЕ ПРИЛОЖЕНИЕ

class RegistrationApp extends StatelessWidget {
  const RegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      debugShowCheckedModeBanner: false,
      
      title: 'Регистрация',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 227, 175, 239),

        useMaterial3: true,
        colorSchemeSeed: const Color.fromARGB(255, 202, 108, 225),
      ),
      home: const RegistrationPage(),
    );
  }
}

// ЭКРАН РЕГИСТРАЦИИ

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() =>
      _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {

  // Ключ формы
  final _formKey = GlobalKey<FormState>();

  // Контроллеры полей
  final nameController = TextEditingController();
  final surnameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final loginController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Очистка памяти
  @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    loginController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  // ОТПРАВКА ФОРМЫ

  void submitForm() {
    if (_formKey.currentState!.validate()) {

      showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Проверка данных'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Имя: ${nameController.text}'),
                Text('Фамилия: ${surnameController.text}'),
                Text('Телефон: ${phoneController.text}'),
                Text('Email: ${emailController.text}'),
                Text('Логин: ${loginController.text}'),
                const SizedBox(height: 10),
                const Text('Подтвердить регистрацию?'),
              ],
            ),
            actions: [

              // КНОПКА ОТМЕНЫ
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('Отмена'),
              ),

              // КНОПКА ОК
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ResultPage(
                        name: nameController.text,
                        surname: surnameController.text,
                        phone: phoneController.text,
                        email: emailController.text,
                        login: loginController.text,
                      ),
                    ),
                  );
                },
                child: const Text('ОК'),
              ),
            ],
          );
        },
      );
    }
  }

  // UI - ЧАСТЬ

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 187, 83, 212),
        foregroundColor: Colors.white,
        title: const Text('Регистрация'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              // ИМЯ
              buildTextField(
                controller: nameController,
                label: 'Имя',
                hint: 'Введите имя',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите имя';
                  }

                  if (!RegExp(r'^[a-zA-Zа-яА-ЯёЁ]+$')
                      .hasMatch(value)) {
                    return 'Только буквы';
                  }

                  return null;
                },
              ),

              // ФАМИЛИЯ
              buildTextField(
                controller: surnameController,
                label: 'Фамилия',
                hint: 'Введите фамилию',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите фамилию';
                  }

                  if (!RegExp(r'^[a-zA-Zа-яА-ЯёЁ]+$')
                      .hasMatch(value)) {
                    return 'Только буквы';
                  }

                  return null;
                },
              ),

              // ТЕЛЕФОН
              buildTextField(
                controller: phoneController,
                label: 'Телефон',
                hint: '+996555555555',
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите номер телефона';
                  }

                  String phone = value.replaceAll(
                    RegExp(r'[\s()-]'),
                    '',
                  );

                  if (!RegExp(r'^\+?[0-9]{10,15}$')
                      .hasMatch(phone)) {
                    return 'Неправильный номер телефона';
                  }

                  return null;
                },
              ),

              // EMAIL
              buildTextField(
                controller: emailController,
                label: 'Email',
                hint: 'example@gmail.com',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите email';
                  }

                  if (!RegExp(
                    r'^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$',
                  ).hasMatch(value)) {
                    return 'Неправильный email';
                  }

                  return null;
                },
              ),

              // ЛОГИН
              buildTextField(
                controller: loginController,
                label: 'Логин',
                hint: 'Введите логин',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите логин';
                  }

                  if (!RegExp(r'^[a-zA-Z0-9_]+$')
                      .hasMatch(value)) {
                    return 'Только латиница, цифры и _';
                  }

                  return null;
                },
              ),

              // ПАРОЛЬ
              buildTextField(
                controller: passwordController,
                label: 'Пароль',
                hint: 'Введите пароль',
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Введите пароль';
                  }

                  if (value.length < 6) {
                    return 'Минимум 6 символов';
                  }

                  return null;
                },
              ),

              // ПОВТОР ПАРОЛЯ
              buildTextField(
                controller: confirmPasswordController,
                label: 'Повтор пароля',
                hint: 'Повторите пароль',
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Повторите пароль';
                  }

                  if (value != passwordController.text) {
                    return 'Пароли не совпадают';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 10),

              // КНОПКА РЕГИСТРАЦИИ
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: submitForm,
                  child: const Text('Зарегистрироваться'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // УНИВЕРСАЛЬНОЕ ПОЛЕ ВВОДА

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    required String? Function(String?) validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),

      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,

        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
        ),

        validator: validator,
      ),
    );
  }
}

// ЭКРАН РЕЗУЛЬТАТА

class ResultPage extends StatelessWidget {

  final String name;
  final String surname;
  final String phone;
  final String email;
  final String login;

  const ResultPage({
    super.key,
    required this.name,
    required this.surname,
    required this.phone,
    required this.email,
    required this.login,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 187, 83, 212),
        foregroundColor: Colors.white,
        title: const Text('Данные пользователя'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: const Color.fromARGB(255, 203, 122, 225),
                child: Text(
                  name.isNotEmpty
                      ? name[0].toUpperCase()
                      : '',
                  style: const TextStyle(
                    fontSize: 32,
                    color: Color.fromARGB(255, 232, 191, 241),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Text('Имя: $name'),
            const SizedBox(height: 12),

            Text('Фамилия: $surname'),
            const SizedBox(height: 12),

            Text('Телефон: $phone'),
            const SizedBox(height: 12),

            Text('Email: $email'),
            const SizedBox(height: 12),

            Text('Логин: $login'),
          ],
        ),
      ),
    );
  }
}