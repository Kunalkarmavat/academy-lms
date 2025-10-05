class MockCourses {
  static final List<Map<String, dynamic>> topCourses = [
    {
      "id": 101,
      "title": "Complete Flutter Development Course",
      "thumbnail": "https://picsum.photos/300/200?random=101",
      "preview": "https://example.com/preview/flutter.mp4",
      "price": 1999,
      "price_cart": 1899,
      "is_paid": true,
      "instructor_name": "John Doe",
      "instructor_image": "https://example.com/images/john.jpg",
      "total_reviews": 2543,
      "average_rating": 4.8,
      "total_enrollment": 12000,
      "shareable_link": "https://example.com/flutter-course",
      // Additional fields like requirements/outcomes simplified:
      "includes": ["60 hours on-demand video", "Full lifetime access", "Certificate of completion"],
      "requirements": ["Basic knowledge of programming", "PC or Mac for development"],
      "outcomes": ["Build Flutter apps", "Understand Dart language", "Publish to app stores"],
      "is_wishlisted": false,
      "is_cart": false,
      "is_purchased": false,
      "sections": [
        {
          "id": 1,
          "completed_lesson_number": 2,
          "title": "Introduction",
          "total_duration": "30 mins",
          "lesson_counter_starts": 1,
          "lesson_counter_ends": 5,
          "lessons": [
            {
              "id": 1011,
              "title": "Welcome to the Course",
              "duration": "5 mins",
              "lesson_type": "video",
              "is_free": true,
              "video_url": "https://example.com/videos/welcome.mp4",
              "summary": "Introduction to the course",
              "attachment_type": null,
              "attachment": null,
              "attachment_url": null,
              "is_completed": "false",
              "video_url_web": "https://example.com/videos/welcome_web.mp4",
              "video_type_web": "mp4",
              "vimeo_video_id": null
            },
            // Add more lessons as needed
          ]
        },
        // Add more sections as needed
      ]
    },
    // Add more courses as needed
  ];
}
class Course {
  int? id;
  String? title;
  String? thumbnail;
  String? preview;
  String? price;
  int? isPaid;
  String? instructor;
  String? instructorImage;
  dynamic total_reviews; // can be int, double or string
  dynamic average_rating; // can be int, double or string
  dynamic price_cart; // can be int, double or string
  int? numberOfEnrollment;
  String? shareableLink;

  Course({
    this.id,
    this.title,
    this.thumbnail,
    this.preview,
    this.price,
    this.isPaid,
    this.instructor,
    this.instructorImage,
    this.total_reviews,
    this.average_rating,
    this.price_cart,
    this.numberOfEnrollment,
    this.shareableLink,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
      title: json['title']?.toString(),
      thumbnail: json['thumbnail']?.toString(),
      preview: json['preview']?.toString(),
      price: json['price']?.toString(),
      isPaid: json['is_paid'] is int ? json['is_paid'] : int.tryParse(json['is_paid']?.toString() ?? ''),
      instructor: json['instructor_name']?.toString(),
      instructorImage: json['instructor_image']?.toString(),
      total_reviews: json['total_reviews'], // keep dynamic, handle in UI if needed
      average_rating: json['average_rating'], // same here
      price_cart: json['price_cart'],
      numberOfEnrollment: json['total_enrollment'] is int
          ? json['total_enrollment']
          : int.tryParse(json['total_enrollment']?.toString() ?? ''),
      shareableLink: json['shareable_link']?.toString(),
    );
  }
}
