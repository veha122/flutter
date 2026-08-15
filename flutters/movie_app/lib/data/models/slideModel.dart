class SlideModel {
  final int id;
  final String image;
  final String title;
  final String description;

  SlideModel({
    required this.id,
    required this.image,
    required this.title,
    required this.description,
  });

  // from JSON (API → Flutter)
  factory SlideModel.fromJson(Map<String, dynamic> json) {
    return SlideModel(
      id: json['id'],
      image: json['image'],
      title: json['title'],
      description: json['description'],
    );
  }

  // to JSON (Flutter → API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'title': title,
      'description': description,
    };
  }
}