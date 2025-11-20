import 'package:flutter/material.dart';
import '../../models/board_model.dart';
import '../../widgets/custom_drawer.dart';

/// Main screen showing list of available message boards
class BoardsScreen extends StatelessWidget {
  const BoardsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Message Boards'),
        elevation: 2,
      ),
      drawer: const CustomDrawer(),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: BoardData.boards.length,
        itemBuilder: (context, index) {
          final board = BoardData.boards[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            elevation: 2,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                child: Icon(
                  board.icon,
                  color: Theme.of(context).primaryColor,
                ),
              ),
              title: Text(
                board.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                board.description,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Navigate to chat screen for this board
                Navigator.pushNamed(
                  context,
                  '/chat',
                  arguments: board,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
