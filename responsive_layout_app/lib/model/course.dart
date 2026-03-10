class Course {
  final String title;
  final String images;
  final String time;
  final String description;

  Course({
    required this.title,
    required this.images,
    required this.time,
    required this.description,
  });

  static final courses = [
    Course(
      title: 'Dart for Beginners',
      images: 'images/d1.png',
      time: '23H 17H',
      description: "Beginners course focused on Dart basics.",
    ),
    Course(
      title: 'Clean UI Course',
      images: 'images/d2.png',
      time: '23H 17H',
      description: "Create beautiful user interface.",
    ),
  ];
}
