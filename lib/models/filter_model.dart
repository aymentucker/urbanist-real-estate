class FilterModel {
  const FilterModel({
    this.sortBy = 'Relevance',
    this.minBeds,
    this.maxBeds,
    this.minBaths,
    this.maxBaths,
    this.minPrice = 24000,
    this.maxPrice = 48000,
    this.propertyType = 'House',
    this.forSale = true,
    this.forRent = false,
    this.pending = false,
  });

  final String sortBy;
  final int? minBeds;
  final int? maxBeds;
  final int? minBaths;
  final int? maxBaths;
  final double minPrice;
  final double maxPrice;
  final String propertyType;
  final bool forSale;
  final bool forRent;
  final bool pending;

  FilterModel copyWith({
    String? sortBy,
    int? minBeds,
    int? maxBeds,
    int? minBaths,
    int? maxBaths,
    double? minPrice,
    double? maxPrice,
    String? propertyType,
    bool? forSale,
    bool? forRent,
    bool? pending,
  }) {
    return FilterModel(
      sortBy: sortBy ?? this.sortBy,
      minBeds: minBeds ?? this.minBeds,
      maxBeds: maxBeds ?? this.maxBeds,
      minBaths: minBaths ?? this.minBaths,
      maxBaths: maxBaths ?? this.maxBaths,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      propertyType: propertyType ?? this.propertyType,
      forSale: forSale ?? this.forSale,
      forRent: forRent ?? this.forRent,
      pending: pending ?? this.pending,
    );
  }
}
