/// Sort options supported on the destination search screen.
enum PlaceSortOption {
  featured('Featured'),
  ratingDesc('Top Rated'),
  priceAsc('Lowest Price'),
  nameAsc('A-Z');

  final String label;
  const PlaceSortOption(this.label);
}
