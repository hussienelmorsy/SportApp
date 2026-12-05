import 'dart:convert';
import 'package:sports_app/Genral/Data/Models/get_League_Model.dart';
import 'package:http/http.dart' as http;

class GetLeagueRepo {
  // Pass the key at build time:
  // flutter run --dart-define=ALLSPORTS_API_KEY=your_key
  static const String _apiKey = String.fromEnvironment('ALLSPORTS_API_KEY');

  Future<LeagueModel?> getLeague() async {
    try {
      var response = await http.get(Uri.parse(
          "https://apiv2.allsportsapi.com/football/?met=Leagues&APIkey=$_apiKey"));
      var decodedResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        var myResponse = LeagueModel.fromJson(decodedResponse);

        return myResponse;
      } else {
        return null;
      }
    } catch (error) {
      return null;
    }
  }
}
