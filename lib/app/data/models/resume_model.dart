class ResumeModel {
  final String id;
  final String fileName;
  final String textContent;
  final DateTime uploadDate;

  ResumeModel({
    required this.id,
    required this.fileName,
    required this.textContent,
    required this.uploadDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fileName': fileName,
      'textContent': textContent,
      'uploadDate': uploadDate.toIso8601String(),
    };
  }

  factory ResumeModel.fromJson(Map<String, dynamic> json) {
    return ResumeModel(
      id: json['id'],
      fileName: json['fileName'],
      textContent: json['textContent'],
      uploadDate: DateTime.parse(json['uploadDate']),
    );
  }
}
