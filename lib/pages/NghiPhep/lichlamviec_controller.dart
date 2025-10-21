import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<dynamic>> fetchCaNghi(
    String ma, List<String> ngayNghiChiTiet) async {
  print('Số lượng ngày nghỉ chi tiết: ${ngayNghiChiTiet.length}');
  print('Danh sách ngày nghỉ chi tiết: $ngayNghiChiTiet');

  final queryParameters = [
    'Ma=$ma',
    ...ngayNghiChiTiet.map((ngay) => 'NgayNghiChiTiet=$ngay'),
  ].join('&');

  final String url =
      'https://apihrm.pmcweb.vn/api/NghiPhep/DanhSachCaNghi?$queryParameters';

  print('URL gửi đến API: $url');

  try {
    final response = await http.get(Uri.parse(url), headers: {'accept': '*/*'});
    if (response.statusCode == 200) {
      print('Response: ${response.body}');
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Errorcc: $e');
  }
}



// Future<List<dynamic>> fetchCaNghiForMultipleDays(
//     String ma, List<String> ngayNghiChiTiet) async {
//   List<dynamic> allResults = []; 

//   for (String ngay in ngayNghiChiTiet) {
//     try {
//       var result = await fetchCaNghi(ma, [ngay]);
//       allResults.add(result); 
//     } catch (e) {
//       print('Error when fetching data for $ngay: $e');
//     }
//   }

//   return allResults; 
// }
