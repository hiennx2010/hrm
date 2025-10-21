class DeNghiDetail {
  int? id;
  String? xetDuyet;
  String? ngay;
  String? nhanSu;
  String? noiDung;
  dynamic soTien;
  String? thoiGian;
  dynamic lyDo;
  int? tinhTrang;
  dynamic ten;
  dynamic soDeNghi;
  dynamic caLamViec;
  dynamic loai;

  DeNghiDetail(
      {this.id,
      this.xetDuyet,
      this.ngay,
      this.nhanSu,
      this.noiDung,
      this.soTien,
      this.thoiGian,
      this.lyDo,
      this.tinhTrang,
      this.ten,
      this.soDeNghi,
      this.caLamViec,
      this.loai});

  DeNghiDetail.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    xetDuyet = json["xetDuyet"];
    ngay = json["ngay"];
    nhanSu = json["nhanSu"];
    noiDung = json["noiDung"];
    soTien = json["soTien"];
    thoiGian = json["thoiGian"];
    lyDo = json["lyDo"];
    tinhTrang = json["tinhTrang"];
    ten = json["ten"];
    soDeNghi = json["soDeNghi"];
    caLamViec = json["caLamViec"];
    loai = json["loai"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["xetDuyet"] = xetDuyet;
    _data["ngay"] = ngay;
    _data["nhanSu"] = nhanSu;
    _data["noiDung"] = noiDung;
    _data["soTien"] = soTien;
    _data["thoiGian"] = thoiGian;
    _data["lyDo"] = lyDo;
    _data["tinhTrang"] = tinhTrang;
    _data["ten"] = ten;
    _data["soDeNghi"] = soDeNghi;
    _data["caLamViec"] = caLamViec;
    _data["loai"] = loai;
    return _data;
  }
}
