class StudentModel {
  final int? id;
  final String? name;
  final int? age;
  final String? div;

  StudentModel({this.id, this.name, this.age, this.div});

  StudentModel getFromJson(Map<String, dynamic> data) {
    return StudentModel(
      id: data['id'],
      name: data['name'],
      age: data['age'],
      div: data['div'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'age': age, 'div': div};
  }
}
