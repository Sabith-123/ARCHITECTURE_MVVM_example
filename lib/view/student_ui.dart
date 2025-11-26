import 'package:architecture_mvvm/models/student_model.dart';
import 'package:architecture_mvvm/view_models/student_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StudentUi extends StatelessWidget {
  StudentUi({super.key});

  final nameControlelr = TextEditingController();
  final ageController = TextEditingController();
  final divController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final getData = Provider.of<StudentProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Student Management')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text('Add Student'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameControlelr,
                      decoration: const InputDecoration(hintText: 'Name'),
                    ),
                    TextField(
                      controller: ageController,
                      decoration: const InputDecoration(hintText: 'Age'),
                      keyboardType: TextInputType.number,
                    ),
                    TextField(
                      controller: divController,
                      decoration: const InputDecoration(hintText: 'Div'),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      if (nameControlelr.text.isNotEmpty &&
                          ageController.text.isNotEmpty &&
                          divController.text.isNotEmpty) {
                        getData.addStudent(
                          StudentModel(
                            name: nameControlelr.text,
                            age: int.tryParse(ageController.text),
                            div: divController.text,
                          ),
                        );
                        Navigator.pop(context);
                      }
                    },
                    child: const Text('Add'),
                  ),
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: getData.studentList.length,
        itemBuilder: (context, index) {
          return ListTile(
            trailing: Container(
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(5),
              ),
              child: IconButton(
                onPressed: () {
                  getData.removeStudent(index);
                },
                icon: const Icon(Icons.delete, color: Colors.white),
              ),
            ),
            title: Text(getData.studentList[index].name ?? 'No Name'),
            subtitle: Text(getData.studentList[index].age.toString()),
          );
        },
      ),
    );
  }
}
