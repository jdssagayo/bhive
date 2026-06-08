class University {
  final String id;
  final String name;
  final String shortName;

  const University({
    required this.id,
    required this.name,
    required this.shortName,
  });
}

class UniversityData {
  static const List<University> allUniversities = [
    University(id: 'uc', name: 'University of the Cordilleras', shortName: 'UC'),
    University(id: 'slu', name: 'Saint Louis University', shortName: 'SLU'),
    University(id: 'upb', name: 'University of the Philippines Baguio', shortName: 'UP Baguio'),
    University(id: 'ub', name: 'University of Baguio', shortName: 'UB'),
    University(id: 'bcu', name: 'Baguio Central University', shortName: 'BCU'),
  ];

  /// Retrieves a University object by its ID. Returns null if not found.
  static University? getById(String id) {
    try {
      return allUniversities.firstWhere((u) => u.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<String> get names => allUniversities.map((u) => u.name).toList();
}