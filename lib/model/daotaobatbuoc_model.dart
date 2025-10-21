class DaoTaoBatBuoc {
  List<Data>? data;
  int? pageSize;
  int? pageIndex;
  int? totalRecords;
  int? totalPages;

  DaoTaoBatBuoc(
      {this.data,
      this.pageSize,
      this.pageIndex,
      this.totalRecords,
      this.totalPages});

  DaoTaoBatBuoc.fromJson(Map<String, dynamic> json) {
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
  String? ma;
  String? ten;
  String? donVi;
  String? phongBan;
  String? toCongTac;
  String? chucDanh;
  dynamic tendv;
  dynamic tencd;
  dynamic tenpb;
  dynamic tentct;
  String? tuNgay;
  String? denNgay;
  int? tinhTrang;
  int? sotv;
  String? tenTinhTrang;
  dynamic idtb;

  Data(
      {this.id,
      this.ma,
      this.ten,
      this.donVi,
      this.phongBan,
      this.toCongTac,
      this.chucDanh,
      this.tendv,
      this.tencd,
      this.tenpb,
      this.tentct,
      this.tuNgay,
      this.denNgay,
      this.tinhTrang,
      this.sotv,
      this.tenTinhTrang,
      this.idtb});

  Data.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    ma = json["ma"];
    ten = json["ten"];
    donVi = json["donVi"];
    phongBan = json["phongBan"];
    toCongTac = json["toCongTac"];
    chucDanh = json["chucDanh"];
    tendv = json["tendv"];
    tencd = json["tencd"];
    tenpb = json["tenpb"];
    tentct = json["tentct"];
    tuNgay = json["tuNgay"];
    denNgay = json["denNgay"];
    tinhTrang = json["tinhTrang"];
    sotv = json["sotv"];
    tenTinhTrang = json["tenTinhTrang"];
    idtb = json["idtb"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["ma"] = ma;
    _data["ten"] = ten;
    _data["donVi"] = donVi;
    _data["phongBan"] = phongBan;
    _data["toCongTac"] = toCongTac;
    _data["chucDanh"] = chucDanh;
    _data["tendv"] = tendv;
    _data["tencd"] = tencd;
    _data["tenpb"] = tenpb;
    _data["tentct"] = tentct;
    _data["tuNgay"] = tuNgay;
    _data["denNgay"] = denNgay;
    _data["tinhTrang"] = tinhTrang;
    _data["sotv"] = sotv;
    _data["tenTinhTrang"] = tenTinhTrang;
    _data["idtb"] = idtb;
    return _data;
  }
}
