import 'package:http/http.dart' as http;

class ProjectServices {
  String? apiUrl;

  // construct the class parameter
  ProjectServices(this.apiUrl);

  //NOTE: datatype later
  Future getProjectList(String apiUrl) async {
    String endpoint = '/api/v1/telemetry/docs';

    this.apiUrl = apiUrl;
    var url = Uri.parse(apiUrl + endpoint);

    final res = await http.get(url);
    final status = res.statusCode;
    if (status != 200) throw Exception('http.get error: statusCode= $status');

    // print(res.body);
    print(res.body);

    return status;
  }
}
