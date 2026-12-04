class TodoModel {
  final int? id;
  final String todo;
  final bool completed;
  final String userId;

  TodoModel({
    this.id,
    required this.todo,
    required this.completed,
    required this.userId,
  });

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'] as int?,
      todo: json['todo'] as String,
      completed: json['completed'] as bool,
      userId: json['userId'].toString(),
    );
  }

  Map<String, dynamic> toJson(){
    return {
      "userId": int.tryParse(userId) ?? 1,
      "todo": todo,
      "completed": completed
    };
  }
}
