import 'package:flutter/material.dart';

import 'AllData.dart';
import 'Level_Page.dart';
import 'main.dart';

class Select_Level extends StatefulWidget {
  Select_Level({super.key});

  @override
  State<Select_Level> createState() => _Select_LevelState();
}

class _Select_LevelState extends State<Select_Level> {
  int selectedLevel = 1;

@override
  void initState()
{
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff009688),
        title: Text(
          'Select mode',
          style: TextStyle(
            fontSize: 25,
            color: Colors.white,
          ),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            color: Color(0xffE0F2F1),
            child: Image.asset(
                'images/fondo_imagenes.png',
                fit: BoxFit.contain
            ),
          ),
          ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsets.all(10),
                    width: 200,
                    height: 650,
                    decoration: BoxDecoration(
                      color: Color(0xffE0F2F1),
                      border: Border.all(
                        color: Color(0xff009688),
                        width: 4.0,
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            "MATCH ${AllData.match[index]}",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal[900],
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        Expanded(
                          child: ListView.builder(
                            itemCount: 10,
                            itemBuilder: (context,Index) {

                              int levelNumber = (index * 10) + Index + 1;
                              int timeCnt = Preference.getLeveltimeCnt(levelNumber);
                              String timeTaken = timeCnt > 0 ? '$timeCnt s' : '';

                              // print("Level no $levelNumber");
                              return InkWell(
                                onTap: () {
                                  if(levelNumber == 1 || levelNumber <= Preference.getLastLevel()) {
                                    setState(() {
                                      selectedLevel = levelNumber;
                                    });
                                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                                      return Level_Page(levelNumber, Index);
                                    }));
                                  }
                                },
                                child: Container(
                                  height: 50,
                                  margin: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: (levelNumber == 1 || levelNumber <= Preference.getLastLevel())
                                        ? Color(0xff00796B)
                                        : Color(0xffA6DAD6),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'LEVEL $levelNumber  ${timeTaken} ',
                                      style: TextStyle(
                                        fontSize: 17,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}