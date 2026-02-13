import 'dart:core';

class SourcesResponse {
  String status;
  List<Sourcee> sources;

  SourcesResponse({
    required this.status,
    required this.sources,
  });

  // From JSON (parse JSON data into object)
  factory SourcesResponse.fromJson(Map<String, dynamic> json) {
    return SourcesResponse(
      status: json['status'] as String? ?? '',
      sources: (json['sources'] as List<dynamic>?)
          ?.map((item) => Sourcee.fromJson(item as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }

  // To JSON (convert object back to JSON map)
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'sources': sources.map((sourcee) => sourcee.toJson()).toList(),
    };
  }
}

class Sourcee {
  String? id;
  String? name;
  String? description; // fixed typo: Discription → description
  String? url;        // fixed naming: URL → url (common convention)

  Sourcee({
    this.id,
    this.name,
    this.description,
    this.url,
  });

  // From JSON
  factory Sourcee.fromJson(Map<String, dynamic> json) {
    return Sourcee(
      id: json['id'] as String?,
      name: json['name'] as String?,
      description: json['description'] as String?,
      url: json['url'] as String?,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'url': url,
    };
  }
}