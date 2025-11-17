import 'package:flutter/material.dart';

class TodoHome extends StatefulWidget {
  const TodoHome({super.key});

  @override
  State<TodoHome> createState() => _TodoHomeState();
}

class _TodoHomeState extends State<TodoHome> {
  final taskController = TextEditingController();
  final descController = TextEditingController();

  List<Map<String, dynamic>> tasks = [
    // {
    //   'task': 'Sample Task 1',
    //   'desc': 'This is a description for task 1',
    //   'isCompleted': false,
    // }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text('Add Task'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      maxLength: 20,
                      autovalidateMode: AutovalidateMode.always,
                      controller: taskController,
                      decoration: InputDecoration(hintText: 'Task Name'),
                    ),
                    TextFormField(
                      controller: descController,
                      decoration: InputDecoration(hintText: 'Descreption'),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ElevatedButton(
                            onPressed: () {
                              taskController.clear();
                              descController.clear();
                              Navigator.pop(context);
                            },
                            child: Text('Cancel')),
                        SizedBox(width: 10),
                        ElevatedButton(
                            onPressed: () {
                              if (taskController.text.isEmpty ||
                                  descController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        behavior: SnackBarBehavior.floating,
                                        elevation: 10,
                                        margin: EdgeInsets.all(10),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(50)),
                                        dismissDirection:
                                            DismissDirection.horizontal,
                                        action: SnackBarAction(
                                            label: 'done',
                                            disabledTextColor: Colors.white,
                                            onPressed: () {
                                              ScaffoldMessenger.of(context)
                                                  .hideCurrentSnackBar();
                                            }),
                                        content: Text(
                                            'Please fill all the fields')));
                              } else {
                                setState(() {
                                  tasks.add({
                                    'task': taskController.text,
                                    'desc': descController.text,
                                    'isCompleted': false,
                                  });
                                  taskController.clear();
                                  descController.clear();
                                  Navigator.pop(context);
                                });
                              }
                            },
                            child: Text('Add'))
                      ],
                    )
                  ],
                ),
                // actions: [
                //   TextButton(
                //       onPressed: () {
                //         Navigator.pop(context);
                //       },
                //       child: Text('Cancel')),
                //   TextButton(onPressed: () {}, child: Text('Add')),

                // ],
              ),
            );
          },
          child: Icon(Icons.add),
        ),
        appBar: AppBar(
          title: Text('Todo Home Page'),
        ),
        body: tasks.isEmpty
            ? Center(
                child: Text('No Tasks'),
              )
            : ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      'Task ${tasks[index]['task']}',
                      style: TextStyle(
                          decoration: tasks[index]['isCompleted']
                              ? TextDecoration.lineThrough
                              : null),
                    ),
                    subtitle: Text(
                      'Description for Task ${tasks[index]['desc']}',
                      style: TextStyle(
                          decoration: tasks[index]['isCompleted'] == true
                              ? TextDecoration.lineThrough
                              : null),
                    ),
                    trailing: Checkbox(
                      value: tasks[index]['isCompleted'],
                      onChanged: (value) {
                        setState(() {
                          tasks[index]['isCompleted'] = value;
                        });
                      },
                    ),
                  );
                },
              ));
  }
}
