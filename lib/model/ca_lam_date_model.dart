class CaLamDate {
  String? ma;
  String? ten;
  String? ngay;

  CaLamDate({this.ma, this.ten, this.ngay});

  CaLamDate.fromJson(Map<String, dynamic> json) {
    ma = json["ma"];
    ten = json["ten"];
    ngay = json["ngay"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["ma"] = ma;
    _data["ten"] = ten;
    _data["ngay"] = ngay;
    return _data;
  }
}
