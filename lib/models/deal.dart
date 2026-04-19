class Deal {
  final String title;
  final String salePrice;
  final String normalPrice;
  final String savings;
  final String thumb;
  final String dealID;
  final String? steamAppID;
  final int? priority;
  final String? steamRatingPercent;
  final String? steamRatingText;
  final String? metacriticScore;
  final String? dealRating;

  Deal({
    required this.title,
    required this.salePrice,
    required this.normalPrice,
    required this.savings,

    required this.thumb,
    required this.dealID,
    this.steamAppID,
    this.priority,
    this.steamRatingPercent,
    this.steamRatingText,
    this.metacriticScore,
    this.dealRating,
  });

  factory Deal.fromJson(Map<String, dynamic> json) {
    return Deal(
      title: json['title'] ?? '',
      salePrice: json['salePrice'] ?? '0.00',
      normalPrice: json['normalPrice'] ?? '0.00',
      savings: json['savings'] ?? '0.0',
      thumb: json['thumb'] ?? '',
      dealID: json['dealID'] ?? '',
      steamAppID: json['steamAppID'],
      priority: json['priority'],
      steamRatingPercent: json['steamRatingPercent'],
      steamRatingText: json['steamRatingText'],
      metacriticScore: json['metacriticScore'],
      dealRating: json['dealRating'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'salePrice': salePrice,
      'normalPrice': normalPrice,
      'savings': savings,
      'thumb': thumb,
      'dealID': dealID,
      'steamAppID': steamAppID,
      'priority': priority,
      'steamRatingPercent': steamRatingPercent,
      'steamRatingText': steamRatingText,
      'metacriticScore': metacriticScore,
      'dealRating': dealRating,
    };
  }

  Deal copyWith({
    int? priority,
    String? steamRatingPercent,
    String? steamRatingText,
    String? metacriticScore,
    String? dealRating,
  }) {
    return Deal(
      title: title,
      salePrice: salePrice,
      normalPrice: normalPrice,
      savings: savings,
      thumb: thumb,
      dealID: dealID,
      steamAppID: steamAppID,
      priority: priority ?? this.priority,
      steamRatingPercent: steamRatingPercent ?? this.steamRatingPercent,
      steamRatingText: steamRatingText ?? this.steamRatingText,
      metacriticScore: metacriticScore ?? this.metacriticScore,
      dealRating: dealRating ?? this.dealRating,
    );
  }
}
