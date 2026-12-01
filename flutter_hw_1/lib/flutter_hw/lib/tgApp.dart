import 'package:flutter/material.dart';

void main() {
  runApp(TgApp());
}

class TgApp extends StatefulWidget {
  @override
  State<TgApp> createState() => _TgAppState();
}

class _TgAppState extends State<TgApp> {
  ThemeMode themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      themeMode = themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,

      // Светлая тема
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color.fromARGB(255, 177, 169, 223),
        colorSchemeSeed: Color(0xFF2AABEE),
        drawerTheme: DrawerThemeData(backgroundColor: Colors.white),
      ),

      // Темная тема
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color(0xFF121212),
        colorSchemeSeed: Color(0xFF2AABEE),
        drawerTheme: DrawerThemeData(backgroundColor: Color(0xFF222222)),
      ),

      home: HomePage(themeMode: themeMode, onToggleTheme: toggleTheme),
    );
  }
}

// ГЛАВНЫЙ ЭКРАН

class HomePage extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  HomePage({required this.themeMode, required this.onToggleTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<Widget> pages = [ChatPage(), CallPage(), ContactPage()];

  final List<String> titles = ['Telegram', 'Звонки', 'Контакты'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(titles[selectedIndex])),

      drawer: DrawerApp(
        themeMode: widget.themeMode,
        onToggleTheme: widget.onToggleTheme,
      ),

      body: pages[selectedIndex],

      // НИЖНЯЯ НАВИГАЦИЯ
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        selectedItemColor: Color(0xFF2AABEE),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Чаты'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Звонки'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Контакты'),
        ],
      ),
    );
  }
}

// БОКОВОЕ МЕНЮ DRAWER

class DrawerApp extends StatelessWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  DrawerApp({required this.themeMode, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    final tgBlue = Color(0xFF2AABEE);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            height: 170,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: tgBlue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 35, color: tgBlue),
                ),
                SizedBox(height: 12),
                Text(
                  'Акунбекова Азима',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '+996 505 68 68 50',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          drawerItem(
            context,
            icon: Icons.chat,
            title: 'Чаты',
            onTap: () => Navigator.pop(context),
          ),

          drawerItem(
            context,
            icon: Icons.call,
            title: 'Звонки',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CallPage()),
              );
            },
          ),

          drawerItem(
            context,
            icon: Icons.person_2,
            title: 'Контакты',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ContactPage()),
              );
            },
          ),

          drawerItem(
            context,
            icon: Icons.settings,
            title: 'Настройки',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsPage(
                    themeMode: themeMode,
                    onToggleTheme: onToggleTheme,
                  ),
                ),
              );
            },
          ),

          Divider(),

          // ПЕРЕКЛЮЧАТЕЛЬ ТЕМЫ
          SwitchListTile(
            secondary: Icon(Icons.dark_mode),
            title: Text('Темная тема'),
            value: themeMode == ThemeMode.dark,
            onChanged: (value) {
              onToggleTheme();
            },
          ),

          drawerItem(
            context,
            icon: Icons.help_outline,
            title: 'Служба поддержки',
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  Widget drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
      horizontalTitleGap: 8,
    );
  }
}

// ЭКРАН ЧАТОВ

class ChatPage extends StatelessWidget {
  final List<Map<String, String>> chats = [
    {
      'name': 'Алексей',
      'message': 'Привет! Как дела?',
      'time': '12:30',
      'letter': 'А',
    },
    {
      'name': 'Flutter Group',
      'message': 'Новое задание 👨‍💻',
      'time': '11:15',
      'letter': 'F',
    },
    {'name': 'Мама', 'message': 'Позвони мне', 'time': '10:02', 'letter': 'М'},
    {
      'name': 'Telegram',
      'message': 'Обновление приложения',
      'time': 'Вчера',
      'letter': 'T',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];

        return ListTile(
          leading: CircleAvatar(
            radius: 25,
            backgroundColor: Color(0xFF9CCBF3),
            child: Text(
              chat['letter']!,
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          title: Text(
            chat['name']!,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(chat['message']!),
          trailing: Text(chat['time']!),
        );
      },
    );
  }
}

// ЭКРАН ЗВОНКОВ

class CallPage extends StatelessWidget {
  final List<Map<String, String>> calls = [
    {'name': 'Мама', 'date': 'Сегодня', 'icon': 'incoming'},
    {'name': 'Леся', 'date': 'Вчера', 'icon': 'outgoing'},
    {'name': 'Мария', 'date': '20 мая', 'icon': 'incoming'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Звонки')),
      body: ListView.builder(
        itemCount: calls.length,
        itemBuilder: (context, index) {
          final call = calls[index];

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(0xFFB5D5F5),
              child: Text(
                call['name']![0],
                style: TextStyle(color: Colors.white),
              ),
            ),
            title: Text(call['name']!),
            subtitle: Text(call['date']!),
            trailing: Icon(
              call['icon'] == 'incoming'
                  ? Icons.call_received
                  : Icons.call_made,
              color: Colors.green,
            ),
          );
        },
      ),
    );
  }
}

// ЭКРАН КОНТАКТОВ

class ContactPage extends StatelessWidget {
  final List<String> contacts = [
    'Алексей',
    'Мария',
    'Данияр',
    'Айдана',
    'Flutter Teacher',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Контакты')),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(0xFFB5D5F5),
              child: Text(
                contacts[index][0],
                style: TextStyle(color: Colors.white),
              ),
            ),
            title: Text(contacts[index]),
            subtitle: Text('в сети'),
          );
        },
      ),
    );
  }
}

// ЭКРАН НАСТРОЕК

class SettingsPage extends StatelessWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  SettingsPage({required this.themeMode, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Настройки')),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.person),
            title: Text('Мой профиль'),
            subtitle: Text('Акунбекова Азима'),
          ),

          Divider(),

          SwitchListTile(
            secondary: Icon(Icons.dark_mode),
            title: Text('Темная тема'),
            subtitle: Text('Изменить оформление приложения'),
            value: themeMode == ThemeMode.dark,
            onChanged: (value) {
              onToggleTheme();
            },
          ),

          ListTile(
            leading: Icon(Icons.notifications),
            title: Text('Уведомления'),
            subtitle: Text('Настройки уведомлений'),
            onTap: () {},
          ),

          ListTile(
            leading: Icon(Icons.lock),
            title: Text('Конфиденциальность'),
            subtitle: Text('Безопасность аккаунта'),
            onTap: () {},
          ),

          ListTile(
            leading: Icon(Icons.language),
            title: Text('Язык'),
            subtitle: Text('Русский'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
