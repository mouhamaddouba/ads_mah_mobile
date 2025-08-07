enum AppDocsTypesEnum {
  pdf(
    extension: 'pdf',
  ),
  doc(
    extension: 'doc',
  ),
  word(
    extension: 'docx',
  ),
  ppt(
    extension: 'ppt',
  ),
  pptx(
    extension: 'pptx',
  ),
  xls(
    extension: 'xls',
  ),
  excel(
    extension: 'xlsx',
  ),
  txt(
    extension: 'txt',
  ),
  ;

  final String extension;

  const AppDocsTypesEnum({
    required this.extension,
  });

  static List<String> get extensions => AppDocsTypesEnum.values
      .map(
        (element) => element.extension,
      )
      .toList();
}
