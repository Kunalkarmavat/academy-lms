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
