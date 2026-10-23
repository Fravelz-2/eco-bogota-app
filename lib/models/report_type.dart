enum ReportType {
  illegalDump('Basurero ilegal'),
  fullContainer('Contenedor lleno'),
  hazardousWaste('Residuos peligrosos'),
  other('Otro');

  const ReportType(this.label);
  final String label;
}
