import 'package:final_project/data/models/todo.dart';
import 'package:final_project/data/services/firestore_service.dart';
import 'package:flutter/material.dart';


class EditTodoScreen extends StatefulWidget {
  final Todo? todo;
  const EditTodoScreen({super.key, this.todo});

  @override
  State<EditTodoScreen> createState() => _EditTodoScreenState();
}

class _EditTodoScreenState extends State<EditTodoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtl = TextEditingController();
  final _descCtl = TextEditingController();
  final FirestoreService _fs = FirestoreService();

  @override
  void initState() {
    super.initState();
    if (widget.todo != null) {
      _titleCtl.text = widget.todo!.title;
      _descCtl.text = widget.todo!.description ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.todo != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Todo' : 'Add Todo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _titleCtl, decoration: const InputDecoration(labelText: 'Title'), validator: (v) => (v==null||v.isEmpty) ? 'Required' : null),
              const SizedBox(height: 12),
              TextFormField(controller: _descCtl, decoration: const InputDecoration(labelText: 'Description')),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) return;
                  final title = _titleCtl.text.trim();
                  final desc = _descCtl.text.trim();
                  if (isEditing) {
                    final t = widget.todo!;
                    final updated = Todo(
                      id: t.id,
                      title: title,
                      description: desc,
                      isDone: t.isDone,
                      createdAt: t.createdAt,
                      updatedAt: DateTime.now(),
                      userId: t.userId,
                    );
                    await _fs.updateTodo(updated);
                  } else {
                    await _fs.addTodo(title: title, description: desc);
                  }
                  if (context.mounted) Navigator.pop(context);
                },
                child: Text(isEditing ? 'Save' : 'Add'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
