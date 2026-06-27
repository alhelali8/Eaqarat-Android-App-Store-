class ChatUserModel{
  final int id;
   String name;
   String image;

   ChatUserModel({
    required this.id,
    required this.name,
    required this.image,
  });
  factory ChatUserModel.fromMap(Map<String, dynamic> map) {
    return ChatUserModel(
      id: map['id'],
      name: map['name'] ,
      image: map['img'],
    );
  }
}