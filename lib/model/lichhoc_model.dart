class LichHoc {
  List<Data>? data;
  int? pageSize;
  int? pageIndex;
  int? totalRecords;
  int? totalPages;

  LichHoc(
      {this.data,
      this.pageSize,
      this.pageIndex,
      this.totalRecords,
      this.totalPages});

  LichHoc.fromJson(Map<String, dynamic> json) {
    data = json["data"] == null
        ? null
        : (json["data"] as List).map((e) => Data.fromJson(e)).toList();
    pageSize = json["pageSize"];
    pageIndex = json["pageIndex"];
    totalRecords = json["totalRecords"];
    totalPages = json["totalPages"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if (data != null) {
      _data["data"] = data?.map((e) => e.toJson()).toList();
    }
    _data["pageSize"] = pageSize;
    _data["pageIndex"] = pageIndex;
    _data["totalRecords"] = totalRecords;
    _data["totalPages"] = totalPages;
    return _data;
  }
}

class Data {
  int? id;
  String? ngay;
  String? thoiGian;
  String? moTa;
  String? taiLieu;
  String? tinhTrang;

  Data(
      {this.id,
      this.ngay,
      this.thoiGian,
      this.moTa,
      this.taiLieu,
      this.tinhTrang});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    ngay = json["ngay"];
    thoiGian = json["thoiGian"];
    moTa = json["moTa"];
    taiLieu = json["taiLieu"];
    tinhTrang = json["tinhTrang"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["ngay"] = ngay;
    _data["thoiGian"] = thoiGian;
    _data["moTa"] = moTa;
    _data["taiLieu"] = taiLieu;
    _data["tinhTrang"] = tinhTrang;
    return _data;
  }
}
