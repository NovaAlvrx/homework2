import 'package:flutter/material.dart';
import '../widgets/drawer_menu.dart';
import 'chat_screen.dart';

class MessageBoardsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> boards = [
    {"name": "General", "icon": Icons.forum},
    {"name": "Gaming", "icon": Icons.videogame_asset},
    {"name": "School", "icon": Icons.school},
    {"name": "Sports", "icon": Icons.sports},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Message Boards"),
      ),
      drawer: DrawerMenu(),
      body: ListView.builder(
        itemCount: boards.length,
        itemBuilder: (context, index) {
          var board = boards[index];
          return ListTile(
            leading: Icon(board["icon"]),
            title: Text(board["name"]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      ChatScreen(boardName: board["name"]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}