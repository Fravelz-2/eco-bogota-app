class WasteResult {
  const WasteResult({
    required this.name,
    required this.materialType,
    required this.isRecyclable,
    required this.bin,
    required this.preparation,
    required this.tip,
  });

  final String name;
  final String materialType;
  final bool isRecyclable;
  final String bin;
  final String preparation;
  final String tip;
}
