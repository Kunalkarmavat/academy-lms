import 'package:flutter/foundation.dart';

class Category {
  final int? id;
  final String? title;
  final String? thumbnail;
  final int? numberOfCourses;
  final int? numberOfSubCategories;

  Category({
    @required this.id,
    @required this.title,
    @required this.thumbnail,
    @required this.numberOfCourses,
    @required this.numberOfSubCategories,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] is int 
          ? json['id'] 
          : int.tryParse(json['id'].toString()),
      title: json['title']?.toString(),
      thumbnail: json['thumbnail']?.toString(),
      numberOfCourses: json['number_of_courses'] is int 
          ? json['number_of_courses'] 
          : int.tryParse(json['number_of_courses']?.toString() ?? ''),
      numberOfSubCategories: json['number_of_sub_categories'] is int 
          ? json['number_of_sub_categories'] 
          : int.tryParse(json['number_of_sub_categories']?.toString() ?? ''),
    );
  }
}
