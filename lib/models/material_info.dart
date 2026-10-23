class MaterialInfo {
  const MaterialInfo({
    required this.slug,
    required this.title,
    required this.shortTitle,
    required this.description,
    required this.apiMaterial,
    required this.encyclopedia,
  });

  final String slug;
  final String title;
  final String shortTitle;
  final String description;
  final String apiMaterial;
  final MaterialEncyclopedia encyclopedia;
}

class MaterialEncyclopedia {
  const MaterialEncyclopedia({
    required this.what,
    required this.howToRecognize,
    required this.recyclable,
    required this.degradation,
    required this.howToRecycle,
    required this.whatIsMade,
  });

  final String what;
  final String howToRecognize;
  final String recyclable;
  final String degradation;
  final String howToRecycle;
  final String whatIsMade;
}
