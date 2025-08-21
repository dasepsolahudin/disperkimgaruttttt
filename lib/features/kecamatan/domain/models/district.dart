class District {
  final String id;
  final String name;
  final int population;
  final int totalHouses;
  final int rutilahu;
  final int complaints;
  final int resolved;
  final String area;
  final int villages;
  final String status;
  final String lastUpdate;
  final Coordinates coordinates;
  final Demographics demographics;
  final Housing housing;

  District({
    required this.id,
    required this.name,
    required this.population,
    required this.totalHouses,
    required this.rutilahu,
    required this.complaints,
    required this.resolved,
    required this.area,
    required this.villages,
    required this.status,
    required this.lastUpdate,
    required this.coordinates,
    required this.demographics,
    required this.housing,
  });
}

class Coordinates {
  final double lat;
  final double lng;

  Coordinates({required this.lat, required this.lng});
}

class Demographics {
  final int families;
  final int averageIncome;
  final double povertyRate;
  final double literacyRate;

  Demographics({
    required this.families,
    required this.averageIncome,
    required this.povertyRate,
    required this.literacyRate,
  });
}

class Housing {
  final int permanent;
  final int semiPermanent;
  final int nonPermanent;
  final int needsRepair;
  final int goodCondition;

  Housing({
    required this.permanent,
    required this.semiPermanent,
    required this.nonPermanent,
    required this.needsRepair,
    required this.goodCondition,
  });
}
