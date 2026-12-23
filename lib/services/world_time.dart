import 'package:http/http.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

class WorldTime {

  String location; //location name for the ui
  String time=''; //the time in that location
  String date=''; //the date in that location
  String utcOffset='';
  String timeDifference = '';
  String flag; //url to an asset flag icon
  String url; //location url for api endpoint
  late bool isDaytime; //true or false if daytime or not
  late DateTime currTime; //stores the current date and time of the selected location

  WorldTime({required this.location, required this.flag, required this.url});

  Future <void> getTime() async{

    //make the request
    Response response = await get(Uri.parse('https://timeapi.io/api/TimeZone/zone?timeZone=$url')).timeout(Duration(seconds: 30));

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch time');
    }

    Map data = jsonDecode(response.body);

    int offsetSeconds = data['currentUtcOffset']['seconds'];
    String sign = offsetSeconds >=0 ? '+' : '-';
    int hours = offsetSeconds.abs() ~/ 3600;
    int minutes = (offsetSeconds.abs() % 3600) ~/60;
    utcOffset = 'UTC$sign${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}';

    int localOffset = DateTime.now().timeZoneOffset.inMinutes;
    int difference = (offsetSeconds ~/ 60) - localOffset;
    int diffHours = difference.abs() ~/ 60;
    int diffMinutes = difference.abs() % 60;

    if (difference == 0) {
      timeDifference = 'Same time as you';
    }else if (difference > 0) {
      timeDifference = '${diffHours}h ${diffMinutes}m ahead of you';
    }else {
      timeDifference = '${diffHours}h ${diffMinutes}m behind you';
    }

    //get properties from data
    String datetime = data['currentLocalTime'];

    //create DateTime object
    DateTime now = DateTime.parse(datetime);

    //store the fetched time for the live clock
    currTime = now;

    date = DateFormat('EEEE, d MMMM').format(now);

    //set the time property
    isDaytime = now.hour > 6 && now.hour < 20 ? true : false;
    time = DateFormat.jm().format(now);


  }
}


