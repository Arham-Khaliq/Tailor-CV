class JobDescriptionModel {
  final String id;
  final String roleTitle;
  final String descriptionText;
  final List<String> requiredSkills;

  JobDescriptionModel({
    required this.id,
    required this.roleTitle,
    required this.descriptionText,
    this.requiredSkills = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'roleTitle': roleTitle,
      'descriptionText': descriptionText,
      'requiredSkills': requiredSkills,
    };
  }

  factory JobDescriptionModel.fromJson(Map<String, dynamic> json) {
    return JobDescriptionModel(
      id: json['id'],
      roleTitle: json['roleTitle'],
      descriptionText: json['descriptionText'],
      requiredSkills: List<String>.from(json['requiredSkills']),
    );
  }
}
