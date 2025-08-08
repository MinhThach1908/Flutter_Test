const String STRAPI_BASE_URL = "http://10.0.2.2:1337";

class Place {
  final String imageUrl;
  final String name;
  final double rating;

  Place({
    required this.imageUrl,
    required this.name,
    required this.rating,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    final imageUrlObject = json['imageUrl'];
    final imageUrlPath = imageUrlObject['formats']?['medium']?['url'] ?? imageUrlObject['url'];

    final fullImageUrl = STRAPI_BASE_URL + imageUrlPath;

    return Place(
      name: json['name'],
      rating: (json['rating'] as num).toDouble(),
      imageUrl: fullImageUrl,
    );
  }
}