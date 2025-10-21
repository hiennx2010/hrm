class DangKyNghiDetail {
  int? id;
  String? nhanSu;
  String? ngay;
  double? soLuong;
  String? caNghi;

  DangKyNghiDetail(
      {this.id, this.nhanSu, this.ngay, this.soLuong, this.caNghi});

  DangKyNghiDetail.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    nhanSu = json["nhanSu"];
    ngay = json["ngay"];
    soLuong = json["soLuong"];
    caNghi = json["caNghi"];
  }

  static List<DangKyNghiDetail> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => DangKyNghiDetail.fromJson(json)).toList();
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "nhanSu": nhanSu,
      "ngay": ngay,
      "soLuong": soLuong,
      "caNghi": caNghi,
    };
  }
}
