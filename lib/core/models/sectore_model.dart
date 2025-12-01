class sectorModel {
  final int idSector;
  String name;
  String img;

  sectorModel({
    required this.idSector,
    required this.name,
     required this.img,

  });
   // إضافة دالة لتحويل المسار المحلي إلى URL صالح
  
  factory sectorModel.fromJson(Map<String, dynamic> json) => sectorModel(
    idSector: json['idSector'],
    name: json['name'],
    img: json['img'],

   
  );

  Map<String, dynamic> toJson() => {
    'idSector': idSector,
    'name': name,
   'img': img,
  };
}

