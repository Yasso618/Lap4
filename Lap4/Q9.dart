abstract class Person {
  final String name;
  final String id;

  Person({required this.name, required this.id});
}

class Course {
  final String name;
  final int numberOfSession;
  final String code;
  final Professor professor;
  Course({
    required this.professor,
    required this.name,
    required this.numberOfSession,
    required this.code,
  });
}

class Student extends Person {
  Student({required super.name, required super.id});
  List<Course> registeredCourses = [];

  void registerCourse(Course course) {
    if (registeredCourses.isEmpty) {
      registeredCourses.add(course);
      print('Course registered successfully');
      return;
    }
    for (var registeredCourse in registeredCourses) {
      if (registeredCourse.code == course.code) {
        print('Course already registered');
        return;
      }
    }
    registeredCourses.add(course);
    print('Course registered successfully');
  }

  void unregisterCourse(Course course) {
    for (var registeredCourse in registeredCourses) {
      if (registeredCourse.code == course.code) {
        registeredCourses.remove(course);
        print('Course unregistered successfully');
        return;
      }
    }
    print('Course not registered');
  }
}

class Professor extends Person {
  Professor({required super.name, required super.id});

  List<Course> courses = [];

  void addCourse(Course course) {
    courses.add(course);
  }

  void removeCourse(Course course) {
    courses.remove(course);
  }
}

void main() {
  Student student = Student(name: 'John Doe', id: '123');
  Professor professor = Professor(name: 'Jane Doe', id: '456');
  Course course = Course(
      name: 'Mathematics',
      numberOfSession: 10,
      code: 'MATH101',
      professor: professor);
  student.registerCourse(course);
  student.unregisterCourse(course);
  professor.addCourse(course);
  professor.removeCourse(course);
}
