// Model pentru un curs
class Course {
  final String id;
  final String title;
  final String institute;
  final double rating;
  final String image;
  final int? progress; // optional, pentru Continue Watching
  final int? price; // optional, pentru detalii curs

  Course({
    required this.id,
    required this.title,
    required this.institute,
    required this.rating,
    required this.image,
    this.progress,
    this.price,
  });

  // Creează un obiect Course din JSON
  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      institute: json['institute'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      image: json['image'] ?? '',
      progress: json['progress'],
      price: json['price'],
    );
  }

  // Convertește obiectul în JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'institute': institute,
      'rating': rating,
      'image': image,
      'progress': progress,
      'price': price,
    };
  }
}

// Model pentru o categorie
class Category {
  final String id;
  final String name;

  Category({
    required this.id,
    required this.name,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

// Model pentru User
class User {
  final String name;
  final int notifications;

  User({
    required this.name,
    required this.notifications,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'] ?? '',
      notifications: json['notifications'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'notifications': notifications,
    };
  }
}

// Model pentru Instructor
class Instructor {
  final String name;
  final String title;
  final String bio;
  final String image;

  Instructor({
    required this.name,
    required this.title,
    required this.bio,
    required this.image,
  });

  factory Instructor.fromJson(Map<String, dynamic> json) {
    return Instructor(
      name: json['name'] ?? '',
      title: json['title'] ?? '',
      bio: json['bio'] ?? '',
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'title': title,
      'bio': bio,
      'image': image,
    };
  }
}

// Model pentru Lesson
class Lesson {
  final String id;
  final String title;
  final String duration;
  final bool isPreview;

  Lesson({
    required this.id,
    required this.title,
    required this.duration,
    required this.isPreview,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      duration: json['duration'] ?? '',
      isPreview: json['isPreview'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'duration': duration,
      'isPreview': isPreview,
    };
  }
}

// Model pentru detalii complete ale unui curs
class CourseDetail {
  final String id;
  final String title;
  final String institute;
  final int price;
  final String currency;
  final int enrolledStudents;
  final double rating;
  final int lectures;
  final String duration;
  final String certification;
  final String thumbnail;
  final String previewVideo;
  final String description;
  final List<String> skills;
  final Instructor instructor;
  final List<Lesson> lessons;
  final List<Course> relatedCourses;

  CourseDetail({
    required this.id,
    required this.title,
    required this.institute,
    required this.price,
    required this.currency,
    required this.enrolledStudents,
    required this.rating,
    required this.lectures,
    required this.duration,
    required this.certification,
    required this.thumbnail,
    required this.previewVideo,
    required this.description,
    required this.skills,
    required this.instructor,
    required this.lessons,
    required this.relatedCourses,
  });

  factory CourseDetail.fromJson(Map<String, dynamic> json) {
    return CourseDetail(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      institute: json['institute'] ?? '',
      price: json['price'] ?? 0,
      currency: json['currency'] ?? 'USD',
      enrolledStudents: json['enrolledStudents'] ?? 0,
      rating: (json['rating'] ?? 0).toDouble(),
      lectures: json['lectures'] ?? 0,
      duration: json['duration'] ?? '',
      certification: json['certification'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      previewVideo: json['previewVideo'] ?? '',
      description: json['description'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      instructor: Instructor.fromJson(json['instructor'] ?? {}),
      lessons: (json['lessons'] as List?)
          ?.map((lesson) => Lesson.fromJson(lesson))
          .toList() ??
          [],
      relatedCourses: (json['relatedCourses'] as List?)
          ?.map((course) => Course.fromJson(course))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'institute': institute,
      'price': price,
      'currency': currency,
      'enrolledStudents': enrolledStudents,
      'rating': rating,
      'lectures': lectures,
      'duration': duration,
      'certification': certification,
      'thumbnail': thumbnail,
      'previewVideo': previewVideo,
      'description': description,
      'skills': skills,
      'instructor': instructor.toJson(),
      'lessons': lessons.map((lesson) => lesson.toJson()).toList(),
      'relatedCourses': relatedCourses.map((course) => course.toJson()).toList(),
    };
  }
}