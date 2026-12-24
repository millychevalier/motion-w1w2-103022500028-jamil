class FavoriteItem {
  final String name;
  final String category;
  final double rating;
  final String image;
  final String? description;

  FavoriteItem({
    required this.name,
    required this.category,
    required this.rating,
    required this.image,
    this.description,
  });
}