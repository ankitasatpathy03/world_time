import 'package:material_ui/material_ui.dart';
import 'package:world_time/services/world_time.dart';

class ChooseLocation extends StatefulWidget {
  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {

  bool isLoading = false;
  String searchQuery = '';

  List<WorldTime> locations = [
    WorldTime(url: 'Asia/Kolkata', location: 'India', flag: 'india.png'),
    WorldTime(url: 'Europe/London', location: 'London', flag: 'uk.png'),
    WorldTime(url: 'Europe/Athens', location: 'Athens', flag: 'greece.png'),
    WorldTime(url: 'Europe/Berlin', location: 'Berlin', flag: 'germany.png'),
    WorldTime(url: 'Europe/Paris', location: 'Paris', flag: 'france.png'),
    WorldTime(url: 'Europe/Rome', location: 'Rome', flag: 'italy.png'),
    WorldTime(url: 'Africa/Cairo', location: 'Cairo', flag: 'egypt.png'),
    WorldTime(url: 'Africa/Nairobi', location: 'Nairobi', flag: 'kenya.png'),
    WorldTime(url: 'America/Chicago', location: 'Chicago', flag: 'usa.png'),
    WorldTime(url: 'America/New_York', location: 'New York', flag: 'usa.png'),
    WorldTime(url: 'America/Los_Angeles', location: 'Los Angeles', flag: 'usa.png'),
    WorldTime(url: 'America/Toronto', location: 'Toronto', flag: 'canada.png'),
    WorldTime(url: 'America/Sao_Paulo', location: 'São Paulo', flag: 'brazil.png'),
    WorldTime(url: 'Asia/Seoul', location: 'Seoul', flag: 'south_korea.png'),
    WorldTime(url: 'Asia/Jakarta', location: 'Jakarta', flag: 'indonesia.png'),
    WorldTime(url: 'Asia/Tokyo', location: 'Tokyo', flag: 'japan.png'),
    WorldTime(url: 'Asia/Dubai', location: 'Dubai', flag: 'uae.png'),
    WorldTime(url: 'Asia/Singapore', location: 'Singapore', flag: 'singapore.png'),
    WorldTime(url: 'Australia/Sydney', location: 'Sydney', flag: 'australia.png'),
    WorldTime(url: 'Pacific/Auckland', location: 'Auckland', flag: 'new_zealand.png'),
  ];

  void updateTime(WorldTime instance ) async{
    if(isLoading) return;

    setState(() {
      isLoading = true;
    });

    try{
      await instance.getTime();

      if(!mounted) return;

      //navigate to home screen
      Navigator.pop(context, {
        'location': instance.location,
        'flag' : instance.flag,
        'time': instance.time,
        'date' : instance.date,
        'isDaytime' : instance.isDaytime,
        'utcOffset' : instance.utcOffset,
        'timeDifference' : instance.timeDifference,
        'currTime' : instance.currTime

      });
    }catch(e){
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to fetch time. Try again.'),
        ),
      );
    }

  }

  @override
  void initState() {
    super.initState();
  }
  Widget build(BuildContext context) {
    List<WorldTime> filteredLocations = locations.where((city){
      return city.location.toLowerCase().contains(searchQuery.toLowerCase().trim());
    }).toList();

    return Scaffold(
        backgroundColor: Color(0xFFEAF1F8),
      appBar: AppBar(
        backgroundColor: Color(0xFF345C85),
        foregroundColor: Colors.white,
        title: Text('Choose a Location'),
        centerTitle: true,
        elevation: 0 ,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(12.0),
                  child: TextField(
                    onChanged: (value){
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search locations...',
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      )
                    ),
                  ) ,
                ),
                Expanded(
                    child: filteredLocations.isEmpty
                        ? Center(
                            child: Text('No locations found'),
                        )
                        : ListView.builder(
                        itemCount: filteredLocations.length,
                        itemBuilder: (context, index){
                          return Card(
                            color: Colors.white,
                            elevation: 0,
                            margin: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            child: ListTile(
                              onTap: (){
                                updateTime(filteredLocations[index]);
                              },
                              title: Text(filteredLocations[index].location),
                              leading: CircleAvatar(
                                backgroundImage: AssetImage('assets/${filteredLocations[index].flag}'),
                              ),
                              trailing: Icon(
                                Icons.chevron_right,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        }
                    ),
                )
              ],
      )

    );
  }
}
