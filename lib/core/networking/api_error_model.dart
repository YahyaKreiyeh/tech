class ApiErrorModel {
  final int? status;
  final String title;
  final String? description;

  const ApiErrorModel({this.status, required this.title, this.description});

  String get messageOrDefault {
    if (description != null && description!.trim().isNotEmpty) {
      return description!.trim();
    }
    return title;
  }
}
