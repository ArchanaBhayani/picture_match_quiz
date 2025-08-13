import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Select_Level_Page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Preference.initPref();

  runApp(MaterialApp(
    home: HomePage(),
    debugShowCheckedModeBanner: false,
  ));
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          title: Text(
            'Select Mode',
            style: TextStyle(
                fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        body:Stack(
          fit: StackFit.expand,
          children: [
            Container(
              color: Color(0xffE0F2F1),
              child: Image.asset(
                'images/fondo_imagenes.png',
                fit: BoxFit.cover,

              ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Select_Level()),
                      );
                    },
                    child: Container(
                      width: 100,
                      height: 60,
                      margin: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'Easy',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  // Medium Button
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Select_Level()),
                      );
                    },
                    child: Container(
                      width: 100,
                      height: 60,
                      margin: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'Medium',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  // Hard Button
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Select_Level()),
                      );
                    },
                    child: Container(
                      width: 100,
                      height: 60,
                      margin: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'Hard',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        )


    );
  }
}
class Preference {
  static SharedPreferences? prefs;

  static initPref() async {
    prefs = await SharedPreferences.getInstance();
  }

  static setLastLevel(int levelno) {
    prefs?.setInt("lastlevel", levelno);
  }

  static getLastLevel() {
    return prefs!.getInt("lastlevel") ?? 0;
  }

  static setWin(int levelno) {
    prefs?.setString("levelstatus_$levelno", "win");
  }

  static getLevelStatus(int levelno) {
    return prefs!.getString("levelstatus_$levelno") ?? "pending";
  }

  static setLeveltimeCnt(int levelno, int time) {
    prefs?.setInt("lvl_time_$levelno", time);
  }

  static getLeveltimeCnt(int levelno) {
    return prefs?.getInt("lvl_time_$levelno") ?? 0;
  }
}
