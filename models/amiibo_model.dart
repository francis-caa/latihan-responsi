class Amiibo {
  final String name;
  final String gameSeries;
  final String image;
  final String head;
  final String tail;
  final String type;
  final String character;
  final String amiiboSeries;
  final String releaseAu;
  final String releaseEu;
  final String releaseJp;
  final String releaseNa;

  Amiibo({
    required this.name,
    required this.gameSeries,
    required this.image,
    required this.head,
    required this.tail,
    required this.type,
    required this.character,
    required this.amiiboSeries,
    required this.releaseAu,
    required this.releaseEu,
    required this.releaseJp,
    required this.releaseNa,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      name: json['name'] ?? '-',
      gameSeries: json['gameSeries'] ?? '-',
      image: json['image'] ?? '-',
      head: json['head'] ?? '-',
      tail: json['tail'] ?? '-',
      type: json['type'] ?? '-',
      character: json['character'] ?? '-',
      amiiboSeries: json['amiiboSeries'] ?? '-',
      releaseAu: json['release']?['au'] ?? '-',
      releaseEu: json['release']?['eu'] ?? '-',
      releaseJp: json['release']?['jp'] ?? '-',
      releaseNa: json['release']?['na'] ?? '-',
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'gameSeries': gameSeries,
        'image': image,
        'head': head,
        'tail': tail,
        'type': type,
        'character': character,
        'amiiboSeries': amiiboSeries,
        'release': {
          'au': releaseAu,
          'eu': releaseEu,
          'jp': releaseJp,
          'na': releaseNa,
        }
      };
}
