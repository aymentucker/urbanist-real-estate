import 'package:flutter/material.dart';

import '../models/filter_model.dart';
import '../models/property_model.dart';
import '../models/recent_search_model.dart';

class PropertyProvider extends ChangeNotifier {
  FilterModel _filter = const FilterModel();
  String? _selectedMapPropertyId;

  FilterModel get filter => _filter;
  String? get selectedMapPropertyId => _selectedMapPropertyId;

  final List<PropertyModel> _properties = const [
    PropertyModel(
      id: 'p1',
      title: 'Whispering Pines House',
      location: 'Brooklyn, NY 11209',
      price: 25000,
      beds: 6,
      baths: 5,
      sqft: 2660,
      type: PropertyType.house,
      status: PropertyStatus.forSale,
      mapPosition: Offset(.49, .46),
      isPromoted: true,
      imageUrl: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?q=80&w=1600&auto=format&fit=crop',
    ),
    PropertyModel(
      id: 'p2',
      title: 'Sunset Ridge Villa',
      location: 'Sheepshead Bay, Brooklyn',
      price: 18500,
      beds: 5,
      baths: 4,
      sqft: 2410,
      type: PropertyType.house,
      status: PropertyStatus.forSale,
      mapPosition: Offset(.79, .37),
      imageUrl: 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?q=80&w=1600&auto=format&fit=crop',
    ),
    PropertyModel(
      id: 'p3',
      title: 'Talmudical Institute Oasis',
      location: 'New York, NY',
      price: 12900,
      beds: 3,
      baths: 2,
      sqft: 1620,
      type: PropertyType.condo,
      status: PropertyStatus.forRent,
      mapPosition: Offset(.25, .26),
      imageUrl: 'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?q=80&w=1600&auto=format&fit=crop',
    ),
    PropertyModel(
      id: 'p4',
      title: 'Green Park Townhome',
      location: 'Brooklyn Heights, NY',
      price: 10000,
      beds: 4,
      baths: 3,
      sqft: 1900,
      type: PropertyType.townhome,
      status: PropertyStatus.pending,
      mapPosition: Offset(.58, .31),
      imageUrl: 'https://images.unsplash.com/photo-1605276374104-dee2a0ed3cd6?q=80&w=1600&auto=format&fit=crop',
    ),
    PropertyModel(
      id: 'p5',
      title: 'Modern Lake Residence',
      location: 'Bay Ridge, Brooklyn',
      price: 1075000,
      beds: 6,
      baths: 5,
      sqft: 2660,
      type: PropertyType.house,
      status: PropertyStatus.forSale,
      mapPosition: Offset(.41, .76),
      isPromoted: true,
      imageUrl: 'https://images.unsplash.com/photo-1600607688969-a5bfcd646154?q=80&w=1600&auto=format&fit=crop',
    ),
    PropertyModel(
      id: 'p6',
      title: 'Ocean Avenue Condo',
      location: 'Ocean Avenue, NY',
      price: 17000,
      beds: 2,
      baths: 2,
      sqft: 1080,
      type: PropertyType.condo,
      status: PropertyStatus.forSale,
      mapPosition: Offset(.69, .65),
      imageUrl: 'https://images.unsplash.com/photo-1600607687644-c7171b42498b?q=80&w=1600&auto=format&fit=crop',
    ),
  ];

  final List<RecentSearchModel> recentSearches = const [
    RecentSearchModel(title: 'Talmudical Institute o...', subtitle: 'Single Family Home'),
    RecentSearchModel(title: 'Sheepshead Bay, Broo...', subtitle: 'House, Condo, Townhome'),
    RecentSearchModel(title: 'Brooklyn, NY 11209', subtitle: 'For sale homes'),
  ];

  List<PropertyModel> get properties => List.unmodifiable(_properties);

  List<PropertyModel> get filteredProperties {
    var result = _properties.where((property) {
      final statusMatches =
          (_filter.forSale && property.status == PropertyStatus.forSale) ||
              (_filter.forRent && property.status == PropertyStatus.forRent) ||
              (_filter.pending && property.status == PropertyStatus.pending);
      final bedsMatches = _filter.minBeds == null || property.beds >= _filter.minBeds!;
      final bathsMatches = _filter.minBaths == null || property.baths >= _filter.minBaths!;
      final typeMatches = property.type.label == _filter.propertyType;
      final priceMatches = property.price >= _filter.minPrice && property.price <= _filter.maxPrice || property.isPromoted;
      return statusMatches && bedsMatches && bathsMatches && typeMatches && priceMatches;
    }).toList();

    switch (_filter.sortBy) {
      case 'Lowest Price':
      case 'Price: Low to high':
        result.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Highest price':
      case 'Price: High to low':
        result.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Largest square foot':
      case 'Largest sqft':
        result.sort((a, b) => b.sqft.compareTo(a.sqft));
        break;
      default:
        result.sort((a, b) => (b.isPromoted ? 1 : 0).compareTo(a.isPromoted ? 1 : 0));
    }

    return result.isEmpty ? _properties : result;
  }

  PropertyModel propertyById(String id) {
    return _properties.firstWhere((property) => property.id == id, orElse: () => _properties.first);
  }

  PropertyModel? get selectedMapProperty {
    final id = _selectedMapPropertyId;
    if (id == null) return null;
    return propertyById(id);
  }

  void selectMapProperty(String? id) {
    _selectedMapPropertyId = id;
    notifyListeners();
  }

  void updateFilter(FilterModel filter) {
    _filter = filter;
    notifyListeners();
  }

  void updateSort(String sortBy) {
    _filter = _filter.copyWith(sortBy: sortBy);
    notifyListeners();
  }

  void updateRooms({int? minBeds, int? minBaths}) {
    _filter = _filter.copyWith(minBeds: minBeds, minBaths: minBaths);
    notifyListeners();
  }

  void updatePriceRange(double min, double max) {
    _filter = _filter.copyWith(minPrice: min, maxPrice: max);
    notifyListeners();
  }

  void updatePropertyType(String propertyType) {
    _filter = _filter.copyWith(propertyType: propertyType);
    notifyListeners();
  }

  void updateSavedFilters({bool? forSale, bool? forRent, bool? pending, String? sortBy}) {
    _filter = _filter.copyWith(
      forSale: forSale,
      forRent: forRent,
      pending: pending,
      sortBy: sortBy,
    );
    notifyListeners();
  }
}
