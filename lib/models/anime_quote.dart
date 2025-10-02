class AnimeQuote {
  final String content;
  final String animeName;
  final String characterName;

  AnimeQuote({
    required this.content,
    required this.animeName,
    required this.characterName,
  });

  factory AnimeQuote.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return AnimeQuote(
      content: data['content'] ?? '',
      animeName: data['anime']['name'] ?? '',
      characterName: data['character']['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'content': content,
      'animeName': animeName,
      'characterName': characterName,
    };
  }

  @override
  String toString() {
    return '"$content" - $characterName ($animeName)';
  }
}