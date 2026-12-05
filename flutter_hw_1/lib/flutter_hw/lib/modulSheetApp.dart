import 'package:flutter/material.dart';

class ModulSheetApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  void ShowBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isDismissible: true,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 106, 126, 136),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(height: 16),

            //пункты меню
            bottomItem(context, icon: Icons.group_add, text: 'Новая группа'),
            bottomItem(context, icon: Icons.lock, text: 'Секретный чат'),
            bottomItem(context, icon: Icons.person_add, text: 'Новый yчастник'),
          ],
        );
      },
    );
  }

  Widget bottomItem(
    BuildContext context, {
    required IconData icon,
    required String text,
  }) {
    return ListTile(
      leading: Icon(icon, size: 24),
      title: Text(text, style: TextStyle(fontSize: 16)),
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(' $text выбрано'),
            duration: Duration(seconds: 3),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Пример ModulSheetApp')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => ShowBottomSheet(context),
        child: Icon(Icons.add),
      ),
      body: Center(
        child: Text('Главный экран', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
