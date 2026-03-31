import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gerenciador de Usuários',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const UserListScreen(),
    );
  }
}

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  //Emulador Android, 'http://10.0.2.2:3000/usuarios'
  final String apiUrl = 'http://localhost:3000/usuarios';
  List users = [];

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  // GET - Listar
  Future<void> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        setState(() {
          users = json.decode(response.body);
        });
      }
    } catch (e) {
      debugPrint("Erro ao buscar usuários: $e");
    }
  }

  // POST - Criar / PUT - Editar
  void showUserForm([Map? user]) {
    final nomeController = TextEditingController(text: user?['nome'] ?? '');
    final emailController = TextEditingController(text: user?['email'] ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(user == null ? 'Novo Usuário' : 'Editar Usuário'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nomeController, decoration: const InputDecoration(labelText: 'Nome')),
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () async {
              if (user == null) {
                // Criar
                await http.post(
                  Uri.parse(apiUrl),
                  headers: {"Content-Type": "application/json"},
                  body: jsonEncode({"nome": nomeController.text, "email": emailController.text}),
                );
              } else {
                // Atualizar
                await http.put(
                  Uri.parse('$apiUrl/${user['id']}'),
                  headers: {"Content-Type": "application/json"},
                  body: jsonEncode({"nome": nomeController.text, "email": emailController.text}),
                );
              }
              Navigator.pop(context);
              fetchUsers();
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  // DELETE - Excluir
  Future<void> deleteUser(int id) async {
    await http.delete(Uri.parse('$apiUrl/$id'));
    fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Usuários UTFPR-CM'), centerTitle: true),
      body: users.isEmpty
          ? const Center(child: Text("Nenhum usuário cadastrado."))
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  title: Text(user['nome']),
                  subtitle: Text(user['email']),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(icon: const Icon(Icons.edit, color: Colors.orange), onPressed: () => showUserForm(user)),
                      IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => deleteUser(user['id'])),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showUserForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}