class Summary {
  Summary({
    required this.titles,
    required this.pageid,
    required this.extract,
    required this.extractHtml,
    required this.lang,
    required this.dir,
    this.url,
    this.description,
  });

  TitlesSet titles;

  /// page ID
  int pageid;

  /// first several sentences of an article in plain text
  String extract;

  /// first several sentences of an article in simple HTML format
  String extractHtml;

  /// Url to the article on Wikipedia
  String? url;

  /// the page language code
  String lang;

  /// the page language direction code
  String dir;

  /// Wikidata description for the page
  String? description;

  /// Returns a new [Summary] instance
  static Summary fromJson(Map<String, Object?> json) {
    return switch(json) {
      {
        'titles': final Map<String, Object?> titles,
        'pageid': final int pageid,
        'extract': final String extract,
        'extract_html': final String extractHtml,
        'lang': final String lang,
        'dir': final String dir,
        'content_urls': {
          'desktop': {'page': final String url},
          'mobile': {'page': String _},
        },
        'description': final String description,
      } => Summary(
        titles: TitlesSet.fromJson(titles),
        pageid: pageid,
        extract: extract,
        extractHtml: extractHtml,
        lang: lang,
        dir: dir,
        url: url,
        description: description,
      ),
      {
        'titles': final Map<String, Object?> titles,
        'pageid': final int pageid,
        'extract': final String extract,
        'extract_html': final String extractHtml,
        'lang': final String lang,
        'dir': final String dir,
        'content_urls': {
          'desktop': {'page': final String url},
          'mobile': {'page': String _},
        },
      } =>
        Summary(
          titles: TitlesSet.fromJson(titles),
          pageid: pageid,
          extract: extract,
          extractHtml: extractHtml,
          lang: lang,
          dir: dir,
          url: url,
        ),
        _ => throw FormatException('Could not deserialize Summary, json=$json'),
    };
  }

  @override
  String toString() =>
    'Summary['
    'titles=$titles, '
    'pageid=$pageid, '
    'extract=$extract, '
    'extractHtml=$extractHtml, '
    'lang=$lang, '
    'dir=$dir, '
    'description=$description'
    ']';
}

class TitlesSet {
  TitlesSet({
    required this.canonical,
    required this.normalized,
    required this.display,
  });

  /// DB key
  String canonical;

  /// normalized title
  String normalized;

  /// title displayed to the user
  String display;

  static TitlesSet fromJson(Map<String, Object?> json) {
    if (json case {
      'canonical': final String canonical,
      'normalized': final String normalized,
      'display': final String display,
    }) {
      return TitlesSet(
        canonical: canonical,
        normalized: normalized,
        display: display,
      );
    }
    throw FormatException('Could not deserialize TitleSet, json=$json');
  }

  @override
  String toString() => 
    'TitlesSet['
    'canonical=$canonical, '
    'normalized=$normalized, '
    'display=$display'
    ']';
}