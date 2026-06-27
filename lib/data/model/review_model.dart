class ReviewModel {
  final int id;
  final double rate;
  final String comment;
  final String user;

  ReviewModel(
      {required this.id,
      required this.rate,
      required this.comment,
      required this.user});

  Map<String, dynamic> toJson() => {
        'id': id,
        'rate': rate,
        'comment': comment,
        'user': user,
      };

  factory ReviewModel.formJson(Map<String, dynamic> map) => ReviewModel(
        id: map['id'],
        rate: double.tryParse(map['rate'].toString()) ?? 0,
        comment: map['comment'],
        user: map['user'],
      );
}
