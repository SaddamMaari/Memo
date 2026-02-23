import 'package:flutter/material.dart';
import 'package:memo_app/provider/auth_provider.dart';
import 'package:memo_app/provider/memo_providers.dart';
import 'package:provider/provider.dart';
import 'package:memo_app/models/memo.dart';
import 'package:memo_app/screens/memo_form_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final memoProvider = Provider.of<MemoProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Memo', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.black),
            onPressed: () => authProvider.signOut(),
          ),
        ],
      ),
      body: memoProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : memoProvider.memos.isEmpty
              ? const Center(
                  child: Text(
                    'No memos yet. Start writing!',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: memoProvider.memos.length,
                  itemBuilder: (context, index) {
                    final memo = memoProvider.memos[index];
                    return MemoListItem(memo: memo);
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const MemoFormScreen(),
            ),
          );
        },
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class MemoListItem extends StatelessWidget {
  final Memo memo;
  const MemoListItem({super.key, required this.memo});

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
  }

  @override
  Widget build(BuildContext context) {
    final memoProvider = Provider.of<MemoProvider>(context, listen: false);

    return Dismissible(
      key: ValueKey(memo.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (direction) async {
        return await showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text("Confirm Delete"),
              content: const Text("Are you sure you want to delete this memo?"),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text("Delete", style: TextStyle(color: Colors.red)),
                ),
              ],
            );
          },
        );
      },
      onDismissed: (direction) {
        if (memo.id != null) {
          memoProvider.deleteMemo(memo.id!);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Memo deleted")),
          );
        }
      },
      child: ListTile(
        title: Text(memo.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          memo.content.length > 50
              ? '${memo.content.substring(0, 50)}...'
              : memo.content,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Text(_formatDate(memo.createdAt)),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => MemoFormScreen(memo: memo),
            ),
          );
        },
      ),
    );
  }
}


