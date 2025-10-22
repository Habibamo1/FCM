import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../models/todo.dart';

class FirestoreService {
  final CollectionReference todosRef = FirebaseFirestore.instance.collection(
    'todos',
  );
  final _uuid = const Uuid();

  // Create
  Future<void> addTodo({
    required String title,
    String? description,
    String? userId,
  }) async {
    final id = _uuid.v4();
    final now = DateTime.now();
    final todo = Todo(
      id: id,
      title: title,
      description: description,
      isDone: false,
      createdAt: now,
      updatedAt: now,
      userId: userId,
    );
    await todosRef.doc(id).set(todo.toMap());
  }

  // Read - stream for real-time updates
  Stream<List<Todo>> todosStream({String? userId}) {
    Query q = todosRef.orderBy('createdAt', descending: true);
    if (userId != null) q = q.where('userId', isEqualTo: userId);
    return q.snapshots().map(
      (snap) => snap.docs
          .map((d) => Todo.fromMap(d.data() as Map<String, dynamic>))
          .toList(),
    );
  }

  // Update
  Future<void> updateTodo(Todo todo) async {
    final updated = todo.toMap();
    updated['updatedAt'] = Timestamp.fromDate(DateTime.now());
    await todosRef.doc(todo.id).update(updated);
  }

  // Partial update (toggle done)
  Future<void> toggleDone(String id, bool isDone) async {
    await todosRef.doc(id).update({
      'isDone': isDone,
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  // Delete
  Future<void> deleteTodo(String id) async {
    await todosRef.doc(id).delete();
  }
}
