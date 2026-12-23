import 'package:material_ui/material_ui.dart';
import 'package:world_time/services/world_time.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Loading extends StatefulWidget {
  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {

  bool hasError = false;

  void setupWorldTime() async{
    try{
      WorldTime instance = WorldTime(location: 'India', flag: 'india.png', url: 'Asia/Kolkata');

      await instance.getTime();

      if(!mounted) return;

      Navigator.pushReplacementNamed(context, '/home', arguments: {
        'location': instance.location,
        'flag' : instance.flag,
        'time': instance.time,
        'date' : instance.date,
        'isDaytime' : instance.isDaytime,
        'utcOffset' : instance.utcOffset,
        'timeDifference' : instance.timeDifference,
        'currTime' : instance.currTime
      });
    } catch(e){
      print(e);
      if(!mounted) return;

      setState(() {
        hasError = true;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    setupWorldTime();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFDCEAF7),
      body: Center(
        child: hasError ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Unable to fetch time',
              style: TextStyle(
                color: Color(0xFF203B59),
                fontSize: 20,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
                onPressed: (){
                  setState(() {
                    hasError = false;
                  });
                  setupWorldTime();
                },
                child:Text('Retry'),
            ),
          ],
        )
        : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SpinKitFadingCube(
              color: Color(0xFF345C85),
              size: 50.0,
            ),
            SizedBox(height: 25),
            Text(
              'Fetching local time...',
              style: TextStyle(
                color: Color(0xFF203B59),
                fontSize: 16,
              ),
            )
          ],
        )
      ),
    );
  }
}
