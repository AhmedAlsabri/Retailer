class RetailerModel {
  int idRetrail;
  String address;
  String phone;
  String nametrading;
  String infocard;
  String contracttrading;
  String userId;
  String fullname;
  String email;

  RetailerModel({
    required this.idRetrail,
    required this.address,
    required this.phone,
    required this.nametrading,
    required this.infocard,
    required this.contracttrading,
    required this.userId,
    required this.fullname,
    required this.email,
  });

  // دالة لتحويل مسار infocard إلى URL صالح
  String get fullInfocardUrl {
    const String baseUrl = 'http://localhost:5243/';
    return infocard.replaceAll('\\', '/').startsWith('images/')
        ? '$baseUrl${infocard.replaceAll('\\', '/')}'
        : infocard;
  }

  // دالة لتحويل مسار contracttrading إلى URL صالح
  String get fullContractTradingUrl {
    const String baseUrl = 'http://localhost:5243/';
    return contracttrading.replaceAll('\\', '/').startsWith('images/')
        ? '$baseUrl${contracttrading.replaceAll('\\', '/')}'
        : contracttrading;
  }

  factory RetailerModel.fromJson(Map<String, dynamic> json) => RetailerModel(
        idRetrail: json['idRetrail'] ?? 0,
        address: json['address'] ?? "",
        phone: json['phone'] ?? "",
        nametrading: json['nametrading'] ?? "",
        infocard: json['infocard'] ?? "",
        contracttrading: json['contracttrading'] ?? "",
        userId: json['userId'] ?? "",
        fullname: json['fullname'] ?? "",
        email: json['email'] ?? "",
      );

  Map<String, dynamic> toJson() => {
        'idRetrail': idRetrail,
        'address': address,
        'phone': phone,
        'nametrading': nametrading,
        'infocard': infocard,
        'contracttrading': contracttrading,
        'userId': userId,
        'fullname': fullname,
        'email': email,
      };
}
