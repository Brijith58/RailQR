import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:logger/logger.dart';

class ApiService {
  static final _logger = Logger();

  static Future<void> uploadFile(String filePath) async {
   var uri = Uri.parse('http://192.168.x.x:5000/api/upload'); // replace with your PC IP
    var request = http.MultipartRequest('POST', uri);

    request.files.add(await http.MultipartFile.fromPath('file', filePath));
    var response = await request.send();

    if (response.statusCode == 200) {
      var respStr = await response.stream.bytesToString();
      _logger.i(jsonDecode(respStr)); // info level
    } else {
      _logger.e('Error: ${response.statusCode}'); // error level
    }
  }
}
