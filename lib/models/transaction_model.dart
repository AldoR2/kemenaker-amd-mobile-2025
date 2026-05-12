class TransactionModel {
  String id;
  String title;
  int amount;
  String type;
  String date;
  String? imagePath;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.date,
    this.imagePath,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'type': type,
      'date': date,
      'imagePath': imagePath,
    };
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      title: json['title'],
      amount: json['amount'],
      type: json['type'],
      date: json['date'],
      imagePath: json['imagePath'],
    );
  }
}
