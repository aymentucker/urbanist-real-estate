import 'package:flutter/material.dart';

class PropertyModel {
  const PropertyModel({
    required this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.beds,
    required this.baths,
    required this.sqft,
    required this.imageUrl,
    required this.type,
    required this.status,
    required this.mapPosition,
    this.isPromoted = false,
  });

  final String id;
  final String title;
  final String location;
  final double price;
  final int beds;
  final int baths;
  final int sqft;
  final String imageUrl;
  final PropertyType type;
  final PropertyStatus status;
  final Offset mapPosition;
  final bool isPromoted;
}

enum PropertyType {
  house,
  condo,
  townhome,
  multiFamily,
  mobile,
  farm,
  land,
  coOp,
  condop,
}

enum PropertyStatus { forSale, forRent, pending }

extension PropertyTypeX on PropertyType {
  String get label {
    switch (this) {
      case PropertyType.house:
        return 'House';
      case PropertyType.condo:
        return 'Condo';
      case PropertyType.townhome:
        return 'Townhome';
      case PropertyType.multiFamily:
        return 'Multi family';
      case PropertyType.mobile:
        return 'Mobile';
      case PropertyType.farm:
        return 'Farm';
      case PropertyType.land:
        return 'Land';
      case PropertyType.coOp:
        return 'Co-op';
      case PropertyType.condop:
        return 'Condop';
    }
  }
}

extension PropertyStatusX on PropertyStatus {
  String get label {
    switch (this) {
      case PropertyStatus.forSale:
        return 'For Sale';
      case PropertyStatus.forRent:
        return 'For Rent';
      case PropertyStatus.pending:
        return 'Pending';
    }
  }
}
