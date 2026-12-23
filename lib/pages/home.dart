import 'package:material_ui/material_ui.dart';
import 'dart:async'; //gives access to timer
import 'package:intl/intl.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  Map data={};
  Timer? timer; //timer used to update the clock every second

  @override
  void initState() {
    super.initState();
  }

  //start the live clock
  void startClock() {
    timer?.cancel(); //stops any previous timer

    DateTime initialTime = data['currTime'];
    Stopwatch elapsed = Stopwatch()..start(); //measures how much time has passed since the start of the clock

    timer = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() {
        DateTime now = initialTime.add(elapsed.elapsed);

        data['time'] = DateFormat.jm().format(now);
        data['date'] = DateFormat('EEEE, d MMMM').format(now);
        data['isDaytime'] = now.hour > 6 && now.hour < 20;
      });
    });
  }

  //stop the timer when the screen is removed
  @override
  void dispose(){
    timer?.cancel();
    super.dispose();
  }

  Widget build(BuildContext context) {

    if(data.isEmpty){
      data = ModalRoute.of(context)!.settings.arguments as Map;
      startClock(); //starts only when the initial data is received
    }


    //set background
    List <Color> bgColors = data['isDaytime'] ? [Color(0xFFDCEAF7),
      Color(0xFF9DBDDF)] : [ Color(0xFF101827),
      Color(0xFF303B68)];
    Color textColor = data['isDaytime'] ? Color(0xFF203B59) : Colors.white;

    return Scaffold(
      backgroundColor: bgColors[0],
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: bgColors,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 120, 0, 0),
          child: SafeArea(
              child: Column(
                children: [
                  Icon(
                    data['isDaytime'] ? Icons.wb_sunny : Icons.nightlight_round,
                    size: 80.0,
                    color: data['isDaytime'] ? Colors.amber : Colors.white,
                  ),
                  SizedBox(height: 25.0),
                  SizedBox(height: 20.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundImage: AssetImage('assets/${data['flag']}'),
                      ),
                      SizedBox(width: 10),
                      Text(
                        data['location'],
                        style: TextStyle(
                          fontSize: 32.0,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 2.0,
                          color: textColor
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 20.0),
                  Text(
                    data['time'],
                    style: TextStyle(
                      fontSize: 64.0,
                        color: textColor,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  SizedBox(height: 10.0),
                  Text(
                    data['date'],
                    style: TextStyle(
                      fontSize: 18.0,
                      color: textColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 40.0),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 70,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: data['isDaytime'] ? Colors.white.withValues(alpha: 0.35): Colors.white.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        Text(
                          data['utcOffset'],
                          style: TextStyle(
                            fontSize: 16.0,
                            color: textColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8.0),
                        Text(
                          data['timeDifference'],
                          style: TextStyle(
                            fontSize: 16.0,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40.0),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      backgroundColor: data['isDaytime'] ? Color(0xFF90B4D5) : Color(0xFF52668F),
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () async{
                      dynamic result = await Navigator.pushNamed(context, '/location');
                      if (result == null) return;
                      setState(() {
                        data = {
                          'time' : result['time'],
                          'date' : result['date'],
                          'location' : result['location'],
                          'isDaytime' : result['isDaytime'],
                          'flag' : result['flag'],
                          'utcOffset' : result['utcOffset'],
                          'timeDifference' : result['timeDifference'],
                          'currTime' : result['currTime']
                        };
                      });
                      startClock();
                    },
                    icon: Icon(
                      Icons.edit_location,
                      color: textColor,
                    ),
                    label: Text(
                      'Change Location',
                      style: TextStyle(
                        color: textColor,
                      ),
                    ),
                  ),
                ],
              )
          ),
        ),
      ),
    );
  }
}
