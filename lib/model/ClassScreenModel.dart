// classscreenmodel.dart

/// Model for a school class (e.g., "12th", "10th", "UKG")
class SchoolClass {
  String name;
  int sections;

  SchoolClass({
    required this.name,
    required this.sections,
  });

  factory SchoolClass.fromJson(Map<String, dynamic> json) => SchoolClass(
        name: (json['name'] ?? '').toString(),
        sections: (json['sections'] ?? 0) as int,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'sections': sections,
      };
}

/// Model for either a Section or a Subject (same shape in your UI)
class SectionOrSubject {
  String name;
  int capacity;
  int strength;

  SectionOrSubject({
    required this.name,
    required this.capacity,
    required this.strength,
  });

  factory SectionOrSubject.fromJson(Map<String, dynamic> json) =>
      SectionOrSubject(
        name: (json['name'] ?? '').toString(),
        capacity: (json['capacity'] ?? 0) as int,
        strength: (json['strength'] ?? 0) as int,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'capacity': capacity,
        'strength': strength,
      };
}

// Model for a student
class Student {
  int roll;
  String name;
  String track;
  List<String> subjects;
  String email;

  Student({
    required this.roll,
    required this.name,
    required this.track,
    required this.subjects,
    required this.email,
  });

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        roll: (json['roll'] ?? 0) as int,
        name: (json['name'] ?? '').toString(),
        track: (json['track'] ?? 'General').toString(),
        subjects: (json['subjects'] as List?)
                ?.map((e) => e.toString())
                .toList() ??
            <String>[],
        email: (json['email'] ?? '').toString(),
      );

  Map<String, dynamic> toJson() => {
        'roll': roll,
        'name': name,
        'track': track,
        'subjects': subjects,
        'email': email,
      };
}
